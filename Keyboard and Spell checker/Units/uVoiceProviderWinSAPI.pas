{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceProviderWinSAPI;

interface

uses
  Winapi.Windows,
  Winapi.ActiveX,
  System.SysUtils,
  System.Classes,
  System.Variants,
  System.Win.ComObj,
  uVoiceInterfaces;

type
  TWinSAPIVoiceProvider = class(TInterfacedObject, ISpeechRecognitionProvider)
    private
      FWorker:       TThread;
      FStopEvent:    THandle;
      FCancelled:    Boolean;
      FOnTranscript: TVoiceTranscriptCallback;
      FOnState:      TVoiceStateCallback;
      FOnError:      TVoiceErrorCallback;
      FOnLevel:      TVoiceLevelCallback;

      function CheckEnUSRecognizerInstalled(out RecName: string): Boolean;
      procedure StopWorker(const WaitMs: DWORD);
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

const
  DIID_ISpeechRecoContextEvents: TGUID = '{7B8FCB42-0E9D-4F00-A048-7B04D6179D3D}';
  DISPID_SAPI_RECOGNITION       = 7;
  DISPID_SAPI_HYPOTHESIS        = 8;
  DISPID_SAPI_FALSE_RECOGNITION = 11;
  DISPID_SAPI_AUDIO_LEVEL       = 17;

type
  TSapiDispatchSink = class(TInterfacedObject, IDispatch)
    private
      FOwner: TWinSAPIVoiceProvider;
      FAccumulated: string;
      FOnTranscript: TVoiceTranscriptCallback;
      FOnLevel: TVoiceLevelCallback;
    public
      constructor Create(const Owner: TWinSAPIVoiceProvider;
        const OnTranscript: TVoiceTranscriptCallback; const OnLevel: TVoiceLevelCallback);

      function GetTypeInfoCount(out Count: Integer): HRESULT; stdcall;
      function GetTypeInfo(Index, LocaleID: Integer; out TypeInfo): HRESULT; stdcall;
      function GetIDsOfNames(const IID: TGUID; Names: Pointer; NameCount, LocaleID: Integer;
        DispIDs: Pointer): HRESULT; stdcall;
      function Invoke(DispID: Integer; const IID: TGUID; LocaleID: Integer; Flags: Word;
        var Params; VarResult, ExcepInfo, ArgErr: Pointer): HRESULT; stdcall;
  end;

  TSapiWorkerThread = class(TThread)
    private
      FOwner:        TWinSAPIVoiceProvider;
      FStopEvent:    THandle;
      FOnTranscript: TVoiceTranscriptCallback;
      FOnState:      TVoiceStateCallback;
      FOnError:      TVoiceErrorCallback;
      FOnLevel:      TVoiceLevelCallback;
    protected
      procedure Execute; override;
    public
      constructor Create(const Owner: TWinSAPIVoiceProvider; const StopEvent: THandle;
        const OnTranscript: TVoiceTranscriptCallback; const OnState: TVoiceStateCallback;
        const OnError: TVoiceErrorCallback; const OnLevel: TVoiceLevelCallback);
  end;

{ TSapiDispatchSink }

constructor TSapiDispatchSink.Create(const Owner: TWinSAPIVoiceProvider;
  const OnTranscript: TVoiceTranscriptCallback; const OnLevel: TVoiceLevelCallback);
begin
  inherited Create;
  FOwner := Owner;
  FOnTranscript := OnTranscript;
  FOnLevel := OnLevel;
  FAccumulated := '';
end;

function TSapiDispatchSink.GetTypeInfoCount(out Count: Integer): HRESULT;
begin
  Count := 0;
  Result := E_NOTIMPL;
end;

function TSapiDispatchSink.GetTypeInfo(Index, LocaleID: Integer; out TypeInfo): HRESULT;
begin
  Pointer(TypeInfo) := nil;
  Result := E_NOTIMPL;
end;

function TSapiDispatchSink.GetIDsOfNames(const IID: TGUID; Names: Pointer;
  NameCount, LocaleID: Integer; DispIDs: Pointer): HRESULT;
begin
  Result := E_NOTIMPL;
end;

function TSapiDispatchSink.Invoke(DispID: Integer; const IID: TGUID; LocaleID: Integer;
  Flags: Word; var Params; VarResult, ExcepInfo, ArgErr: Pointer): HRESULT;
var
  DP: PDispParams;
  ArgDisp: OleVariant;
  PhraseText, FullText: string;
  LevelInt: Integer;
  CBTrans: TVoiceTranscriptCallback;
  CBLevel: TVoiceLevelCallback;
begin
  Result := S_OK;
  DP := @Params;
  if DP = nil then
    Exit;

  try
    if (DispID = DISPID_SAPI_HYPOTHESIS) and (DP.cArgs >= 1) then
    begin
      ArgDisp := OleVariant(DP.rgvarg^[0]);
      if not VarIsNull(ArgDisp) and not VarIsEmpty(ArgDisp) then
      begin
        PhraseText := Trim(string(ArgDisp.PhraseInfo.GetText(0, -1, True)));
        if PhraseText <> '' then
        begin
          FullText := Trim(FAccumulated + ' ' + PhraseText);
          CBTrans := FOnTranscript;
          if Assigned(CBTrans) then
            TThread.Queue(nil,
              procedure
              begin
                CBTrans(FullText, False);
              end);
        end;
      end;
    end
    else if (DispID = DISPID_SAPI_RECOGNITION) and (DP.cArgs >= 1) then
    begin
      ArgDisp := OleVariant(DP.rgvarg^[0]);
      if not VarIsNull(ArgDisp) and not VarIsEmpty(ArgDisp) then
      begin
        PhraseText := Trim(string(ArgDisp.PhraseInfo.GetText(0, -1, True)));
        if PhraseText <> '' then
        begin
          FAccumulated := Trim(FAccumulated + ' ' + PhraseText);
          FullText := FAccumulated;
          CBTrans := FOnTranscript;
          if Assigned(CBTrans) then
            TThread.Queue(nil,
              procedure
              begin
                CBTrans(FullText, True);
              end);
        end;
      end;
    end
    else if (DispID = DISPID_SAPI_AUDIO_LEVEL) and (DP.cArgs >= 1) then
    begin
      ArgDisp := OleVariant(DP.rgvarg^[0]);
      LevelInt := Integer(ArgDisp);
      CBLevel := FOnLevel;
      if Assigned(CBLevel) then
        TThread.Queue(nil,
          procedure
          begin
            CBLevel(LevelInt / 100.0);
          end);
    end;
  except
    // Keep COM event sink resilient
  end;
end;

{ TSapiWorkerThread }

constructor TSapiWorkerThread.Create(const Owner: TWinSAPIVoiceProvider; const StopEvent: THandle;
  const OnTranscript: TVoiceTranscriptCallback; const OnState: TVoiceStateCallback;
  const OnError: TVoiceErrorCallback; const OnLevel: TVoiceLevelCallback);
begin
  inherited Create(True);
  FreeOnTerminate := False;
  FOwner := Owner;
  FStopEvent := StopEvent;
  FOnTranscript := OnTranscript;
  FOnState := OnState;
  FOnError := OnError;
  FOnLevel := OnLevel;
end;

procedure QueueVoiceState(const CB: TVoiceStateCallback; const State: TVoiceSessionState; const Msg: string);
begin
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(State, Msg);
      end);
end;

procedure QueueVoiceError(const CB: TVoiceErrorCallback; const Code, Msg, Guidance: string);
begin
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(Code, Msg, Guidance);
      end);
end;

procedure TSapiWorkerThread.Execute;
var
  RecoContext, Grammar, Recognizer: OleVariant;
  CPC: IConnectionPointContainer;
  CP: IConnectionPoint;
  Cookie: Longint;
  Sink: IUnknown;
  Msg: TMsg;
  WaitRes: DWORD;
  ErrMsg: string;
begin
  CoInitializeEx(nil, COINIT_APARTMENTTHREADED);
  Cookie := 0;
  CP := nil;
  try
    try
      RecoContext := CreateOleObject('SAPI.SpSharedRecoContext');
      Recognizer := RecoContext.Recognizer;
      Grammar := RecoContext.CreateGrammar(1);
      Grammar.DictationLoad('', 0);

      Sink := TSapiDispatchSink.Create(FOwner, FOnTranscript, FOnLevel);
      if Succeeded(IUnknown(RecoContext).QueryInterface(IConnectionPointContainer, CPC)) and
         Succeeded(CPC.FindConnectionPoint(DIID_ISpeechRecoContextEvents, CP)) then
      begin
        CP.Advise(Sink, Cookie);
      end;

      // Enable AudioLevel + Hypothesis + Recognition events
      RecoContext.EventInterests := $0000FFFF;
      Grammar.DictationSetState(1); // SGDSActive

      QueueVoiceState(FOnState, vssListening, 'Listening locally via Windows Speech API (en-US)...');

      while not Terminated do
      begin
        WaitRes := MsgWaitForMultipleObjects(1, FStopEvent, False, 150, QS_ALLINPUT);
        if WaitRes = WAIT_OBJECT_0 then
          Break;
        while PeekMessage(Msg, 0, 0, 0, PM_REMOVE) do
        begin
          TranslateMessage(Msg);
          DispatchMessage(Msg);
        end;
      end;

      try
        Grammar.DictationSetState(0); // SGDSInactive
      except
      end;

      if (CP <> nil) and (Cookie <> 0) then
        CP.Unadvise(Cookie);
    except
      on E: Exception do
      begin
        ErrMsg := E.Message;
        QueueVoiceError(FOnError, 'sapi_error', 'Windows Speech API failed to initialize.', ErrMsg);
      end;
    end;
  finally
    CP := nil;
    CPC := nil;
    Sink := nil;
    Grammar := Unassigned;
    Recognizer := Unassigned;
    RecoContext := Unassigned;
    CoUninitialize;
  end;
end;

{ TWinSAPIVoiceProvider }

constructor TWinSAPIVoiceProvider.Create;
begin
  inherited Create;
  FStopEvent := CreateEvent(nil, True, False, nil);
  FCancelled := False;
end;

destructor TWinSAPIVoiceProvider.Destroy;
begin
  Dispose;
  if FStopEvent <> 0 then
  begin
    CloseHandle(FStopEvent);
    FStopEvent := 0;
  end;
  inherited Destroy;
end;

function TWinSAPIVoiceProvider.GetKind: TVoiceProviderKind;
begin
  Result := vpkWindowsSAPI;
end;

function TWinSAPIVoiceProvider.GetDisplayName: string;
begin
  Result := 'Windows Speech API (Offline, English en-US only)';
end;

function TWinSAPIVoiceProvider.SupportsLanguage(const Lang: TVoiceLanguage): Boolean;
begin
  // Empirically verified on Windows 11 Build 26300: SAPI/WinRT supports en-US only, NOT bn-BD
  Result := Lang = vlEnglishUS;
end;

function TWinSAPIVoiceProvider.CheckEnUSRecognizerInstalled(out RecName: string): Boolean;
var
  Reco, Token: OleVariant;
begin
  Result := False;
  RecName := '';
  CoInitializeEx(nil, COINIT_APARTMENTTHREADED);
  try
    try
      Reco := CreateOleObject('SAPI.SpSharedRecognizer');
      Token := Reco.Recognizer;
      RecName := string(Token.GetDescription(0));
      Result := RecName <> '';
    except
      Result := False;
    end;
  finally
    Token := Unassigned;
    Reco := Unassigned;
    CoUninitialize;
  end;
end;

function TWinSAPIVoiceProvider.CheckAvailability(const Lang: TVoiceLanguage; out Detail: string): Boolean;
var
  RecName: string;
begin
  if Lang = vlBanglaBD then
  begin
    Detail := 'Windows built-in Speech API does not support Bengali (bn-BD). Choose Browser Speech Recognition or optional whisper.cpp for Bangla.';
    Exit(False);
  end;

  if CheckEnUSRecognizerInstalled(RecName) then
  begin
    Detail := 'Ready offline (' + RecName + ').';
    Result := True;
  end
  else
  begin
    Detail := 'Windows English (en-US) speech recognizer is unavailable or disabled in Windows Speech settings.';
    Result := False;
  end;
end;

procedure TWinSAPIVoiceProvider.StopWorker(const WaitMs: DWORD);
begin
  if FWorker <> nil then
  begin
    SetEvent(FStopEvent);
    FWorker.Terminate;
    WaitForSingleObject(FWorker.Handle, WaitMs);
    FreeAndNil(FWorker);
  end;
end;

function TWinSAPIVoiceProvider.StartSession(const Lang: TVoiceLanguage;
  const OnTranscript: TVoiceTranscriptCallback;
  const OnState: TVoiceStateCallback;
  const OnError: TVoiceErrorCallback;
  const OnLevel: TVoiceLevelCallback): Boolean;
begin
  StopWorker(1500);
  if Lang <> vlEnglishUS then
  begin
    if Assigned(OnError) then
      OnError('language_unsupported',
        'Windows Speech API only supports English (en-US), not Bengali.',
        'Switch Voice Language to English (en-US) or select Browser Speech Recognition / optional whisper.cpp for Bengali.');
    Exit(False);
  end;

  FCancelled := False;
  FOnTranscript := OnTranscript;
  FOnState := OnState;
  FOnError := OnError;
  FOnLevel := OnLevel;

  ResetEvent(FStopEvent);
  FWorker := TSapiWorkerThread.Create(Self, FStopEvent, FOnTranscript, FOnState, FOnError, FOnLevel);
  FWorker.Start;
  Result := True;
end;

procedure TWinSAPIVoiceProvider.StopSession;
begin
  StopWorker(2000);
  if (not FCancelled) and Assigned(FOnState) then
    FOnState(vssSuccess, 'Transcription ready.');
end;

procedure TWinSAPIVoiceProvider.CancelSession;
begin
  FCancelled := True;
  StopWorker(1500);
  if Assigned(FOnState) then
    FOnState(vssIdle, 'Cancelled.');
end;

procedure TWinSAPIVoiceProvider.Dispose;
begin
  FCancelled := True;
  StopWorker(1500);
  FOnTranscript := nil;
  FOnState := nil;
  FOnError := nil;
  FOnLevel := nil;
end;

end.
