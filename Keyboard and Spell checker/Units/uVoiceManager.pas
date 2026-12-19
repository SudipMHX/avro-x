{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceManager;

interface

uses
  Winapi.Windows,
  Winapi.MMSystem,
  System.SysUtils,
  System.Classes,
  uVoiceInterfaces,
  uVoiceProviderBrowser,
  uVoiceProviderWinSAPI,
  uVoiceProviderWhisperCpp,
  uVoiceNormalizer,
  uVoiceTextInserter;

type
  TVoiceManager = class
    private
      FProvider:        ISpeechRecognitionProvider;
      FActiveKind:      TVoiceProviderKind;
      FLanguage:        TVoiceLanguage;
      FState:           TVoiceSessionState;
      FTargetWnd:       HWND;
      FLastTranscript:  string;
      FLastErrorMsg:    string;
      FLastGuidance:    string;

      FOnUIState:       TVoiceStateCallback;
      FOnUITranscript:  TVoiceTranscriptCallback;
      FOnUIError:       TVoiceErrorCallback;
      FOnUILevel:       TVoiceLevelCallback;

      function CreateProvider(const Kind: TVoiceProviderKind): ISpeechRecognitionProvider;
      procedure HandleProviderTranscript(const Text: string; const IsFinal: Boolean);
      procedure HandleProviderState(const State: TVoiceSessionState; const StatusMsg: string);
      procedure HandleProviderError(const Code, Msg, Guidance: string);
      procedure HandleProviderLevel(const Level01: Single);
    public
      constructor Create;
      destructor Destroy; override;

      procedure CaptureTargetWindow(const ExcludedWnds: array of HWND);
      function GetMicrophones(const List: TStrings): Integer;
      function CheckProviderAvailability(const Kind: TVoiceProviderKind; const Lang: TVoiceLanguage; out Detail: string): Boolean;

      function StartListening(const Kind: TVoiceProviderKind; const Lang: TVoiceLanguage): Boolean;
      procedure StopListening;
      procedure CancelListening;
      function ConsumeDirectDelta(out DeltaText: string): Boolean;
      function InsertCurrentTranscript(const OverrideText: string; out ErrorMsg: string): Boolean;
      procedure Shutdown;

      property State: TVoiceSessionState read FState;
      property Language: TVoiceLanguage read FLanguage write FLanguage;
      property ActiveKind: TVoiceProviderKind read FActiveKind;
      property TargetWindow: HWND read FTargetWnd;
      property LastTranscript: string read FLastTranscript;
      property LastErrorMsg: string read FLastErrorMsg;
      property LastGuidance: string read FLastGuidance;

      property OnUIState: TVoiceStateCallback read FOnUIState write FOnUIState;
      property OnUITranscript: TVoiceTranscriptCallback read FOnUITranscript write FOnUITranscript;
      property OnUIError: TVoiceErrorCallback read FOnUIError write FOnUIError;
      property OnUILevel: TVoiceLevelCallback read FOnUILevel write FOnUILevel;
  end;

function VoiceManager: TVoiceManager;

implementation

uses
  uRegistrySettings;

var
  GVoiceManager: TVoiceManager = nil;

function VoiceManager: TVoiceManager;
begin
  if GVoiceManager = nil then
    GVoiceManager := TVoiceManager.Create;
  Result := GVoiceManager;
end;

{ TVoiceManager }

constructor TVoiceManager.Create;
begin
  inherited Create;
  FState := vssIdle;
  FLanguage := CodeToVoiceLanguage(VoiceLanguage);
  FActiveKind := SettingToProviderKind(VoicePrimaryProvider);
  FTargetWnd := 0;
end;

destructor TVoiceManager.Destroy;
begin
  Shutdown;
  inherited Destroy;
end;

function TVoiceManager.CreateProvider(const Kind: TVoiceProviderKind): ISpeechRecognitionProvider;
begin
  case Kind of
    vpkWindowsSAPI: Result := TWinSAPIVoiceProvider.Create;
    vpkWhisperCpp:  Result := TWhisperCppVoiceProvider.Create;
  else
    Result := TBrowserVoiceProvider.Create;
  end;
end;

function TVoiceManager.GetMicrophones(const List: TStrings): Integer;
var
  Count, I: Integer;
  Caps: TWaveInCaps;
begin
  List.Clear;
  Count := waveInGetNumDevs;
  for I := 0 to Count - 1 do
  begin
    ZeroMemory(@Caps, SizeOf(Caps));
    if waveInGetDevCaps(I, @Caps, SizeOf(Caps)) = MMSYSERR_NOERROR then
      List.Add(string(Caps.szPname));
  end;
  Result := List.Count;
end;

function TVoiceManager.CheckProviderAvailability(const Kind: TVoiceProviderKind;
  const Lang: TVoiceLanguage; out Detail: string): Boolean;
var
  P: ISpeechRecognitionProvider;
begin
  P := CreateProvider(Kind);
  try
    Result := P.CheckAvailability(Lang, Detail);
  finally
    P.Dispose;
  end;
end;

procedure TVoiceManager.CaptureTargetWindow(const ExcludedWnds: array of HWND);
var
  Fg: HWND;
  I: Integer;
  Excluded: Boolean;
begin
  Fg := GetForegroundWindow;
  if (Fg = 0) or (not IsWindow(Fg)) then
    Exit;

  Excluded := False;
  for I := Low(ExcludedWnds) to High(ExcludedWnds) do
  begin
    if (ExcludedWnds[I] <> 0) and (Fg = ExcludedWnds[I]) then
    begin
      Excluded := True;
      Break;
    end;
  end;

  if not Excluded then
    FTargetWnd := Fg;
end;

procedure TVoiceManager.HandleProviderTranscript(const Text: string; const IsFinal: Boolean);
var
  AutoPunc: Boolean;
begin
  AutoPunc := UpperCase(VoiceAutoPunctuation) <> 'NO';
  if IsFinal then
    FLastTranscript := NormalizeVoiceText(Text, FLanguage, AutoPunc)
  else
    FLastTranscript := Trim(Text);

  if Assigned(FOnUITranscript) then
    FOnUITranscript(FLastTranscript, IsFinal);
end;

procedure TVoiceManager.HandleProviderState(const State: TVoiceSessionState; const StatusMsg: string);
begin
  FState := State;
  if Assigned(FOnUIState) then
    FOnUIState(State, StatusMsg);
end;

procedure TVoiceManager.HandleProviderError(const Code, Msg, Guidance: string);
begin
  FState := vssError;
  FLastErrorMsg := Msg;
  FLastGuidance := Guidance;
  if Assigned(FOnUIError) then
    FOnUIError(Code, Msg, Guidance);
end;

procedure TVoiceManager.HandleProviderLevel(const Level01: Single);
begin
  if Assigned(FOnUILevel) then
    FOnUILevel(Level01);
end;

function TVoiceManager.StartListening(const Kind: TVoiceProviderKind; const Lang: TVoiceLanguage): Boolean;
begin
  if FState in [vssListening, vssProcessing] then
    CancelListening;

  if FProvider <> nil then
  begin
    FProvider.Dispose;
    FProvider := nil;
  end;

  FActiveKind := Kind;
  FLanguage := Lang;
  FLastTranscript := '';
  FLastErrorMsg := '';
  FLastGuidance := '';

  FProvider := CreateProvider(Kind);
  FState := vssListening;
  Result := FProvider.StartSession(Lang, HandleProviderTranscript, HandleProviderState,
    HandleProviderError, HandleProviderLevel);
  if not Result then
    FState := vssError;
end;

procedure TVoiceManager.StopListening;
begin
  if FProvider <> nil then
    FProvider.StopSession;
end;

procedure TVoiceManager.CancelListening;
begin
  ClearInsertionQueue;
  if FProvider <> nil then
  begin
    FProvider.CancelSession;
    FProvider.Dispose;
    FProvider := nil;
  end;
  FState := vssIdle;
end;

function TVoiceManager.ConsumeDirectDelta(out DeltaText: string): Boolean;
begin
  Result := False;
  DeltaText := '';
  if FProvider is TBrowserVoiceProvider then
    Result := TBrowserVoiceProvider(FProvider).TryPopDelta(DeltaText);
end;

function TVoiceManager.InsertCurrentTranscript(const OverrideText: string; out ErrorMsg: string): Boolean;
var
  ToSend: string;
begin
  if Trim(OverrideText) <> '' then
    ToSend := OverrideText
  else
    ToSend := FLastTranscript;

  Result := InsertTextIntoTarget(FTargetWnd, ToSend, ErrorMsg);
end;

procedure TVoiceManager.Shutdown;
begin
  ShutdownInsertionQueue;
  if FProvider <> nil then
  begin
    try
      FProvider.Dispose;
    except
    end;
    FProvider := nil;
  end;
  FState := vssIdle;
end;

initialization

finalization
  FreeAndNil(GVoiceManager);

end.
