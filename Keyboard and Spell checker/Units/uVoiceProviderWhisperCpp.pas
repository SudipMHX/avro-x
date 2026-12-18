{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceProviderWhisperCpp;

interface

uses
  Winapi.Windows,
  Winapi.MMSystem,
  System.SysUtils,
  System.Classes,
  System.SyncObjs,
  System.Math,
  uVoiceInterfaces;

type
  TWhisperCppVoiceProvider = class(TInterfacedObject, ISpeechRecognitionProvider)
    private
      FLock:         TCriticalSection;
      FRecording:    Boolean;
      FCancelled:    Boolean;
      FLang:         TVoiceLanguage;
      FWaveIn:       HWAVEIN;
      FPcmData:      TMemoryStream;
      FBuffers:      array[0..3] of TWaveHdr;
      FBufferData:   array[0..3] of TBytes;
      FOnTranscript: TVoiceTranscriptCallback;
      FOnState:      TVoiceStateCallback;
      FOnError:      TVoiceErrorCallback;
      FOnLevel:      TVoiceLevelCallback;

      procedure HandleWaveInBlock(const Header: PWaveHdr);
      procedure CloseWaveIn;
      procedure ZeroAndClearAudio;
      procedure RunWhisperWorker(const AudioBytes: TBytes; const Lang: TVoiceLanguage);
      function WriteTempWav(const TempPath: string; const PCM: TBytes): Boolean;
      procedure SecureDeleteFile(const FilePath: string);
    public
      constructor Create;
      destructor Destroy; override;

      function GetKind: TVoiceProviderKind;
      function GetDisplayName: string;
      function SupportsLanguage(const Lang: TVoiceLanguage): Boolean;
      function CheckAvailability(const Lang: TVoiceLanguage; out Detail: string): Boolean;
      function StartSession(const Lang: TVoiceLanguage;
        const OnTranscript: TVoiceTranscriptCallback;
        const OnState: TVoiceStateCallback;
        const OnError: TVoiceErrorCallback;
        const OnLevel: TVoiceLevelCallback): Boolean;
      procedure StopSession;
      procedure CancelSession;
      procedure Dispose;
  end;

implementation

uses
  System.Threading,
  uRegistrySettings;

const
  SAMPLE_RATE     = 16000;
  BITS_PER_SAMPLE = 16;
  CHANNELS        = 1;
  CHUNK_BYTES     = 3200; // 100ms at 16kHz 16-bit mono

procedure WaveInCallback(hwi: HWAVEIN; uMsg: UINT; dwInstance: DWORD_PTR;
  dwParam1, dwParam2: DWORD_PTR); stdcall;
var
  Provider: TWhisperCppVoiceProvider;
begin
  if (uMsg = WIM_DATA) and (dwInstance <> 0) then
  begin
    Provider := TWhisperCppVoiceProvider(Pointer(dwInstance));
    Provider.HandleWaveInBlock(PWaveHdr(Pointer(dwParam1)));
  end;
end;

{ TWhisperCppVoiceProvider }

constructor TWhisperCppVoiceProvider.Create;
begin
  inherited Create;
  FLock := TCriticalSection.Create;
  FPcmData := TMemoryStream.Create;
  FRecording := False;
  FCancelled := False;
  FWaveIn := 0;
end;

destructor TWhisperCppVoiceProvider.Destroy;
begin
  Dispose;
  FreeAndNil(FPcmData);
  FreeAndNil(FLock);
  inherited Destroy;
end;

function TWhisperCppVoiceProvider.GetKind: TVoiceProviderKind;
begin
  Result := vpkWhisperCpp;
end;

function TWhisperCppVoiceProvider.GetDisplayName: string;
begin
  Result := 'Offline whisper.cpp (Optional user-installed model)';
end;

function TWhisperCppVoiceProvider.SupportsLanguage(const Lang: TVoiceLanguage): Boolean;
begin
  Result := Lang in [vlBanglaBD, vlEnglishUS];
end;

function TWhisperCppVoiceProvider.CheckAvailability(const Lang: TVoiceLanguage; out Detail: string): Boolean;
var
  ExeP, ModelP: string;
begin
  if waveInGetNumDevs = 0 then
  begin
    Detail := 'No Windows audio recording device (microphone) detected.';
    Exit(False);
  end;

  ExeP := Trim(VoiceWhisperExePath);
  ModelP := Trim(VoiceWhisperModelPath);

  if (ExeP = '') or (not FileExists(ExeP)) then
  begin
    Detail := 'Optional whisper.cpp executable (whisper-cli.exe) is not configured. Set its path in Settings > Voice Typing.';
    Exit(False);
  end;

  if (ModelP = '') or (not FileExists(ModelP)) then
  begin
    Detail := 'Optional GGML Whisper model file is not configured. Select a downloaded ggml-*.bin model in Settings > Voice Typing.';
    Exit(False);
  end;

  Detail := Format('Offline whisper.cpp ready (%s). Audio never leaves your PC.', [ExtractFileName(ModelP)]);
  Result := True;
end;

procedure TWhisperCppVoiceProvider.HandleWaveInBlock(const Header: PWaveHdr);
var
  SampleCount, I: Integer;
  Samples: PSmallInt;
  SumSq: Double;
  Rms: Single;
  CBLevel: TVoiceLevelCallback;
begin
  if Header = nil then
    Exit;

  FLock.Enter;
  try
    if FRecording and (Header.dwBytesRecorded > 0) then
    begin
      FPcmData.WriteBuffer(Header.lpData^, Header.dwBytesRecorded);

      SampleCount := Header.dwBytesRecorded div 2;
      if SampleCount > 0 then
      begin
        SumSq := 0;
        Samples := PSmallInt(Header.lpData);
        for I := 0 to SampleCount - 1 do
        begin
          SumSq := SumSq + Sqr(Samples^ / 32768.0);
          Inc(Samples);
        end;
        Rms := Min(1.0, Sqrt(SumSq / SampleCount) * 3.5);
        CBLevel := FOnLevel;
        if Assigned(CBLevel) then
          TThread.Queue(nil,
            procedure
            begin
              CBLevel(Rms);
            end);
      end;

      if FWaveIn <> 0 then
        waveInAddBuffer(FWaveIn, Header, SizeOf(TWaveHdr));
    end;
  finally
    FLock.Leave;
  end;
end;

procedure TWhisperCppVoiceProvider.ZeroAndClearAudio;
var
  I: Integer;
begin
  if (FPcmData <> nil) and (FPcmData.Size > 0) and (FPcmData.Memory <> nil) then
    ZeroMemory(FPcmData.Memory, FPcmData.Size);
  if FPcmData <> nil then
    FPcmData.Clear;

  for I := Low(FBufferData) to High(FBufferData) do
    if Length(FBufferData[I]) > 0 then
      ZeroMemory(@FBufferData[I][0], Length(FBufferData[I]));
end;

procedure TWhisperCppVoiceProvider.CloseWaveIn;
var
  I: Integer;
begin
  if FWaveIn <> 0 then
  begin
    waveInReset(FWaveIn);
    for I := Low(FBuffers) to High(FBuffers) do
    begin
      if (FBuffers[I].dwFlags and WHDR_PREPARED) <> 0 then
        waveInUnprepareHeader(FWaveIn, @FBuffers[I], SizeOf(TWaveHdr));
    end;
    waveInClose(FWaveIn);
    FWaveIn := 0;
  end;
end;

function TWhisperCppVoiceProvider.StartSession(const Lang: TVoiceLanguage;
  const OnTranscript: TVoiceTranscriptCallback;
  const OnState: TVoiceStateCallback;
  const OnError: TVoiceErrorCallback;
  const OnLevel: TVoiceLevelCallback): Boolean;
var
  Detail: string;
  WFX: TWaveFormatEx;
  Res: MMRESULT;
  I: Integer;
begin
  Result := False;
  if not CheckAvailability(Lang, Detail) then
  begin
    if Assigned(OnError) then
      OnError('whisper_not_ready', 'Offline whisper.cpp is not configured.', Detail);
    Exit(False);
  end;

  FLock.Enter;
  try
    CloseWaveIn;
    ZeroAndClearAudio;

    FLang := Lang;
    FCancelled := False;
    FOnTranscript := OnTranscript;
    FOnState := OnState;
    FOnError := OnError;
    FOnLevel := OnLevel;

    ZeroMemory(@WFX, SizeOf(WFX));
    WFX.wFormatTag := WAVE_FORMAT_PCM;
    WFX.nChannels := CHANNELS;
    WFX.nSamplesPerSec := SAMPLE_RATE;
    WFX.wBitsPerSample := BITS_PER_SAMPLE;
    WFX.nBlockAlign := (CHANNELS * BITS_PER_SAMPLE) div 8;
    WFX.nAvgBytesPerSec := SAMPLE_RATE * WFX.nBlockAlign;

    Res := waveInOpen(@FWaveIn, WAVE_MAPPER, @WFX, DWORD_PTR(@WaveInCallback),
      DWORD_PTR(Self), CALLBACK_FUNCTION);
    if Res <> MMSYSERR_NOERROR then
    begin
      FWaveIn := 0;
      if Assigned(OnError) then
        OnError('mic_open_failed', 'Failed to open microphone device.',
          'Check Windows Microphone permissions and confirm another app is not exclusively locking the mic.');
      Exit(False);
    end;

    for I := Low(FBuffers) to High(FBuffers) do
    begin
      SetLength(FBufferData[I], CHUNK_BYTES);
      ZeroMemory(@FBuffers[I], SizeOf(TWaveHdr));
      FBuffers[I].lpData := PAnsiChar(@FBufferData[I][0]);
      FBuffers[I].dwBufferLength := CHUNK_BYTES;
      waveInPrepareHeader(FWaveIn, @FBuffers[I], SizeOf(TWaveHdr));
      waveInAddBuffer(FWaveIn, @FBuffers[I], SizeOf(TWaveHdr));
    end;

    FRecording := True;
    Res := waveInStart(FWaveIn);
    if Res <> MMSYSERR_NOERROR then
    begin
      FRecording := False;
      CloseWaveIn;
      if Assigned(OnError) then
        OnError('mic_start_failed', 'Failed to start microphone capture.', 'Check Windows audio settings.');
      Exit(False);
    end;
  finally
    FLock.Leave;
  end;

  if Assigned(OnState) then
    OnState(vssListening, 'Recording locally for offline whisper.cpp...');
  Result := True;
end;

function TWhisperCppVoiceProvider.WriteTempWav(const TempPath: string; const PCM: TBytes): Boolean;
var
  FS: TFileStream;
  DataSize, RiffSize, SampleRate, ByteRate: DWORD;
  AudioFmt, NumCh, BlockAlign, BitsPerSample: Word;
begin
  Result := False;
  try
    DataSize := Length(PCM);
    RiffSize := 36 + DataSize;
    AudioFmt := 1;
    NumCh := CHANNELS;
    SampleRate := SAMPLE_RATE;
    BitsPerSample := BITS_PER_SAMPLE;
    BlockAlign := (NumCh * BitsPerSample) div 8;
    ByteRate := SampleRate * BlockAlign;

    FS := TFileStream.Create(TempPath, fmCreate);
    try
      FS.WriteBuffer(AnsiString('RIFF')[1], 4);
      FS.WriteBuffer(RiffSize, 4);
      FS.WriteBuffer(AnsiString('WAVE')[1], 4);
      FS.WriteBuffer(AnsiString('fmt ')[1], 4);
      RiffSize := 16;
      FS.WriteBuffer(RiffSize, 4);
      FS.WriteBuffer(AudioFmt, 2);
      FS.WriteBuffer(NumCh, 2);
      FS.WriteBuffer(SampleRate, 4);
      FS.WriteBuffer(ByteRate, 4);
      FS.WriteBuffer(BlockAlign, 2);
      FS.WriteBuffer(BitsPerSample, 2);
      FS.WriteBuffer(AnsiString('data')[1], 4);
      FS.WriteBuffer(DataSize, 4);
      if DataSize > 0 then
        FS.WriteBuffer(PCM[0], DataSize);
    finally
      FS.Free;
    end;
    Result := True;
  except
    Result := False;
  end;
end;

procedure TWhisperCppVoiceProvider.SecureDeleteFile(const FilePath: string);
var
  FS: TFileStream;
  Zeros: TBytes;
  Rem, Chunk: Int64;
begin
  if not FileExists(FilePath) then
    Exit;
  try
    FS := TFileStream.Create(FilePath, fmOpenReadWrite or fmShareExclusive);
    try
      SetLength(Zeros, 4096);
      ZeroMemory(@Zeros[0], Length(Zeros));
      Rem := FS.Size;
      FS.Position := 0;
      while Rem > 0 do
      begin
        if Rem > Length(Zeros) then
          Chunk := Length(Zeros)
        else
          Chunk := Rem;
        FS.WriteBuffer(Zeros[0], Chunk);
        Dec(Rem, Chunk);
      end;
    finally
      FS.Free;
    end;
  except
  end;
  DeleteFile(PChar(FilePath));
end;

procedure TWhisperCppVoiceProvider.RunWhisperWorker(const AudioBytes: TBytes; const Lang: TVoiceLanguage);
var
  ExeP, ModelP, TempWav, LangFlag, CmdLine, OutputText: string;
  SA: TSecurityAttributes;
  ReadPipe, WritePipe: THandle;
  SI: TStartupInfo;
  PI: TProcessInformation;
  Buf: array[0..4095] of Byte;
  BytesRead: DWORD;
  OutMS: TMemoryStream;
  ExitCode: DWORD;
  Guid: TGUID;
  OutBytes: TBytes;
  CBTrans: TVoiceTranscriptCallback;
  CBState: TVoiceStateCallback;
  CBError: TVoiceErrorCallback;
begin
  ExeP := Trim(VoiceWhisperExePath);
  ModelP := Trim(VoiceWhisperModelPath);
  CreateGUID(Guid);
  TempWav := IncludeTrailingPathDelimiter(GetEnvironmentVariable('TEMP')) +
    'avrox_whisper_' + GUIDToString(Guid) + '.wav';
  TempWav := StringReplace(TempWav, '{', '', [rfReplaceAll]);
  TempWav := StringReplace(TempWav, '}', '', [rfReplaceAll]);

  if Lang = vlEnglishUS then
    LangFlag := 'en'
  else
    LangFlag := 'bn';

  if not WriteTempWav(TempWav, AudioBytes) then
  begin
    CBError := FOnError;
    if Assigned(CBError) then
      TThread.Queue(nil,
        procedure
        begin
          CBError('temp_wav_fail', 'Failed to stage temporary audio for whisper.cpp.', '');
        end);
    Exit;
  end;

  OutMS := TMemoryStream.Create;
  ReadPipe := 0;
  WritePipe := 0;
  try
    SA.nLength := SizeOf(SA);
    SA.lpSecurityDescriptor := nil;
    SA.bInheritHandle := True;

    if not CreatePipe(ReadPipe, WritePipe, @SA, 0) then
    begin
      CBError := FOnError;
      if Assigned(CBError) then
        TThread.Queue(nil,
          procedure
          begin
            CBError('pipe_fail', 'Failed to create process output pipe.', SysErrorMessage(GetLastError));
          end);
      Exit;
    end;

    SetHandleInformation(ReadPipe, HANDLE_FLAG_INHERIT, 0);

    ZeroMemory(@SI, SizeOf(SI));
    SI.cb := SizeOf(SI);
    SI.dwFlags := STARTF_USESTDHANDLES or STARTF_USESHOWWINDOW;
    SI.wShowWindow := SW_HIDE;
    SI.hStdOutput := WritePipe;
    SI.hStdError := WritePipe;

    CmdLine := Format('"%s" -m "%s" -l %s -nt -np -f "%s"', [ExeP, ModelP, LangFlag, TempWav]);
    UniqueString(CmdLine);
    ZeroMemory(@PI, SizeOf(PI));

    if not CreateProcess(nil, PChar(CmdLine), nil, nil, True, CREATE_NO_WINDOW, nil,
      PChar(ExtractFileDir(ExeP)), SI, PI) then
    begin
      CBError := FOnError;
      if Assigned(CBError) then
        TThread.Queue(nil,
          procedure
          begin
            CBError('whisper_exec_fail', 'Could not start whisper-cli.exe.', SysErrorMessage(GetLastError));
          end);
      Exit;
    end;

    CloseHandle(WritePipe);
    WritePipe := 0;

    while ReadFile(ReadPipe, Buf[0], SizeOf(Buf), BytesRead, nil) and (BytesRead > 0) do
      OutMS.WriteBuffer(Buf[0], BytesRead);

    WaitForSingleObject(PI.hProcess, 60000);
    ExitCode := 1;
    GetExitCodeProcess(PI.hProcess, ExitCode);
    CloseHandle(PI.hThread);
    CloseHandle(PI.hProcess);

    if OutMS.Size > 0 then
    begin
      SetLength(OutBytes, OutMS.Size);
      Move(OutMS.Memory^, OutBytes[0], OutMS.Size);
      OutputText := Trim(TEncoding.UTF8.GetString(OutBytes));
    end
    else
      OutputText := '';

    if ExitCode <> 0 then
    begin
      CBError := FOnError;
      if Assigned(CBError) then
        TThread.Queue(nil,
          procedure
          begin
            CBError('whisper_exit', Format('whisper.cpp exited with code %d.', [ExitCode]), OutputText);
          end);
      Exit;
    end;

    CBTrans := FOnTranscript;
    CBState := FOnState;
    TThread.Queue(nil,
      procedure
      begin
        if Assigned(CBTrans) then
          CBTrans(OutputText, True);
        if Assigned(CBState) then
        begin
          if OutputText = '' then
            CBState(vssError, 'No speech recognized in audio.')
          else
            CBState(vssSuccess, 'Offline transcription ready.');
        end;
      end);
  finally
    if WritePipe <> 0 then CloseHandle(WritePipe);
    if ReadPipe <> 0 then CloseHandle(ReadPipe);
    OutMS.Free;
    SecureDeleteFile(TempWav);
  end;
end;

procedure TWhisperCppVoiceProvider.StopSession;
var
  AudioCopy: TBytes;
  LangCopy: TVoiceLanguage;
begin
  FLock.Enter;
  try
    if not FRecording then
      Exit;
    FRecording := False;
    CloseWaveIn;
    SetLength(AudioCopy, FPcmData.Size);
    if FPcmData.Size > 0 then
      Move(FPcmData.Memory^, AudioCopy[0], FPcmData.Size);
    LangCopy := FLang;
    ZeroAndClearAudio;
  finally
    FLock.Leave;
  end;

  if Length(AudioCopy) = 0 then
  begin
    if Assigned(FOnError) then
      FOnError('no_audio', 'No audio captured from microphone.', 'Speak after starting recording and check your microphone.');
    Exit;
  end;

  if Assigned(FOnState) then
    FOnState(vssProcessing, 'Running local whisper.cpp transcription...');

  TTask.Run(
    procedure
    begin
      try
        RunWhisperWorker(AudioCopy, LangCopy);
      finally
        if Length(AudioCopy) > 0 then
          ZeroMemory(@AudioCopy[0], Length(AudioCopy));
      end;
    end);
end;

procedure TWhisperCppVoiceProvider.CancelSession;
begin
  FLock.Enter;
  try
    FCancelled := True;
    FRecording := False;
    CloseWaveIn;
    ZeroAndClearAudio;
  finally
    FLock.Leave;
  end;

  if Assigned(FOnState) then
    FOnState(vssIdle, 'Cancelled.');
end;

procedure TWhisperCppVoiceProvider.Dispose;
begin
  CancelSession;
  FOnTranscript := nil;
  FOnState := nil;
  FOnError := nil;
  FOnLevel := nil;
end;

end.
