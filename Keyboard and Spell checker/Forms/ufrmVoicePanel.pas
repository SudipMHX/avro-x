{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit ufrmVoicePanel;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  uVoiceInterfaces,
  uVoiceManager,
  uAvroTheme,
  uDesignTokens;

type
  TfrmVoicePanel = class(TForm)
    pnlHeader: TPanel;
    lblTitle: TLabel;
    lblTargetApp: TLabel;
    btnExpand: TButton;
    btnClose: TButton;
    pnlBody: TPanel;
    pnlControls: TPanel;
    cmbLanguage: TComboBox;
    cmbProvider: TComboBox;
    lblDuration: TLabel;
    pbWaveform: TPaintBox;
    lblStatus: TLabel;
    memoTranscript: TMemo;
    lblGuidance: TLabel;
    pnlActions: TPanel;
    btnStartStop: TButton;
    btnCancel: TButton;
    btnInsert: TButton;
    btnCopy: TButton;
    btnRetry: TButton;
    tmrDuration: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pnlHeaderMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure lblTitleMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnCloseClick(Sender: TObject);
    procedure btnExpandClick(Sender: TObject);
    procedure btnStartStopClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnInsertClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure btnRetryClick(Sender: TObject);
    procedure pbWaveformPaint(Sender: TObject);
    procedure tmrDurationTimer(Sender: TObject);
    procedure cmbLanguageChange(Sender: TObject);
    procedure cmbProviderChange(Sender: TObject);
    private
      FState:         TVoiceSessionState;
      FExpanded:      Boolean;
      FElapsedSec:    Integer;
      FLevelHistory:  array[0..23] of Single;
      FLastTargetMsg: string;

      procedure ApplyTheme;
      procedure ThemeChangedHandler;
      procedure UpdateUIForState;
      procedure SyncCombosFromSettings;
      function SelectedLanguage: TVoiceLanguage;
      function SelectedProvider: TVoiceProviderKind;
      function ConfirmBrowserCloudNoticeIfNeeded(const Kind: TVoiceProviderKind): Boolean;

      procedure HandleVoiceState(const State: TVoiceSessionState; const StatusMsg: string);
      procedure HandleVoiceTranscript(const Text: string; const IsFinal: Boolean);
      procedure HandleVoiceError(const Code, Msg, Guidance: string);
      procedure HandleVoiceLevel(const Level01: Single);
    protected
      procedure CreateParams(var Params: TCreateParams); override;
    public
      procedure PrepareForTargetWindow;
  end;

var
  frmVoicePanel: TfrmVoicePanel;

implementation

uses
  Vcl.Clipbrd,
  uWindowHandlers,
  uRegistrySettings,
  uForm1,
  ufrmAvroXMain;

{$R *.dfm}

{ TfrmVoicePanel }

procedure TfrmVoicePanel.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW or WS_EX_TOPMOST;
end;

procedure TfrmVoicePanel.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FState := vssIdle;
  FExpanded := True;
  FElapsedSec := 0;
  for I := Low(FLevelHistory) to High(FLevelHistory) do
    FLevelHistory[I] := 0;

  Font.Name := ResolveFontFamily;
  memoTranscript.Font.Name := FONT_BANGLA;
  memoTranscript.Font.Size := 11;

  cmbLanguage.Items.Clear;
  cmbLanguage.Items.Add('Bangla (bn-BD)');
  cmbLanguage.Items.Add('English (en-US)');

  cmbProvider.Items.Clear;
  cmbProvider.Items.Add('Browser Speech (bn-BD / en-US)');
  cmbProvider.Items.Add('Windows Speech API (en-US offline)');
  cmbProvider.Items.Add('Offline whisper.cpp (Optional)');

  SyncCombosFromSettings;

  VoiceManager.OnUIState := HandleVoiceState;
  VoiceManager.OnUITranscript := HandleVoiceTranscript;
  VoiceManager.OnUIError := HandleVoiceError;
  VoiceManager.OnUILevel := HandleVoiceLevel;

  AvroTheme.RegisterListener(ThemeChangedHandler);
  ApplyTheme;
  UpdateUIForState;

  // Position bottom-right of primary work area without obstructing work
  Left := Screen.WorkAreaRect.Right - Width - 24;
  Top := Screen.WorkAreaRect.Bottom - Height - 24;
end;

procedure TfrmVoicePanel.FormDestroy(Sender: TObject);
begin
  AvroTheme.UnregisterListener(ThemeChangedHandler);
  VoiceManager.OnUIState := nil;
  VoiceManager.OnUITranscript := nil;
  VoiceManager.OnUIError := nil;
  VoiceManager.OnUILevel := nil;
end;

procedure TfrmVoicePanel.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FState in [vssListening, vssProcessing] then
    VoiceManager.CancelListening;
  tmrDuration.Enabled := False;
  Action := caHide;
end;

procedure TfrmVoicePanel.FormShow(Sender: TObject);
begin
  TOPMOST(Handle);
  SyncCombosFromSettings;
  ApplyTheme;
  PrepareForTargetWindow;
  Left := Screen.WorkAreaRect.Right - Width - 20;
  Top := Screen.WorkAreaRect.Bottom - Height - 20;
  AnimateWindowReveal(Self, 150);
end;

procedure TfrmVoicePanel.PrepareForTargetWindow;
var
  Excl: array[0..2] of HWND;
  CaptionText: string;
begin
  Excl[0] := Handle;
  if Assigned(AvroMainForm1) then
    Excl[1] := AvroMainForm1.Handle
  else
    Excl[1] := 0;
  if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) then
    Excl[2] := frmAvroXMain.Handle
  else
    Excl[2] := 0;

  VoiceManager.CaptureTargetWindow(Excl);
  if VoiceManager.TargetWindow <> 0 then
  begin
    CaptionText := Trim(GetWindowCaption(VoiceManager.TargetWindow));
    if CaptionText = '' then
      CaptionText := GetWindowClassName(VoiceManager.TargetWindow);
    if Length(CaptionText) > 36 then
      CaptionText := Copy(CaptionText, 1, 33) + '...';
    FLastTargetMsg := 'Target: ' + CaptionText;
  end
  else
    FLastTargetMsg := 'Target: Click a text editor before inserting';
  lblTargetApp.Caption := FLastTargetMsg;
end;

procedure TfrmVoicePanel.SyncCombosFromSettings;
begin
  if SameText(VoiceLanguage, 'en-US') then
    cmbLanguage.ItemIndex := 1
  else
    cmbLanguage.ItemIndex := 0;

  case SettingToProviderKind(VoicePrimaryProvider) of
    vpkWindowsSAPI: cmbProvider.ItemIndex := 1;
    vpkWhisperCpp:  cmbProvider.ItemIndex := 2;
  else
    cmbProvider.ItemIndex := 0;
  end;
end;

function TfrmVoicePanel.SelectedLanguage: TVoiceLanguage;
begin
  if cmbLanguage.ItemIndex = 1 then
    Result := vlEnglishUS
  else
    Result := vlBanglaBD;
end;

function TfrmVoicePanel.SelectedProvider: TVoiceProviderKind;
begin
  case cmbProvider.ItemIndex of
    1: Result := vpkWindowsSAPI;
    2: Result := vpkWhisperCpp;
  else
    Result := vpkBrowser;
  end;
end;

procedure TfrmVoicePanel.ThemeChangedHandler;
begin
  ApplyTheme;
end;

procedure TfrmVoicePanel.ApplyTheme;
var
  P: TAvroThemePalette;
begin
  P := AvroTheme.Palette;
  AvroTheme.ApplyFormChrome(Self, True);
  pnlHeader.ParentBackground := False;
  pnlHeader.Color := P.TitleBarBg;
  pnlBody.ParentBackground := False;
  pnlBody.Color := P.SurfaceBg;
  pnlControls.ParentBackground := False;
  pnlControls.Color := P.CardBg;
  pnlActions.ParentBackground := False;
  pnlActions.Color := P.SurfaceBg;

  AvroTheme.StyleLabel(lblTitle, 0);
  AvroTheme.StyleLabel(lblTargetApp, 2);
  AvroTheme.StyleLabel(lblDuration, 1);
  AvroTheme.StyleLabel(lblStatus, 1);
  AvroTheme.StyleLabel(lblGuidance, 1);

  memoTranscript.Color := P.InputBg;
  memoTranscript.Font.Color := P.TextPrimary;
  pbWaveform.Invalidate;
end;

function TfrmVoicePanel.ConfirmBrowserCloudNoticeIfNeeded(const Kind: TVoiceProviderKind): Boolean;
begin
  if (Kind <> vpkBrowser) or (UpperCase(VoiceCloudNoticeAccepted) = 'YES') then
    Exit(True);

  Result := Application.MessageBox(
    'Browser Speech Recognition streams microphone audio to your browser''s speech service (Google Chrome or Microsoft Edge) while listening.' +
    #13#10#13#10 +
    'No audio is recorded or uploaded when Voice Typing is stopped. Continue?',
    'Avro X - Voice Privacy Notice',
    MB_YESNO or MB_ICONINFORMATION or MB_TOPMOST) = IDYES;

  if Result then
  begin
    VoiceCloudNoticeAccepted := 'YES';
    SaveSettings;
  end;
end;

procedure TfrmVoicePanel.UpdateUIForState;
var
  P: TAvroThemePalette;
  Detail: string;
  Avail: Boolean;
begin
  P := AvroTheme.Palette;
  cmbLanguage.Enabled := not (FState in [vssListening, vssProcessing]);
  cmbProvider.Enabled := not (FState in [vssListening, vssProcessing]);

  case FState of
    vssIdle:
      begin
        tmrDuration.Enabled := False;
        FElapsedSec := 0;
        lblDuration.Caption := '00:00';
        btnStartStop.Caption := 'Start Listening';
        btnStartStop.Enabled := True;
        btnCancel.Visible := False;
        btnInsert.Enabled := Trim(memoTranscript.Text) <> '';
        btnCopy.Enabled := Trim(memoTranscript.Text) <> '';
        btnRetry.Visible := False;

        Avail := VoiceManager.CheckProviderAvailability(SelectedProvider, SelectedLanguage, Detail);
        lblGuidance.Caption := Detail;
        if Avail then
          lblStatus.Caption := 'Ready - press Start Listening to dictate.'
        else
          lblStatus.Caption := 'Provider unavailable for selected language.';
        lblStatus.Font.Color := P.TextSecondary;
      end;

    vssListening:
      begin
        btnStartStop.Caption := 'Stop';
        btnStartStop.Enabled := True;
        btnCancel.Visible := True;
        btnCancel.Enabled := True;
        btnInsert.Enabled := False;
        btnCopy.Enabled := False;
        btnRetry.Visible := False;
        lblStatus.Font.Color := P.StatusSuccess;
        lblGuidance.Caption := '';
        tmrDuration.Enabled := True;
      end;

    vssProcessing:
      begin
        tmrDuration.Enabled := False;
        btnStartStop.Caption := 'Processing...';
        btnStartStop.Enabled := False;
        btnCancel.Visible := True;
        btnCancel.Enabled := True;
        btnInsert.Enabled := False;
        btnCopy.Enabled := False;
        btnRetry.Visible := False;
        lblStatus.Font.Color := P.Accent;
      end;

    vssSuccess:
      begin
        tmrDuration.Enabled := False;
        btnStartStop.Caption := 'Start Listening';
        btnStartStop.Enabled := True;
        btnCancel.Visible := False;
        btnInsert.Enabled := Trim(memoTranscript.Text) <> '';
        btnCopy.Enabled := Trim(memoTranscript.Text) <> '';
        btnRetry.Visible := True;
        lblStatus.Font.Color := P.StatusSuccess;
        lblGuidance.Caption := 'Review or edit text above, then click Insert Text.';
      end;

    vssError:
      begin
        tmrDuration.Enabled := False;
        btnStartStop.Caption := 'Start Listening';
        btnStartStop.Enabled := True;
        btnCancel.Visible := False;
        btnInsert.Enabled := Trim(memoTranscript.Text) <> '';
        btnCopy.Enabled := Trim(memoTranscript.Text) <> '';
        btnRetry.Visible := True;
        lblStatus.Font.Color := P.StatusError;
      end;
  end;

  memoTranscript.Visible := FExpanded;
  lblGuidance.Visible := FExpanded;
  if FExpanded then
  begin
    ClientHeight := MulDiv(340, CurrentPPI, 96);
    btnExpand.Caption := 'Compact';
  end
  else
  begin
    ClientHeight := MulDiv(164, CurrentPPI, 96);
    btnExpand.Caption := 'Expand';
  end;
  // Keep panel inside monitor work area after height change
  if Left + Width > Screen.WorkAreaRect.Right - 12 then
    Left := Screen.WorkAreaRect.Right - Width - 16;
  if Top + Height > Screen.WorkAreaRect.Bottom - 12 then
    Top := Screen.WorkAreaRect.Bottom - Height - 16;
  if Left < Screen.WorkAreaRect.Left + 8 then
    Left := Screen.WorkAreaRect.Left + 8;
  if Top < Screen.WorkAreaRect.Top + 8 then
    Top := Screen.WorkAreaRect.Top + 8;
  pbWaveform.Invalidate;
end;

procedure TfrmVoicePanel.btnStartStopClick(Sender: TObject);
var
  Kind: TVoiceProviderKind;
  Lang: TVoiceLanguage;
  I: Integer;
begin
  if FState = vssListening then
  begin
    VoiceManager.StopListening;
    Exit;
  end;

  if UpperCase(VoiceEnabled) = 'NO' then
  begin
    FState := vssError;
    lblStatus.Caption := 'Voice Typing is disabled in Settings.';
    lblGuidance.Caption := 'Enable Voice Typing in Avro X > Voice Typing settings.';
    UpdateUIForState;
    Exit;
  end;

  Kind := SelectedProvider;
  Lang := SelectedLanguage;
  if not ConfirmBrowserCloudNoticeIfNeeded(Kind) then
    Exit;

  PrepareForTargetWindow;
  memoTranscript.Clear;
  FElapsedSec := 0;
  lblDuration.Caption := '00:00';
  for I := Low(FLevelHistory) to High(FLevelHistory) do
    FLevelHistory[I] := 0;

  if VoiceManager.StartListening(Kind, Lang) then
  begin
    FState := vssListening;
    lblStatus.Caption := 'Listening...';
  end
  else
    FState := vssError;

  UpdateUIForState;
end;

procedure TfrmVoicePanel.btnCancelClick(Sender: TObject);
begin
  VoiceManager.CancelListening;
  FState := vssIdle;
  UpdateUIForState;
end;

procedure TfrmVoicePanel.btnRetryClick(Sender: TObject);
begin
  FState := vssIdle;
  UpdateUIForState;
  btnStartStopClick(nil);
end;

procedure TfrmVoicePanel.btnInsertClick(Sender: TObject);
var
  ErrMsg: string;
begin
  if VoiceManager.InsertCurrentTranscript(memoTranscript.Text, ErrMsg) then
  begin
    lblStatus.Caption := 'Inserted into target application.';
    lblStatus.Font.Color := AvroTheme.Palette.StatusSuccess;
  end
  else
  begin
    FState := vssError;
    lblStatus.Caption := 'Insertion failed.';
    lblGuidance.Caption := ErrMsg;
    UpdateUIForState;
  end;
end;

procedure TfrmVoicePanel.btnCopyClick(Sender: TObject);
begin
  if Trim(memoTranscript.Text) <> '' then
  begin
    Clipboard.AsText := memoTranscript.Text;
    lblStatus.Caption := 'Copied transcript to clipboard.';
    lblStatus.Font.Color := AvroTheme.Palette.StatusSuccess;
  end;
end;

procedure TfrmVoicePanel.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmVoicePanel.btnExpandClick(Sender: TObject);
begin
  FExpanded := not FExpanded;
  UpdateUIForState;
end;

procedure TfrmVoicePanel.cmbLanguageChange(Sender: TObject);
begin
  VoiceLanguage := VoiceLanguageToCode(SelectedLanguage);
  SaveSettings;
  if FState in [vssIdle, vssError] then
  begin
    FState := vssIdle;
    UpdateUIForState;
  end;
end;

procedure TfrmVoicePanel.cmbProviderChange(Sender: TObject);
begin
  VoicePrimaryProvider := ProviderKindToSetting(SelectedProvider);
  SaveSettings;
  if FState in [vssIdle, vssError] then
  begin
    FState := vssIdle;
    UpdateUIForState;
  end;
end;

procedure TfrmVoicePanel.HandleVoiceState(const State: TVoiceSessionState; const StatusMsg: string);
begin
  FState := State;
  lblStatus.Caption := StatusMsg;
  UpdateUIForState;
end;

procedure TfrmVoicePanel.HandleVoiceTranscript(const Text: string; const IsFinal: Boolean);
begin
  memoTranscript.Text := Text;
  if FState = vssSuccess then
  begin
    btnInsert.Enabled := Trim(Text) <> '';
    btnCopy.Enabled := Trim(Text) <> '';
  end;
end;

procedure TfrmVoicePanel.HandleVoiceError(const Code, Msg, Guidance: string);
begin
  FState := vssError;
  lblStatus.Caption := Msg;
  lblGuidance.Caption := Guidance;
  UpdateUIForState;
end;

procedure TfrmVoicePanel.HandleVoiceLevel(const Level01: Single);
var
  I: Integer;
begin
  for I := Low(FLevelHistory) to High(FLevelHistory) - 1 do
    FLevelHistory[I] := FLevelHistory[I + 1];
  FLevelHistory[High(FLevelHistory)] := Level01;
  pbWaveform.Invalidate;
end;

procedure TfrmVoicePanel.pbWaveformPaint(Sender: TObject);
var
  P: TAvroThemePalette;
  C: TCanvas;
  W, H, Count, I, BarW, Gap, BarH, X, Y: Integer;
  Val: Single;
begin
  P := AvroTheme.Palette;
  C := pbWaveform.Canvas;
  W := pbWaveform.Width;
  H := pbWaveform.Height;

  C.Brush.Color := P.InputBg;
  C.FillRect(Rect(0, 0, W, H));

  Count := Length(FLevelHistory);
  Gap := 3;
  BarW := (W - (Count + 1) * Gap) div Count;
  if BarW < 3 then
    BarW := 3;

  for I := 0 to Count - 1 do
  begin
    Val := FLevelHistory[I];
    if Val < 0.06 then
      Val := 0.06;
    if Val > 1.0 then
      Val := 1.0;
    BarH := Round((H - 6) * Val);
    X := Gap + I * (BarW + Gap);
    Y := (H - BarH) div 2;
    if FState = vssListening then
      C.Brush.Color := P.Accent
    else
      C.Brush.Color := P.BorderSubtle;
    C.FillRect(Rect(X, Y, X + BarW, Y + BarH));
  end;
end;

procedure TfrmVoicePanel.tmrDurationTimer(Sender: TObject);
var
  M, S: Integer;
begin
  Inc(FElapsedSec);
  M := FElapsedSec div 60;
  S := FElapsedSec mod 60;
  lblDuration.Caption := Format('%.2d:%.2d', [M, S]);
end;

procedure TfrmVoicePanel.pnlHeaderMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MoveForm_Ex(Handle, Button);
end;

procedure TfrmVoicePanel.lblTitleMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  MoveForm_Ex(Handle, Button);
end;

end.
