{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit ufrmAvroXMain;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Win.Registry,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Buttons,
  Vcl.ComCtrls,
  uDesignTokens,
  uAvroTheme,
  uGlassBackdrop,
  uAvroXLogo,
  uVoiceInterfaces,
  uVoiceManager,
  uAvroXConfig;

type
  TAvroNavButton = class(TButton)
    private
      FHover: Boolean;
      FActive: Boolean;
      procedure SetActive(const Value: Boolean);
      procedure CMMouseEnter(var Msg: TMessage); message CM_MOUSEENTER;
      procedure CMMouseLeave(var Msg: TMessage); message CM_MOUSELEAVE;
      procedure CNDrawItem(var Msg: TWMDrawItem); message CN_DRAWITEM;
    protected
      procedure CreateParams(var Params: TCreateParams); override;
    public
      constructor Create(AOwner: TComponent); override;
      property Active: Boolean read FActive write SetActive;
  end;

  TfrmAvroXMain = class(TForm)
    pnlSidebar: TPanel;
    pnlBrand: TPanel;
    imgBrandLogo: TImage;
    lblBrandTitle: TLabel;
    lblBrandTagline: TLabel;
    pnlMainArea: TPanel;
    pnlTopBar: TPanel;
    lblPageTitle: TLabel;
    lblPageDesc: TLabel;
    btnTopModeToggle: TButton;
    btnTopVoice: TButton;
    btnTopTheme: TButton;
    btnTopMinimizeTray: TButton;
    sbContent: TScrollBox;

    // Page 1: Dashboard
    pageDashboard: TPanel;
    cardDashStatus: TPanel;
    lblDashStatusTitle: TLabel;
    lblDashModeVal: TLabel;
    lblDashLayoutVal: TLabel;
    lblDashEncodingVal: TLabel;
    lblDashVoiceVal: TLabel;
    lblDashMicVal: TLabel;
    cardDashQuick: TPanel;
    lblDashQuickTitle: TLabel;
    btnDashToggleMode: TButton;
    btnDashVoicePanel: TButton;
    btnDashTopBar: TButton;
    btnDashAvroMouse: TButton;
    btnDashSpellChecker: TButton;
    cardDashShortcuts: TPanel;
    lblDashShortcutsTitle: TLabel;
    lblDashShortcutsBody: TLabel;

    // Page 2: Typing
    pageTyping: TPanel;
    cardTypPhonetic: TPanel;
    lblTypPhoneticTitle: TLabel;
    chkPhoneticPreview: TCheckBox;
    chkAutoCorrect: TCheckBox;
    chkTabBrowsing: TCheckBox;
    chkRememberCandidate: TCheckBox;
    chkPipeToDot: TCheckBox;
    chkEnableJoNukta: TCheckBox;
    lblPhoneticMode: TLabel;
    cmbPhoneticMode: TComboBox;
    btnManageAutoCorrect: TButton;
    cardTypFixed: TPanel;
    lblTypFixedTitle: TLabel;
    lblFixedStyle: TLabel;
    cmbFixedStyle: TComboBox;
    chkOldReph: TCheckBox;
    chkVowelFormat: TCheckBox;
    chkFixChandra: TCheckBox;
    chkNumPadBangla: TCheckBox;
    cardTypOutput: TPanel;
    lblTypOutputTitle: TLabel;
    rbOutputUnicode: TRadioButton;
    rbOutputANSI: TRadioButton;
    chkWarnAnsi: TCheckBox;
    lblHotkeysTitle: TLabel;
    lblModeKey: TLabel;
    cmbModeSwitchKey: TComboBox;
    lblOutputKey: TLabel;
    cmbOutputSwitchKey: TComboBox;
    lblSpellerKey: TLabel;
    cmbSpellerKey: TComboBox;
    lblVoiceKey: TLabel;
    cmbVoiceKey: TComboBox;

    // Page 3: Voice Typing
    pageVoice: TPanel;
    cardVoiceCore: TPanel;
    lblVoiceCoreTitle: TLabel;
    chkVoiceEnabled: TCheckBox;
    chkVoiceAutoPunc: TCheckBox;
    lblVoiceLangLbl: TLabel;
    cmbVoiceLanguage: TComboBox;
    lblVoiceProvLbl: TLabel;
    cmbVoiceProvider: TComboBox;
    lblVoiceBrowserLbl: TLabel;
    cmbVoiceBrowser: TComboBox;
    lblVoiceDiag: TLabel;
    btnVoiceOpenPanel: TButton;
    cardVoiceMics: TPanel;
    lblVoiceMicsTitle: TLabel;
    lstMicrophones: TListBox;
    btnRefreshMics: TButton;
    cardVoiceWhisper: TPanel;
    lblVoiceWhisperTitle: TLabel;
    lblVoiceWhisperDesc: TLabel;
    lblWhisperExe: TLabel;
    edtWhisperExe: TEdit;
    btnBrowseWhisperExe: TButton;
    lblWhisperModel: TLabel;
    edtWhisperModel: TEdit;
    btnBrowseWhisperModel: TButton;
    btnSaveWhisperPaths: TButton;

    // Page 4: Keyboard Layouts
    pageLayouts: TPanel;
    cardLayoutsList: TPanel;
    lblLayoutsTitle: TLabel;
    lblLayoutsActive: TLabel;
    lstLayouts: TListBox;
    btnLayoutActivate: TButton;
    btnLayoutViewer: TButton;
    btnLayoutEditor: TButton;
    btnLayoutInstall: TButton;

    // Page 5: Appearance
    pageAppearance: TPanel;
    cardAppTheme: TPanel;
    lblAppThemeTitle: TLabel;
    lblThemeModeLbl: TLabel;
    cmbThemeMode: TComboBox;
    lblAccentLbl: TLabel;
    pnlAccentSwatch: TPanel;
    btnPickAccent: TButton;
    btnSystemAccent: TButton;
    chkGlassTransparency: TCheckBox;
    lblGlassOpacityLbl: TLabel;
    tbGlassOpacity: TTrackBar;
    lblReducedMotionLbl: TLabel;
    cmbReducedMotion: TComboBox;
    lblUIDensityLbl: TLabel;
    cmbUIDensity: TComboBox;
    lblGlassStatus: TLabel;
    cardAppClassic: TPanel;
    lblAppClassicTitle: TLabel;
    lblClassicSkinLbl: TLabel;
    cmbClassicSkin: TComboBox;
    chkTopBarTransparent: TCheckBox;
    btnLaunchSkinDesigner: TButton;

    // Page 6: Settings
    pageSettings: TPanel;
    cardSetGeneral: TPanel;
    lblSetGeneralTitle: TLabel;
    chkStartWithWindows: TCheckBox;
    chkShowSplash: TCheckBox;
    chkShowDashboardStart: TCheckBox;
    chkAutoUpdateCheck: TCheckBox;
    lblDefaultUILbl: TLabel;
    cmbDefaultUI: TComboBox;
    lblTopBarXLbl: TLabel;
    cmbTopBarXBtn: TComboBox;
    cardSetTools: TPanel;
    lblSetToolsTitle: TLabel;
    btnToolSpellChecker: TButton;
    btnToolUnicodeBijoy: TButton;
    btnToolAvroMouse: TButton;
    cardSetBackup: TPanel;
    lblSetBackupTitle: TLabel;
    btnExportBackup: TButton;
    btnImportBackup: TButton;
    btnResetDefaults: TButton;

    // Page 7: About
    pageAbout: TPanel;
    cardAboutHero: TPanel;
    imgAboutLogo: TImage;
    lblAboutTitle: TLabel;
    lblAboutVersion: TLabel;
    lblAboutDev: TLabel;
    lblAboutUpdateStatus: TLabel;
    btnAboutCheckUpdate: TButton;
    btnAboutReleases: TButton;
    btnAboutGitHub: TButton;
    btnAboutPortfolio: TButton;

    dlgColor: TColorDialog;
    dlgOpen: TOpenDialog;
    dlgSave: TSaveDialog;

    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure NavButtonClick(Sender: TObject);
    procedure btnTopModeToggleClick(Sender: TObject);
    procedure btnTopVoiceClick(Sender: TObject);
    procedure btnTopThemeClick(Sender: TObject);
    procedure btnTopMinimizeTrayClick(Sender: TObject);
    procedure btnDashTopBarClick(Sender: TObject);
    procedure btnDashAvroMouseClick(Sender: TObject);
    procedure btnDashSpellCheckerClick(Sender: TObject);
    procedure TypingControlChange(Sender: TObject);
    procedure btnManageAutoCorrectClick(Sender: TObject);
    procedure VoiceControlChange(Sender: TObject);
    procedure btnRefreshMicsClick(Sender: TObject);
    procedure btnBrowseWhisperExeClick(Sender: TObject);
    procedure btnBrowseWhisperModelClick(Sender: TObject);
    procedure btnSaveWhisperPathsClick(Sender: TObject);
    procedure btnLayoutActivateClick(Sender: TObject);
    procedure btnLayoutViewerClick(Sender: TObject);
    procedure btnLayoutEditorClick(Sender: TObject);
    procedure btnLayoutInstallClick(Sender: TObject);
    procedure AppearanceControlChange(Sender: TObject);
    procedure btnPickAccentClick(Sender: TObject);
    procedure btnSystemAccentClick(Sender: TObject);
    procedure ClassicSkinControlChange(Sender: TObject);
    procedure btnLaunchSkinDesignerClick(Sender: TObject);
    procedure GeneralSettingChange(Sender: TObject);
    procedure btnToolUnicodeBijoyClick(Sender: TObject);
    procedure btnExportBackupClick(Sender: TObject);
    procedure btnImportBackupClick(Sender: TObject);
    procedure btnResetDefaultsClick(Sender: TObject);
    procedure btnAboutCheckUpdateClick(Sender: TObject);
    procedure btnAboutGitHubClick(Sender: TObject);
    procedure btnAboutReleasesClick(Sender: TObject);
    procedure btnAboutDevGitHubClick(Sender: TObject);
    procedure btnAboutPortfolioClick(Sender: TObject);
    private
      FIsSyncing: Boolean;
      FActivePageIdx: Integer;

      // Accessible left-aligned owner-draw sidebar navigation buttons
      FNavBtns: array[0..10] of TAvroNavButton;

      // Extended Appearance Controls (cardAppBackdrop on pageAppearance)
      cardAppBackdrop: TPanel;
      cmbWindowEffect: TComboBox;
      cmbCornerRadius: TComboBox;
      cmbFontScale: TComboBox;

      // Page 7: Themes & Gradient Studio
      pageThemes: TPanel;
      cardThemeEngine: TPanel;
      cmbThemeModeMirror: TComboBox;
      pnlGradStartSwatch: TPanel;
      pnlGradEndSwatch: TPanel;
      pbThemePreview: TPaintBox;

      // Page 8: Floating Toolbar
      pageFloatingBar: TPanel;
      cardFloatControls: TPanel;
      chkTopBarVoiceIcon: TCheckBox;
      lblFloatInfo: TLabel;

      // Page 9: Spell Checker
      pageSpellChecker: TPanel;
      cardSpellOptions: TPanel;
      chkSpellIgnoreNumber: TCheckBox;
      chkSpellIgnoreSingle: TCheckBox;
      chkSpellIgnoreAncient: TCheckBox;
      chkSpellIgnoreAssamese: TCheckBox;
      chkSpellFullSuggestion: TCheckBox;
      lblSpellNote: TLabel;

      // Page 10: Shortcuts
      pageShortcuts: TPanel;
      cardShortcuts: TPanel;
      lblShortcutRef: TLabel;

      pbTopBarBg: TPaintBox;

      procedure BuildExtendedPages;
      procedure TopBarBgPaint(Sender: TObject);
      procedure UpdateNavVisuals;
      procedure ThemePreviewPaint(Sender: TObject);
      procedure PresetButtonClick(Sender: TObject);
      procedure QuickThemeButtonClick(Sender: TObject);
      procedure PickGradStartClick(Sender: TObject);
      procedure PickGradEndClick(Sender: TObject);
      procedure FloatingBarControlChange(Sender: TObject);
      procedure FloatingDockTopClick(Sender: TObject);
      procedure SpellControlChange(Sender: TObject);
      procedure LoadSpellCheckerSettings;
      procedure SaveSpellCheckerSettings;
      procedure HandleUpdateStatus(const StatusText: string; const UpdateAvailable: Boolean; const ReleaseUrl: string);

      procedure ThemeChangedHandler;
      procedure ApplyTheme;
      procedure SelectPage(const PageIndex: Integer);
      procedure PopulateStaticCombos;
      procedure RefreshLayoutList;
      procedure RefreshSkinList;
      procedure RefreshMicrophoneList;
      procedure RefreshVoiceDiagnostic;
      procedure RefreshLogoAssets;
    public
      procedure RefreshFromAppState;
  end;

var
  frmAvroXMain: TfrmAvroXMain;

implementation

uses
  uForm1,
  uTopBar,
  clsLayout,
  uRegistrySettings,
  KeyboardLayoutLoader,
  uFileFolderHandling,
  SkinLoader,
  clsFileVersion,
  uWindowHandlers,
  ufrmVoicePanel,
  clsUpdateInfoDownloader;

{$R *.dfm}

{ TAvroNavButton }

constructor TAvroNavButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  StyleElements := [];
  DoubleBuffered := True;
  TabStop := True;
  Cursor := crHandPoint;
end;

procedure TAvroNavButton.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or BS_OWNERDRAW;
end;

procedure TAvroNavButton.SetActive(const Value: Boolean);
begin
  if FActive <> Value then
  begin
    FActive := Value;
    Invalidate;
  end;
end;

procedure TAvroNavButton.CMMouseEnter(var Msg: TMessage);
begin
  inherited;
  FHover := True;
  Invalidate;
end;

procedure TAvroNavButton.CMMouseLeave(var Msg: TMessage);
begin
  inherited;
  FHover := False;
  Invalidate;
end;

procedure TAvroNavButton.CNDrawItem(var Msg: TWMDrawItem);
var
  C: TCanvas;
  R, BarR, TxtR: TRect;
  P: TAvroThemePalette;
  FillCol, TextCol: TColor;
  CleanCaption: string;
begin
  if Msg.DrawItemStruct = nil then
    Exit;

  P := AvroTheme.Palette;
  R := ClientRect;
  C := TCanvas.Create;
  try
    C.Handle := Msg.DrawItemStruct^.hDC;

    C.Brush.Color := P.SidebarBg;
    C.FillRect(R);

    if FActive then
    begin
      if P.UseGradient then
      begin
        FillCol := BlendColors(P.SidebarBg, P.GradientStart, 0.52);
        DrawGradientSurface(C, Rect(R.Left + 2, R.Top + 2, R.Right - 2, R.Bottom - 2),
          FillCol, BlendColors(P.SidebarBg, P.GradientEnd, 0.52), 235, 220);
        DrawGradientBorder(C, Rect(R.Left + 2, R.Top + 2, R.Right - 2, R.Bottom - 2),
          P.GradientStart, P.GradientEnd, 6.0);
      end
      else
      begin
        FillCol := P.SidebarActiveBg;
        DrawRoundedPill(C, Rect(R.Left + 2, R.Top + 1, R.Right - 2, R.Bottom - 1), FillCol, P.BorderHighlight, 6.0);
      end;
      BarR := Rect(R.Left + 4, R.Top + 6, R.Left + 8, R.Bottom - 6);
      C.Brush.Color := P.Accent;
      C.FillRect(BarR);
      TextCol := ContrastTextColor(FillCol);
      C.Font.Style := [fsBold];
    end
    else if FHover then
    begin
      FillCol := P.CardHoverBg;
      DrawRoundedPill(C, Rect(R.Left + 2, R.Top + 1, R.Right - 2, R.Bottom - 1), FillCol, clNone, 6.0);
      TextCol := ContrastTextColor(FillCol);
      C.Font.Style := [];
    end
    else
    begin
      TextCol := ContrastTextColor(P.SidebarBg);
      C.Font.Style := [];
    end;

    CleanCaption := StringReplace(Caption, '&&', '&', [rfReplaceAll]);
    C.Brush.Style := bsClear;
    C.Font.Name := ResolveFontFamily;
    C.Font.Height := -MulDiv(13, CurrentPPI, 96);
    C.Font.Color := TextCol;
    TxtR := Rect(R.Left + MulDiv(16, CurrentPPI, 96), R.Top, R.Right - MulDiv(8, CurrentPPI, 96), R.Bottom);
    DrawText(C.Handle, PChar(CleanCaption), Length(CleanCaption), TxtR,
      DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);

    if (Msg.DrawItemStruct^.itemState and ODS_FOCUS) <> 0 then
      C.DrawFocusRect(Rect(R.Left + 3, R.Top + 2, R.Right - 3, R.Bottom - 2));
  finally
    C.Handle := 0;
    C.Free;
  end;
end;

{ TfrmAvroXMain }

procedure TfrmAvroXMain.FormCreate(Sender: TObject);
var
  Ver: TFileVersion;
begin
  FIsSyncing := True;
  try
    Font.Name := ResolveFontFamily;
    BuildExtendedPages;
    PopulateStaticCombos;
    RefreshLogoAssets;

    Ver := TFileVersion.Create;
    try
      lblAboutVersion.Caption := Format('Avro X (Engine Base %d.%d.%d.%d) - MPL-2.0 Open Source License',
        [Ver.VerMajor, Ver.VerMinor, Ver.VerRelease, Ver.VerBuild]);
    finally
      Ver.Free;
    end;
  finally
    FIsSyncing := False;
  end;

  if Assigned(Updater) then
    Updater.OnStatus := HandleUpdateStatus;
  AvroTheme.RegisterListener(ThemeChangedHandler);
  ApplyTheme;
  SelectPage(0);
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.FormDestroy(Sender: TObject);
begin
  if Assigned(Updater) then
    Updater.OnStatus := nil;
  AvroTheme.UnregisterListener(ThemeChangedHandler);
end;

procedure TfrmAvroXMain.FormShow(Sender: TObject);
var
  WA: TRect;
begin
  WA := Screen.WorkAreaRect;
  if Width > WA.Width - 36 then
    Width := WA.Width - 36;
  if Height > WA.Height - 36 then
    Height := WA.Height - 36;
  Left := WA.Left + (WA.Width - Width) div 2;
  Top := WA.Top + (WA.Height - Height) div 2;

  ApplyTheme;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  // Keep background typing hook and tray running; hide dashboard instead of terminating
  CanClose := False;
  Hide;
end;

procedure TfrmAvroXMain.ThemeChangedHandler;
begin
  ApplyTheme;
end;

procedure TfrmAvroXMain.ApplyTheme;
var
  P: TAvroThemePalette;
  Cards: array[0..20] of TPanel;
  I: Integer;
begin
  P := AvroTheme.Palette;
  AvroTheme.ApplyFormChrome(Self, False);

  pnlSidebar.ParentBackground := False;
  pnlSidebar.Color := P.SidebarBg;
  pnlBrand.ParentBackground := False;
  pnlBrand.Color := P.SidebarBg;
  pnlMainArea.ParentBackground := False;
  pnlMainArea.Color := P.WindowBg;
  pnlTopBar.ParentBackground := False;
  pnlTopBar.Color := P.TitleBarBg;
  sbContent.Color := P.SurfaceBg;

  pageDashboard.Color := P.SurfaceBg;
  pageTyping.Color := P.SurfaceBg;
  pageVoice.Color := P.SurfaceBg;
  pageLayouts.Color := P.SurfaceBg;
  pageAppearance.Color := P.SurfaceBg;
  pageSettings.Color := P.SurfaceBg;
  pageAbout.Color := P.SurfaceBg;
  pageThemes.Color := P.SurfaceBg;
  pageFloatingBar.Color := P.SurfaceBg;
  pageSpellChecker.Color := P.SurfaceBg;
  pageShortcuts.Color := P.SurfaceBg;

  Cards[0] := cardDashStatus;
  Cards[1] := cardDashQuick;
  Cards[2] := cardDashShortcuts;
  Cards[3] := cardTypPhonetic;
  Cards[4] := cardTypFixed;
  Cards[5] := cardTypOutput;
  Cards[6] := cardVoiceCore;
  Cards[7] := cardVoiceMics;
  Cards[8] := cardVoiceWhisper;
  Cards[9] := cardLayoutsList;
  Cards[10] := cardAppTheme;
  Cards[11] := cardAppClassic;
  Cards[12] := cardSetGeneral;
  Cards[13] := cardSetTools;
  Cards[14] := cardSetBackup;
  Cards[15] := cardAboutHero;
  Cards[16] := cardAppBackdrop;
  Cards[17] := cardThemeEngine;
  Cards[18] := cardFloatControls;
  Cards[19] := cardSpellOptions;
  Cards[20] := cardShortcuts;
  for I := Low(Cards) to High(Cards) do
  begin
    if Cards[I] = nil then
      Continue;
    Cards[I].AlignWithMargins := True;
    Cards[I].Margins.SetBounds(0, 0, 0, 12);
    AvroTheme.StyleCard(Cards[I]);
  end;

  AvroTheme.StyleLabel(lblBrandTitle, 0);
  AvroTheme.StyleLabel(lblBrandTagline, 2);
  AvroTheme.StyleLabel(lblPageTitle, 0);
  AvroTheme.StyleLabel(lblPageDesc, 1);
  AvroTheme.StyleLabel(lblAboutDev, 0);
  AvroTheme.StyleLabel(lblAboutUpdateStatus, 1);
  AvroTheme.StyleLabel(lblFloatInfo, 1);
  AvroTheme.StyleLabel(lblSpellNote, 1);
  AvroTheme.StyleLabel(lblShortcutRef, 1);

  for I := Low(FNavBtns) to High(FNavBtns) do
  begin
    if FNavBtns[I] = nil then
      Continue;
    FNavBtns[I].Font.Name := Font.Name;
    FNavBtns[I].Invalidate;
  end;
  UpdateNavVisuals;

  if Assigned(pbTopBarBg) then
    pbTopBarBg.Invalidate;

  pnlAccentSwatch.StyleElements := [];
  pnlAccentSwatch.ParentBackground := False;
  pnlAccentSwatch.Color := P.Accent;
  if Assigned(pnlGradStartSwatch) then
  begin
    pnlGradStartSwatch.StyleElements := [];
    pnlGradStartSwatch.ParentBackground := False;
    pnlGradStartSwatch.Color := P.GradientStart;
  end;
  if Assigned(pnlGradEndSwatch) then
  begin
    pnlGradEndSwatch.StyleElements := [];
    pnlGradEndSwatch.ParentBackground := False;
    pnlGradEndSwatch.Color := P.GradientEnd;
  end;
  if Assigned(pbThemePreview) then
    pbThemePreview.Invalidate;

  lstLayouts.Color := P.InputBg;
  lstLayouts.Font.Color := P.TextPrimary;
  lstMicrophones.Color := P.InputBg;
  lstMicrophones.Font.Color := P.TextPrimary;
  edtWhisperExe.Color := P.InputBg;
  edtWhisperExe.Font.Color := P.TextPrimary;
  edtWhisperModel.Color := P.InputBg;
  edtWhisperModel.Font.Color := P.TextPrimary;

  lblGlassStatus.Caption := 'Active Surface: ' + GetGlassCapabilitySummary;
  Invalidate;
end;

procedure TfrmAvroXMain.TopBarBgPaint(Sender: TObject);
var
  P: TAvroThemePalette;
  R, LineR: TRect;
  C: TCanvas;
begin
  if not Assigned(pbTopBarBg) then
    Exit;
  P := AvroTheme.Palette;
  C := pbTopBarBg.Canvas;
  R := pbTopBarBg.ClientRect;

  if P.UseGradient then
    DrawGradientSurface(C, R,
      BlendColors(P.TitleBarBg, P.GradientStart, 0.32),
      BlendColors(P.TitleBarBg, P.GradientEnd, 0.32))
  else
  begin
    C.Brush.Color := P.TitleBarBg;
    C.FillRect(R);
  end;

  LineR := Rect(R.Left, R.Bottom - 3, R.Right, R.Bottom);
  if P.UseGradient then
    DrawGradientSurface(C, LineR, P.GradientStart, P.GradientEnd)
  else
  begin
    C.Brush.Color := P.Accent;
    C.FillRect(LineR);
  end;
end;

procedure TfrmAvroXMain.UpdateNavVisuals;
var
  I: Integer;
begin
  for I := Low(FNavBtns) to High(FNavBtns) do
  begin
    if FNavBtns[I] = nil then
      Continue;
    FNavBtns[I].Active := FNavBtns[I].Tag = FActivePageIdx;
    FNavBtns[I].Invalidate;
  end;
end;

procedure TfrmAvroXMain.PopulateStaticCombos;
var
  I: Integer;
begin
  cmbPhoneticMode.Items.Clear;
  cmbPhoneticMode.Items.Add('Character + Dictionary (CHAR)');
  cmbPhoneticMode.Items.Add('Dictionary First (DICT)');
  cmbPhoneticMode.Items.Add('Classic Phonetic / No Hint (ONLYCHAR)');

  cmbFixedStyle.Items.Clear;
  cmbFixedStyle.Items.Add('Modern Typing Style (Recommended)');
  cmbFixedStyle.Items.Add('Old Typing Style');

  cmbModeSwitchKey.Items.Clear;
  cmbModeSwitchKey.Items.Add('CTRL+SPACE');
  for I := 1 to 12 do
    cmbModeSwitchKey.Items.Add('F' + IntToStr(I));

  cmbOutputSwitchKey.Items.Clear;
  cmbSpellerKey.Items.Clear;
  for I := 1 to 12 do
  begin
    cmbOutputSwitchKey.Items.Add('F' + IntToStr(I));
    cmbSpellerKey.Items.Add('F' + IntToStr(I));
  end;

  cmbVoiceKey.Items.Clear;
  cmbVoiceKey.Items.Add('CTRL+SHIFT+V');
  cmbVoiceKey.Items.Add('CTRL+F8');
  cmbVoiceKey.Items.Add('CTRL+F9');
  cmbVoiceKey.Items.Add('CTRL+F10');
  cmbVoiceKey.Items.Add('NONE');

  cmbVoiceLanguage.Items.Clear;
  cmbVoiceLanguage.Items.Add('Bangla (bn-BD)');
  cmbVoiceLanguage.Items.Add('English (en-US)');

  cmbVoiceProvider.Items.Clear;
  cmbVoiceProvider.Items.Add('Browser Speech (Chrome / Edge)');
  cmbVoiceProvider.Items.Add('Windows Speech API (Offline EN)');
  cmbVoiceProvider.Items.Add('Optional whisper.cpp (Offline)');

  cmbVoiceBrowser.Items.Clear;
  cmbVoiceBrowser.Items.Add('Auto (Chrome then Edge)');
  cmbVoiceBrowser.Items.Add('Google Chrome');
  cmbVoiceBrowser.Items.Add('Microsoft Edge');

  cmbThemeMode.Items.Clear;
  cmbThemeMode.Items.Add('System Adaptive (Follow Windows)');
  cmbThemeMode.Items.Add('Light');
  cmbThemeMode.Items.Add('Dark');
  cmbThemeMode.Items.Add('Mica (Windows 11)');
  cmbThemeMode.Items.Add('Acrylic');
  cmbThemeMode.Items.Add('Glassmorphism (Frosted)');
  cmbThemeMode.Items.Add('Aurora Gradient');
  cmbThemeMode.Items.Add('Ocean Gradient');
  cmbThemeMode.Items.Add('Custom Theme');
  if Assigned(cmbThemeModeMirror) then
    cmbThemeModeMirror.Items.Assign(cmbThemeMode.Items);

  if Assigned(cmbWindowEffect) then
  begin
    cmbWindowEffect.Items.Clear;
    cmbWindowEffect.Items.Add('Auto (Match Theme)');
    cmbWindowEffect.Items.Add('Windows 11 Mica');
    cmbWindowEffect.Items.Add('Mica Alt (Tabbed)');
    cmbWindowEffect.Items.Add('Acrylic Blur');
    cmbWindowEffect.Items.Add('None (Solid Opaque)');
  end;

  if Assigned(cmbCornerRadius) then
  begin
    cmbCornerRadius.Items.Clear;
    cmbCornerRadius.Items.Add('Rounded (Windows 11)');
    cmbCornerRadius.Items.Add('Rounded Small');
    cmbCornerRadius.Items.Add('Square');
  end;

  if Assigned(cmbFontScale) then
  begin
    cmbFontScale.Items.Clear;
    cmbFontScale.Items.Add('90%');
    cmbFontScale.Items.Add('95%');
    cmbFontScale.Items.Add('100% (Default)');
    cmbFontScale.Items.Add('110%');
    cmbFontScale.Items.Add('120%');
    cmbFontScale.Items.Add('130%');
  end;

  cmbReducedMotion.Items.Clear;
  cmbReducedMotion.Items.Add('System Default');
  cmbReducedMotion.Items.Add('Always Reduce Motion');
  cmbReducedMotion.Items.Add('Enable Animations');

  cmbUIDensity.Items.Clear;
  cmbUIDensity.Items.Add('Comfortable');
  cmbUIDensity.Items.Add('Compact');

  cmbDefaultUI.Items.Clear;
  cmbDefaultUI.Items.Add('Last UI State');
  cmbDefaultUI.Items.Add('Top Bar');
  cmbDefaultUI.Items.Add('System Tray Icon');

  cmbTopBarXBtn.Items.Clear;
  cmbTopBarXBtn.Items.Add('Show Menu');
  cmbTopBarXBtn.Items.Add('Minimize to Tray');
  cmbTopBarXBtn.Items.Add('Exit Application');
end;

procedure TfrmAvroXMain.SelectPage(const PageIndex: Integer);
begin
  FActivePageIdx := PageIndex;
  pageDashboard.Visible := PageIndex = 0;
  pageTyping.Visible := PageIndex = 1;
  pageVoice.Visible := PageIndex = 2;
  pageLayouts.Visible := PageIndex = 3;
  pageAppearance.Visible := PageIndex = 4;
  pageSettings.Visible := PageIndex = 5;
  pageAbout.Visible := PageIndex = 6;
  pageThemes.Visible := PageIndex = 7;
  pageFloatingBar.Visible := PageIndex = 8;
  pageSpellChecker.Visible := PageIndex = 9;
  pageShortcuts.Visible := PageIndex = 10;

  sbContent.VertScrollBar.Position := 0;

  case PageIndex of
    0:
      begin
        lblPageTitle.Caption := 'Dashboard';
        lblPageDesc.Caption := 'Live keyboard status, voice readiness, and quick controls.';
      end;
    1:
      begin
        lblPageTitle.Caption := 'Typing Preferences';
        lblPageDesc.Caption := 'Configure Avro Phonetic, fixed keyboard layouts, and Unicode/ANSI encoding.';
      end;
    2:
      begin
        lblPageTitle.Caption := 'Voice Typing';
        lblPageDesc.Caption := 'Bangla (bn-BD) and English (en-US) speech recognition providers and microphones.';
        RefreshMicrophoneList;
        RefreshVoiceDiagnostic;
      end;
    3:
      begin
        lblPageTitle.Caption := 'Keyboard Layout';
        lblPageDesc.Caption := 'Switch layouts, inspect visual keymaps, or open Layout Editor.';
        RefreshLayoutList;
      end;
    4:
      begin
        lblPageTitle.Caption := 'Appearance';
        lblPageDesc.Caption := 'Configure Mica/Acrylic translucency, window corners, motion, density, and scale.';
      end;
    5:
      begin
        lblPageTitle.Caption := 'Startup & Behavior';
        lblPageDesc.Caption := 'Startup behavior, tools, configuration backup, and reset options.';
      end;
    6:
      begin
        lblPageTitle.Caption := 'About Avro X';
        lblPageDesc.Caption := 'Developer credits, open-source license notice, and GitHub update checks.';
      end;
    7:
      begin
        lblPageTitle.Caption := 'Themes & Gradient Studio';
        lblPageDesc.Caption := 'Select Light, Dark, Adaptive, Mica, Acrylic, or Gradient palettes with live preview.';
      end;
    8:
      begin
        lblPageTitle.Caption := 'Floating Toolbar';
        lblPageDesc.Caption := 'Configure microphone button, docking, auto-transparency, and TopBar skins.';
        RefreshSkinList;
      end;
    9:
      begin
        lblPageTitle.Caption := 'Spell Checker';
        lblPageDesc.Caption := 'Manage Bangla spell checking options and launch Avro Spell Checker.';
        LoadSpellCheckerSettings;
      end;
    10:
      begin
        lblPageTitle.Caption := 'Shortcuts';
        lblPageDesc.Caption := 'Customize global mode, output encoding, speller, and voice typing hotkeys.';
      end;
  end;
  UpdateNavVisuals;
end;

procedure TfrmAvroXMain.NavButtonClick(Sender: TObject);
begin
  if Sender is TButton then
    SelectPage(TButton(Sender).Tag);
end;

procedure TfrmAvroXMain.RefreshLayoutList;
var
  I: Integer;
  ActiveName, ItemName: string;
begin
  lstLayouts.Items.BeginUpdate;
  try
    lstLayouts.Items.Clear;
    lstLayouts.Items.Add('Avro Phonetic (avrophonetic*)');
    if Assigned(KeyboardLayouts) then
    begin
      for I := 0 to KeyboardLayouts.Count - 1 do
        lstLayouts.Items.Add(RemoveExtension(KeyboardLayouts[I]));
    end;

    if Assigned(AvroMainForm1) then
      ActiveName := AvroMainForm1.GetMyCurrentLayout
    else
      ActiveName := DefaultLayout;

    if SameText(ActiveName, 'avrophonetic*') then
    begin
      lblLayoutsActive.Caption := 'Active Layout: Avro Phonetic';
      if lstLayouts.Items.Count > 0 then
        lstLayouts.ItemIndex := 0;
    end
    else
    begin
      lblLayoutsActive.Caption := 'Active Layout: ' + ActiveName;
      for I := 1 to lstLayouts.Items.Count - 1 do
      begin
        ItemName := lstLayouts.Items[I];
        if SameText(ItemName, ActiveName) then
        begin
          lstLayouts.ItemIndex := I;
          Break;
        end;
      end;
    end;
  finally
    lstLayouts.Items.EndUpdate;
  end;
end;

procedure TfrmAvroXMain.RefreshSkinList;
var
  Skins: TStringList;
  I: Integer;
  SName: string;
begin
  Skins := TStringList.Create;
  try
    GetFileList(GetAvroDataDir + 'Skin\*.avroskin', Skins);
    FIsSyncing := True;
    try
      cmbClassicSkin.Items.BeginUpdate;
      try
        cmbClassicSkin.Items.Clear;
        cmbClassicSkin.Items.Add('Default Internal Skin (internalskin*)');
        for I := 0 to Skins.Count - 1 do
          cmbClassicSkin.Items.Add(RemoveExtension(Skins[I]));

        if SameText(InterfaceSkin, 'internalskin*') then
          cmbClassicSkin.ItemIndex := 0
        else
        begin
          cmbClassicSkin.ItemIndex := 0;
          for I := 1 to cmbClassicSkin.Items.Count - 1 do
          begin
            SName := cmbClassicSkin.Items[I];
            if SameText(SName, InterfaceSkin) then
            begin
              cmbClassicSkin.ItemIndex := I;
              Break;
            end;
          end;
        end;
      finally
        cmbClassicSkin.Items.EndUpdate;
      end;
    finally
      FIsSyncing := False;
    end;
  finally
    Skins.Free;
  end;
end;

procedure TfrmAvroXMain.RefreshMicrophoneList;
var
  Count: Integer;
begin
  Count := VoiceManager.GetMicrophones(lstMicrophones.Items);
  if Count = 0 then
  begin
    lstMicrophones.Items.Add('(No Windows recording device detected)');
    lblDashMicVal.Caption := 'Microphone: None detected';
  end
  else
  begin
    lstMicrophones.ItemIndex := 0;
    lblDashMicVal.Caption := 'Microphone: ' + lstMicrophones.Items[0];
  end;
end;

procedure TfrmAvroXMain.RefreshVoiceDiagnostic;
var
  Kind: TVoiceProviderKind;
  Lang: TVoiceLanguage;
  Detail: string;
  OK: Boolean;
begin
  Kind := SettingToProviderKind(VoicePrimaryProvider);
  Lang := CodeToVoiceLanguage(VoiceLanguage);
  OK := VoiceManager.CheckProviderAvailability(Kind, Lang, Detail);
  lblVoiceDiag.Caption := Detail;
  if OK then
  begin
    lblVoiceDiag.Font.Color := AvroTheme.Palette.StatusSuccess;
    lblDashVoiceVal.Caption := 'Voice Typing: Ready (' + VoiceLanguageDisplayName(Lang) + ')';
  end
  else
  begin
    lblVoiceDiag.Font.Color := AvroTheme.Palette.StatusWarning;
    lblDashVoiceVal.Caption := 'Voice Typing: ' + Detail;
  end;
end;

procedure TfrmAvroXMain.RefreshFromAppState;
var
  ModeStr, LayoutStr: string;
  Idx: Integer;
begin
  FIsSyncing := True;
  try
    // Dashboard live readouts
    if Assigned(AvroMainForm1) and Assigned(AvroMainForm1.KeyLayout) then
    begin
      if AvroMainForm1.GetMyCurrentKeyboardMode = bangla then
      begin
        ModeStr := 'Bangla Mode (Active)';
        btnTopModeToggle.Caption := 'Mode: Bangla';
      end
      else
      begin
        ModeStr := 'English / System Default';
        btnTopModeToggle.Caption := 'Mode: English';
      end;
      LayoutStr := AvroMainForm1.GetMyCurrentLayout;
    end
    else
    begin
      ModeStr := 'English / System Default';
      btnTopModeToggle.Caption := 'Mode: English';
      LayoutStr := DefaultLayout;
    end;

    if SameText(LayoutStr, 'avrophonetic*') then
      LayoutStr := 'Avro Phonetic';

    lblDashModeVal.Caption := 'Input Mode: ' + ModeStr;
    lblDashLayoutVal.Caption := 'Keyboard Layout: ' + LayoutStr;
    if OutputIsBijoy = 'YES' then
      lblDashEncodingVal.Caption := 'Output Encoding: ANSI (Bijoy)'
    else
      lblDashEncodingVal.Caption := 'Output Encoding: Unicode (Recommended)';

    if IsFormVisible('TopBar') then
      btnDashTopBar.Caption := 'Hide Floating TopBar'
    else
      btnDashTopBar.Caption := 'Show Floating TopBar';

    lblDashShortcutsBody.Caption := Format(
      'Switch Bangla / English: %s' + #13#10 +
      'Switch Unicode / ANSI: Shift + %s' + #13#10 +
      'Launch Spell Checker: Ctrl + %s' + #13#10 +
      'Open Voice Typing: %s',
      [ModeSwitchKey, ToggleOutputModeKey, SpellerLauncherKey, VoiceLauncherKey]);

    // Typing page
    chkPhoneticPreview.Checked := ShowPrevWindow = 'YES';
    chkAutoCorrect.Checked := PhoneticAutoCorrect = 'YES';
    chkTabBrowsing.Checked := TabBrowsing = 'YES';
    chkRememberCandidate.Checked := SaveCandidate = 'YES';
    chkPipeToDot.Checked := PipeToDot = 'YES';
    chkEnableJoNukta.Checked := EnableJoNukta = 'YES';

    if PhoneticMode = 'DICT' then
      cmbPhoneticMode.ItemIndex := 1
    else if PhoneticMode = 'ONLYCHAR' then
      cmbPhoneticMode.ItemIndex := 2
    else
      cmbPhoneticMode.ItemIndex := 0;

    if FullOldStyleTyping = 'YES' then
      cmbFixedStyle.ItemIndex := 1
    else
      cmbFixedStyle.ItemIndex := 0;
    chkOldReph.Checked := OldStyleReph = 'YES';
    chkVowelFormat.Checked := VowelFormating = 'YES';
    chkFixChandra.Checked := AutomaticallyFixChandra = 'YES';
    chkNumPadBangla.Checked := NumPadBangla = 'YES';

    rbOutputANSI.Checked := OutputIsBijoy = 'YES';
    rbOutputUnicode.Checked := OutputIsBijoy <> 'YES';
    chkWarnAnsi.Checked := ShowOutputwarning = 'YES';

    Idx := cmbModeSwitchKey.Items.IndexOf(ModeSwitchKey);
    if Idx >= 0 then cmbModeSwitchKey.ItemIndex := Idx;
    Idx := cmbOutputSwitchKey.Items.IndexOf(ToggleOutputModeKey);
    if Idx >= 0 then cmbOutputSwitchKey.ItemIndex := Idx;
    Idx := cmbSpellerKey.Items.IndexOf(SpellerLauncherKey);
    if Idx >= 0 then cmbSpellerKey.ItemIndex := Idx;
    Idx := cmbVoiceKey.Items.IndexOf(VoiceLauncherKey);
    if Idx >= 0 then cmbVoiceKey.ItemIndex := Idx;

    // Voice page
    chkVoiceEnabled.Checked := VoiceEnabled <> 'NO';
    chkVoiceAutoPunc.Checked := VoiceAutoPunctuation <> 'NO';
    if SameText(VoiceLanguage, 'en-US') then
      cmbVoiceLanguage.ItemIndex := 1
    else
      cmbVoiceLanguage.ItemIndex := 0;

    case SettingToProviderKind(VoicePrimaryProvider) of
      vpkWindowsSAPI: cmbVoiceProvider.ItemIndex := 1;
      vpkWhisperCpp:  cmbVoiceProvider.ItemIndex := 2;
    else
      cmbVoiceProvider.ItemIndex := 0;
    end;

    if VoiceBrowserChoice = 'CHROME' then
      cmbVoiceBrowser.ItemIndex := 1
    else if VoiceBrowserChoice = 'EDGE' then
      cmbVoiceBrowser.ItemIndex := 2
    else
      cmbVoiceBrowser.ItemIndex := 0;

    edtWhisperExe.Text := VoiceWhisperExePath;
    edtWhisperModel.Text := VoiceWhisperModelPath;

    // Appearance & Themes sync
    case AvroTheme.Mode of
      atmLight:   cmbThemeMode.ItemIndex := 1;
      atmDark:    cmbThemeMode.ItemIndex := 2;
      atmMica:    cmbThemeMode.ItemIndex := 3;
      atmAcrylic: cmbThemeMode.ItemIndex := 4;
      atmGlass:   cmbThemeMode.ItemIndex := 5;
      atmAurora:  cmbThemeMode.ItemIndex := 6;
      atmOcean:   cmbThemeMode.ItemIndex := 7;
      atmCustom:  cmbThemeMode.ItemIndex := 8;
    else
      cmbThemeMode.ItemIndex := 0;
    end;
    if Assigned(cmbThemeModeMirror) then
      cmbThemeModeMirror.ItemIndex := cmbThemeMode.ItemIndex;

    if Assigned(cmbWindowEffect) then
    begin
      case AvroTheme.WindowEffect of
        aweMica:    cmbWindowEffect.ItemIndex := 1;
        aweMicaAlt: cmbWindowEffect.ItemIndex := 2;
        aweAcrylic: cmbWindowEffect.ItemIndex := 3;
        aweNone:    cmbWindowEffect.ItemIndex := 4;
      else
        cmbWindowEffect.ItemIndex := 0;
      end;
    end;

    if Assigned(cmbCornerRadius) then
    begin
      case AvroTheme.CornerRadius of
        acrRoundSmall: cmbCornerRadius.ItemIndex := 1;
        acrNone:       cmbCornerRadius.ItemIndex := 2;
      else
        cmbCornerRadius.ItemIndex := 0;
      end;
    end;

    if Assigned(cmbFontScale) then
    begin
      case AvroTheme.FontScalePct of
        90:  cmbFontScale.ItemIndex := 0;
        95:  cmbFontScale.ItemIndex := 1;
        110: cmbFontScale.ItemIndex := 3;
        120: cmbFontScale.ItemIndex := 4;
        130: cmbFontScale.ItemIndex := 5;
      else
        cmbFontScale.ItemIndex := 2;
      end;
    end;

    chkGlassTransparency.Checked := AvroTheme.TransparencyEnabled;
    tbGlassOpacity.Position := AvroTheme.GlassOpacity;
    if AvroTheme.ReducedMotionPref = 'YES' then
      cmbReducedMotion.ItemIndex := 1
    else if AvroTheme.ReducedMotionPref = 'NO' then
      cmbReducedMotion.ItemIndex := 2
    else
      cmbReducedMotion.ItemIndex := 0;

    if AvroTheme.Density = audCompact then
      cmbUIDensity.ItemIndex := 1
    else
      cmbUIDensity.ItemIndex := 0;

    chkTopBarTransparent.Checked := TopBarTransparent = 'YES';
    if Assigned(chkTopBarVoiceIcon) then
      chkTopBarVoiceIcon.Checked := UpperCase(TopBarVoiceIcon) <> 'NO';

    LoadSpellCheckerSettings;

    // Settings page
    chkStartWithWindows.Checked := StartWithWindows = 'YES';
    chkShowSplash.Checked := ShowSplash = 'YES';
    chkShowDashboardStart.Checked := AvroXShowDashboardOnStart = 'YES';
    chkAutoUpdateCheck.Checked := AvroUpdateCheck = 'YES';

    if DefaultUIMode = 'TOP BAR' then
      cmbDefaultUI.ItemIndex := 1
    else if DefaultUIMode = 'ICON' then
      cmbDefaultUI.ItemIndex := 2
    else
      cmbDefaultUI.ItemIndex := 0;

    if TopBarXButton = 'MINIMIZE' then
      cmbTopBarXBtn.ItemIndex := 1
    else if TopBarXButton = 'EXIT' then
      cmbTopBarXBtn.ItemIndex := 2
    else
      cmbTopBarXBtn.ItemIndex := 0;

    RefreshMicrophoneList;
    RefreshVoiceDiagnostic;
    RefreshLayoutList;
    RefreshSkinList;
  finally
    FIsSyncing := False;
  end;
end;

procedure TfrmAvroXMain.btnTopModeToggleClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
  begin
    AvroMainForm1.ToggleMode;
    RefreshFromAppState;
  end;
end;

procedure TfrmAvroXMain.btnTopVoiceClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.OpenVoiceTyping;
end;

procedure TfrmAvroXMain.btnTopThemeClick(Sender: TObject);
var
  NextMode: TAvroThemeMode;
begin
  case AvroTheme.Mode of
    atmAdaptive: NextMode := atmLight;
    atmLight:    NextMode := atmDark;
    atmDark:     NextMode := atmMica;
    atmMica:     NextMode := atmAcrylic;
    atmAcrylic:  NextMode := atmGlass;
    atmGlass:    NextMode := atmAurora;
    atmAurora:   NextMode := atmOcean;
  else
    NextMode := atmAdaptive;
  end;
  AvroTheme.SetThemeMode(NextMode);
  SaveSettings;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.btnTopMinimizeTrayClick(Sender: TObject);
begin
  Hide;
  if Assigned(AvroMainForm1) then
    AvroMainForm1.ShowOnTray;
end;

procedure TfrmAvroXMain.btnDashTopBarClick(Sender: TObject);
begin
  if not Assigned(AvroMainForm1) then
    Exit;

  if IsFormVisible('TopBar') then
    AvroMainForm1.Jumptosystemtray1Click(nil)
  else
    AvroMainForm1.RestoreFromTray;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.btnDashAvroMouseClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.AvroMouseClicknType2Click(nil);
end;

procedure TfrmAvroXMain.btnDashSpellCheckerClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.Spellcheck1Click(nil);
end;

procedure TfrmAvroXMain.TypingControlChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if chkPhoneticPreview.Checked then ShowPrevWindow := 'YES' else ShowPrevWindow := 'NO';
  if chkAutoCorrect.Checked then PhoneticAutoCorrect := 'YES' else PhoneticAutoCorrect := 'NO';
  if chkTabBrowsing.Checked then TabBrowsing := 'YES' else TabBrowsing := 'NO';
  if chkRememberCandidate.Checked then SaveCandidate := 'YES' else SaveCandidate := 'NO';
  if chkPipeToDot.Checked then PipeToDot := 'YES' else PipeToDot := 'NO';
  if chkEnableJoNukta.Checked then EnableJoNukta := 'YES' else EnableJoNukta := 'NO';

  case cmbPhoneticMode.ItemIndex of
    1: PhoneticMode := 'DICT';
    2: PhoneticMode := 'ONLYCHAR';
  else
    PhoneticMode := 'CHAR';
  end;

  if cmbFixedStyle.ItemIndex = 1 then FullOldStyleTyping := 'YES' else FullOldStyleTyping := 'NO';
  if chkOldReph.Checked then OldStyleReph := 'YES' else OldStyleReph := 'NO';
  if chkVowelFormat.Checked then VowelFormating := 'YES' else VowelFormating := 'NO';
  if chkFixChandra.Checked then AutomaticallyFixChandra := 'YES' else AutomaticallyFixChandra := 'NO';
  if chkNumPadBangla.Checked then NumPadBangla := 'YES' else NumPadBangla := 'NO';

  if rbOutputANSI.Checked then OutputIsBijoy := 'YES' else OutputIsBijoy := 'NO';
  if chkWarnAnsi.Checked then ShowOutputwarning := 'YES' else ShowOutputwarning := 'NO';

  if cmbModeSwitchKey.ItemIndex >= 0 then
    ModeSwitchKey := cmbModeSwitchKey.Items[cmbModeSwitchKey.ItemIndex];
  if cmbOutputSwitchKey.ItemIndex >= 0 then
    ToggleOutputModeKey := cmbOutputSwitchKey.Items[cmbOutputSwitchKey.ItemIndex];
  if cmbSpellerKey.ItemIndex >= 0 then
    SpellerLauncherKey := cmbSpellerKey.Items[cmbSpellerKey.ItemIndex];
  if cmbVoiceKey.ItemIndex >= 0 then
    VoiceLauncherKey := cmbVoiceKey.Items[cmbVoiceKey.ItemIndex];

  if Assigned(AvroMainForm1) then
    AvroMainForm1.RefreshSettings
  else
    SaveSettings;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.btnManageAutoCorrectClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.ManageAutoCorrectentries1Click(nil);
end;

procedure TfrmAvroXMain.VoiceControlChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if chkVoiceEnabled.Checked then VoiceEnabled := 'YES' else VoiceEnabled := 'NO';
  if chkVoiceAutoPunc.Checked then VoiceAutoPunctuation := 'YES' else VoiceAutoPunctuation := 'NO';

  if cmbVoiceLanguage.ItemIndex = 1 then
    VoiceLanguage := 'en-US'
  else
    VoiceLanguage := 'bn-BD';

  case cmbVoiceProvider.ItemIndex of
    1: VoicePrimaryProvider := 'WINDOWS_SAPI';
    2: VoicePrimaryProvider := 'WHISPER_CPP';
  else
    VoicePrimaryProvider := 'BROWSER';
  end;

  case cmbVoiceBrowser.ItemIndex of
    1: VoiceBrowserChoice := 'CHROME';
    2: VoiceBrowserChoice := 'EDGE';
  else
    VoiceBrowserChoice := 'AUTO';
  end;

  SaveSettings;
  RefreshVoiceDiagnostic;
end;

procedure TfrmAvroXMain.btnRefreshMicsClick(Sender: TObject);
begin
  RefreshMicrophoneList;
end;

procedure TfrmAvroXMain.btnBrowseWhisperExeClick(Sender: TObject);
begin
  dlgOpen.Filter := 'Executable (*.exe)|*.exe|All files (*.*)|*.*';
  if dlgOpen.Execute then
    edtWhisperExe.Text := dlgOpen.FileName;
end;

procedure TfrmAvroXMain.btnBrowseWhisperModelClick(Sender: TObject);
begin
  dlgOpen.Filter := 'GGML Model (*.bin)|*.bin|All files (*.*)|*.*';
  if dlgOpen.Execute then
    edtWhisperModel.Text := dlgOpen.FileName;
end;

procedure TfrmAvroXMain.btnSaveWhisperPathsClick(Sender: TObject);
begin
  VoiceWhisperExePath := Trim(edtWhisperExe.Text);
  VoiceWhisperModelPath := Trim(edtWhisperModel.Text);
  SaveSettings;
  RefreshVoiceDiagnostic;
end;

procedure TfrmAvroXMain.btnLayoutActivateClick(Sender: TObject);
var
  Idx: Integer;
  Sel: string;
begin
  if not Assigned(AvroMainForm1) then
    Exit;
  Idx := lstLayouts.ItemIndex;
  if Idx <= 0 then
    Sel := 'avrophonetic*'
  else
    Sel := lstLayouts.Items[Idx];

  AvroMainForm1.KeyLayout.CurrentKeyboardLayout := Sel;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.btnLayoutViewerClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.Showactivekeyboardlayout1Click(nil);
end;

procedure TfrmAvroXMain.btnLayoutEditorClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.KeyboardLayoutEditorBuildcustomlayouts1Click(nil);
end;

procedure TfrmAvroXMain.btnLayoutInstallClick(Sender: TObject);
begin
  dlgOpen.Filter := 'Avro Keyboard Layout (*.avrolayout)|*.avrolayout';
  if dlgOpen.Execute then
  begin
    if InstallLayout(dlgOpen.FileName) then
    begin
      FreeAndNil(KeyboardLayouts);
      LoadKeyboardLayoutNames;
      if Assigned(AvroMainForm1) then
        AvroMainForm1.Initmenu;
      RefreshLayoutList;
    end;
  end;
end;

procedure TfrmAvroXMain.AppearanceControlChange(Sender: TObject);
var
  Mode: TAvroThemeMode;
  SelIdx: Integer;
begin
  if FIsSyncing then
    Exit;

  if (Sender = cmbThemeModeMirror) and Assigned(cmbThemeModeMirror) then
    SelIdx := cmbThemeModeMirror.ItemIndex
  else
    SelIdx := cmbThemeMode.ItemIndex;

  case SelIdx of
    1: Mode := atmLight;
    2: Mode := atmDark;
    3: Mode := atmMica;
    4: Mode := atmAcrylic;
    5: Mode := atmGlass;
    6: Mode := atmAurora;
    7: Mode := atmOcean;
    8: Mode := atmCustom;
  else
    Mode := atmAdaptive;
  end;
  AvroTheme.SetThemeMode(Mode);

  if Assigned(cmbWindowEffect) then
  begin
    case cmbWindowEffect.ItemIndex of
      1: AvroTheme.SetWindowEffect(aweMica);
      2: AvroTheme.SetWindowEffect(aweMicaAlt);
      3: AvroTheme.SetWindowEffect(aweAcrylic);
      4: AvroTheme.SetWindowEffect(aweNone);
    else
      AvroTheme.SetWindowEffect(aweAuto);
    end;
  end;

  if Assigned(cmbCornerRadius) then
  begin
    case cmbCornerRadius.ItemIndex of
      1: AvroTheme.SetCornerRadius(acrRoundSmall);
      2: AvroTheme.SetCornerRadius(acrNone);
    else
      AvroTheme.SetCornerRadius(acrRound);
    end;
  end;

  if Assigned(cmbFontScale) then
  begin
    case cmbFontScale.ItemIndex of
      0: AvroTheme.SetFontScalePct(90);
      1: AvroTheme.SetFontScalePct(95);
      3: AvroTheme.SetFontScalePct(110);
      4: AvroTheme.SetFontScalePct(120);
      5: AvroTheme.SetFontScalePct(130);
    else
      AvroTheme.SetFontScalePct(100);
    end;
  end;

  AvroTheme.SetTransparencyEnabled(chkGlassTransparency.Checked);
  AvroTheme.SetGlassOpacity(Byte(tbGlassOpacity.Position));

  case cmbReducedMotion.ItemIndex of
    1: AvroTheme.SetReducedMotionPref('YES');
    2: AvroTheme.SetReducedMotionPref('NO');
  else
    AvroTheme.SetReducedMotionPref('SYSTEM');
  end;

  if cmbUIDensity.ItemIndex = 1 then
    AvroTheme.SetDensity(audCompact)
  else
    AvroTheme.SetDensity(audComfortable);

  SaveSettings;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.btnPickAccentClick(Sender: TObject);
begin
  dlgColor.Color := AvroTheme.AccentColor;
  if dlgColor.Execute then
  begin
    AvroTheme.SetAccentColor(dlgColor.Color);
    SaveSettings;
  end;
end;

procedure TfrmAvroXMain.btnSystemAccentClick(Sender: TObject);
begin
  AvroTheme.SetAccentColor(GetWindowsAccentColor(AVROX_DEFAULT_ACCENT));
  SaveSettings;
end;

procedure TfrmAvroXMain.ClassicSkinControlChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if cmbClassicSkin.ItemIndex <= 0 then
    InterfaceSkin := 'internalskin*'
  else
    InterfaceSkin := cmbClassicSkin.Items[cmbClassicSkin.ItemIndex];

  if chkTopBarTransparent.Checked then
    TopBarTransparent := 'YES'
  else
    TopBarTransparent := 'NO';

  if Assigned(AvroMainForm1) then
    AvroMainForm1.RefreshSettings
  else
    SaveSettings;
end;

procedure TfrmAvroXMain.btnLaunchSkinDesignerClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.SkinDesignerDesignyourownskin1Click(nil);
end;

procedure TfrmAvroXMain.GeneralSettingChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if chkStartWithWindows.Checked then StartWithWindows := 'YES' else StartWithWindows := 'NO';
  if chkShowSplash.Checked then ShowSplash := 'YES' else ShowSplash := 'NO';
  if chkShowDashboardStart.Checked then AvroXShowDashboardOnStart := 'YES' else AvroXShowDashboardOnStart := 'NO';
  if chkAutoUpdateCheck.Checked then AvroUpdateCheck := 'YES' else AvroUpdateCheck := 'NO';

  case cmbDefaultUI.ItemIndex of
    1: DefaultUIMode := 'TOP BAR';
    2: DefaultUIMode := 'ICON';
  else
    DefaultUIMode := 'LASTUI';
  end;

  case cmbTopBarXBtn.ItemIndex of
    1: TopBarXButton := 'MINIMIZE';
    2: TopBarXButton := 'EXIT';
  else
    TopBarXButton := 'SHOW MENU';
  end;

  if Assigned(AvroMainForm1) then
    AvroMainForm1.RefreshSettings
  else
    SaveSettings;
end;

procedure TfrmAvroXMain.btnToolUnicodeBijoyClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.UnicodetoBijoytextconverter1Click(nil);
end;

procedure TfrmAvroXMain.btnExportBackupClick(Sender: TObject);
var
  ErrMsg: string;
begin
  dlgSave.Filter := 'Avro X Config Backup (*.json)|*.json';
  dlgSave.DefaultExt := 'json';
  dlgSave.FileName := 'avro-x-settings-backup.json';
  if dlgSave.Execute then
  begin
    if ExportConfigBackupJSON(dlgSave.FileName, ErrMsg) then
      Application.MessageBox('Configuration exported successfully.', 'Avro X', MB_OK or MB_ICONINFORMATION)
    else
      Application.MessageBox(PChar('Export failed: ' + ErrMsg), 'Avro X', MB_OK or MB_ICONERROR);
  end;
end;

procedure TfrmAvroXMain.btnImportBackupClick(Sender: TObject);
var
  ErrMsg: string;
begin
  dlgOpen.Filter := 'Avro X Config Backup (*.json)|*.json';
  if dlgOpen.Execute then
  begin
    if ImportConfigBackupJSON(dlgOpen.FileName, ErrMsg) then
    begin
      if Assigned(AvroMainForm1) then
        AvroMainForm1.RefreshSettings;
      RefreshFromAppState;
      Application.MessageBox('Configuration imported and applied.', 'Avro X', MB_OK or MB_ICONINFORMATION);
    end
    else
      Application.MessageBox(PChar('Import failed: ' + ErrMsg), 'Avro X', MB_OK or MB_ICONERROR);
  end;
end;

procedure TfrmAvroXMain.btnResetDefaultsClick(Sender: TObject);
begin
  if Application.MessageBox('Reset all Avro X settings to recommended defaults?', 'Avro X',
    MB_YESNO or MB_ICONQUESTION) = IDYES then
  begin
    ResetAvroXSettingsToDefaults;
    if Assigned(AvroMainForm1) then
      AvroMainForm1.RefreshSettings;
    RefreshFromAppState;
  end;
end;

procedure TfrmAvroXMain.btnAboutCheckUpdateClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.CheckupdateforAvroKeyboard1Click(nil);
end;

procedure TfrmAvroXMain.btnAboutGitHubClick(Sender: TObject);
begin
  Execute_Something('https://github.com/SudipMHX/avro-x');
end;

procedure TfrmAvroXMain.btnAboutReleasesClick(Sender: TObject);
begin
  Execute_Something(GITHUB_RELEASES_PAGE);
end;

procedure TfrmAvroXMain.btnAboutDevGitHubClick(Sender: TObject);
begin
  Execute_Something('https://github.com/SudipMHX');
end;

procedure TfrmAvroXMain.btnAboutPortfolioClick(Sender: TObject);
begin
  Execute_Something('https://sudipmhx.vercel.app');
end;

procedure TfrmAvroXMain.RefreshLogoAssets;
var
  SideBrand, SideAbout: Integer;
begin
  SideBrand := MulDiv(38, CurrentPPI, 96);
  SideAbout := MulDiv(64, CurrentPPI, 96);
  if Assigned(imgBrandLogo) then
    AssignAvroXLogoToImage(imgBrandLogo, SideBrand);
  if Assigned(imgAboutLogo) then
    AssignAvroXLogoToImage(imgAboutLogo, SideAbout);
end;

procedure TfrmAvroXMain.HandleUpdateStatus(const StatusText: string; const UpdateAvailable: Boolean;
  const ReleaseUrl: string);
begin
  if Assigned(lblAboutUpdateStatus) then
  begin
    lblAboutUpdateStatus.Caption := StatusText;
    if UpdateAvailable then
      lblAboutUpdateStatus.Font.Color := AvroTheme.Palette.StatusSuccess
    else
      lblAboutUpdateStatus.Font.Color := AvroTheme.Palette.TextSecondary;
  end;
end;

procedure TfrmAvroXMain.BuildExtendedPages;
  function MakeNavBtn(const ATag, ATop: Integer; const ACaption: string): TAvroNavButton;
  begin
    Result := TAvroNavButton.Create(Self);
    Result.Parent := pnlSidebar;
    Result.Align := alTop;
    Result.Top := ATop;
    Result.Height := 32;
    Result.AlignWithMargins := True;
    Result.Margins.SetBounds(2, 2, 2, 2);
    Result.Tag := ATag;
    Result.Caption := ACaption;
    Result.OnClick := NavButtonClick;
  end;

  function MakePage(const AHeight: Integer): TPanel;
  begin
    Result := TPanel.Create(Self);
    Result.Parent := sbContent;
    Result.Left := 20;
    Result.Top := 16;
    Result.Width := 740;
    Result.Height := AHeight;
    Result.Align := alTop;
    Result.BevelOuter := bvNone;
    Result.Visible := False;
  end;

  function MakeCard(const ParentPage: TPanel; const ATop, AHeight: Integer; const ATitle: string): TPanel;
  var
    Lbl: TLabel;
  begin
    Result := TPanel.Create(Self);
    Result.Parent := ParentPage;
    Result.Left := 0;
    Result.Top := ATop;
    Result.Width := 740;
    Result.Height := AHeight;
    Result.Align := alTop;
    Result.BevelOuter := bvNone;

    Lbl := TLabel.Create(Self);
    Lbl.Parent := Result;
    Lbl.Left := 18;
    Lbl.Top := 14;
    Lbl.Caption := ATitle;
    Lbl.Font.Name := ResolveFontFamily;
    Lbl.Font.Height := -15;
    Lbl.Font.Style := [fsBold];
  end;

  function MakeLabel(const AParent: TWinControl; const ALeft, ATop: Integer; const ACaption: string): TLabel;
  begin
    Result := TLabel.Create(Self);
    Result.Parent := AParent;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Caption := ACaption;
  end;

  function MakeBtn(const AParent: TWinControl; const ATag, ALeft, ATop, AWidth, AHeight: Integer;
    const ACaption: string; const OnClickProc: TNotifyEvent): TButton;
  begin
    Result := TButton.Create(Self);
    Result.Parent := AParent;
    Result.Tag := ATag;
    Result.Left := ALeft;
    Result.Top := ATop;
    Result.Width := AWidth;
    Result.Height := AHeight;
    Result.Caption := ACaption;
    Result.OnClick := OnClickProc;
  end;

const
  PRESET_NAMES: array[0..5] of string = ('Aurora', 'Ocean', 'Sunset', 'Emerald', 'Minimal', 'Defaults');
  QUICK_THEMES: array[0..8] of string = ('Adaptive', 'Light', 'Dark', 'Mica', 'Acrylic', 'Glassmorphism', 'Aurora', 'Ocean', 'Custom');
var
  I: Integer;
begin
  // 0. Modern top header gradient canvas
  pbTopBarBg := TPaintBox.Create(Self);
  pbTopBarBg.Parent := pnlTopBar;
  pbTopBarBg.Align := alClient;
  pbTopBarBg.OnPaint := TopBarBgPaint;
  pbTopBarBg.SendToBack;

  // 1. Accessible left-aligned sidebar navigation buttons (in display order)
  FNavBtns[0]  := MakeNavBtn(0,  80,  'Dashboard');
  FNavBtns[1]  := MakeNavBtn(4,  116, 'Appearance');
  FNavBtns[2]  := MakeNavBtn(7,  152, 'Themes');
  FNavBtns[3]  := MakeNavBtn(8,  188, 'Floating Toolbar');
  FNavBtns[4]  := MakeNavBtn(2,  224, 'Voice Typing');
  FNavBtns[5]  := MakeNavBtn(3,  260, 'Keyboard Layout');
  FNavBtns[6]  := MakeNavBtn(1,  296, 'Typing Preferences');
  FNavBtns[7]  := MakeNavBtn(9,  332, 'Spell Checker');
  FNavBtns[8]  := MakeNavBtn(10, 368, 'Shortcuts');
  FNavBtns[9]  := MakeNavBtn(5,  404, 'Startup && Behavior');
  FNavBtns[10] := MakeNavBtn(6,  440, 'About Avro X');

  // 2. Extend pageAppearance with Window Effect / Corner Radius / Font Scale
  cardAppBackdrop := MakeCard(pageAppearance, 322, 134, 'Windows 11 Material, Corners & Scale');
  MakeLabel(cardAppBackdrop, 18, 50, 'Window Effect:');
  cmbWindowEffect := TComboBox.Create(Self);
  cmbWindowEffect.Parent := cardAppBackdrop;
  cmbWindowEffect.SetBounds(152, 47, 190, 27);
  cmbWindowEffect.Style := csDropDownList;
  cmbWindowEffect.OnChange := AppearanceControlChange;

  MakeLabel(cardAppBackdrop, 366, 50, 'Window Corners:');
  cmbCornerRadius := TComboBox.Create(Self);
  cmbCornerRadius.Parent := cardAppBackdrop;
  cmbCornerRadius.SetBounds(486, 47, 190, 27);
  cmbCornerRadius.Style := csDropDownList;
  cmbCornerRadius.OnChange := AppearanceControlChange;

  MakeLabel(cardAppBackdrop, 18, 92, 'Interface Scale:');
  cmbFontScale := TComboBox.Create(Self);
  cmbFontScale.Parent := cardAppBackdrop;
  cmbFontScale.SetBounds(152, 89, 190, 27);
  cmbFontScale.Style := csDropDownList;
  cmbFontScale.OnChange := AppearanceControlChange;

  // 3. Page 7: Themes & Gradient Studio
  pageThemes := MakePage(520);
  cardThemeEngine := MakeCard(pageThemes, 0, 466, 'Theme Modes, Gradients & Accent Studio');

  MakeLabel(cardThemeEngine, 18, 50, 'Active Theme:');
  cmbThemeModeMirror := TComboBox.Create(Self);
  cmbThemeModeMirror.Parent := cardThemeEngine;
  cmbThemeModeMirror.SetBounds(132, 47, 240, 27);
  cmbThemeModeMirror.Style := csDropDownList;
  cmbThemeModeMirror.OnChange := AppearanceControlChange;

  MakeBtn(cardThemeEngine, 0, 386, 46, 136, 28, 'Accent Color...', btnPickAccentClick);
  MakeBtn(cardThemeEngine, 0, 530, 46, 150, 28, 'System Accent', btnSystemAccentClick);

  MakeLabel(cardThemeEngine, 18, 90, 'Quick Switch:');
  for I := 0 to 8 do
    MakeBtn(cardThemeEngine, I, 18 + (I mod 5) * 136, 114 + (I div 5) * 34, 128, 28,
      QUICK_THEMES[I], QuickThemeButtonClick);

  MakeLabel(cardThemeEngine, 18, 190, 'Gradient Presets:');
  for I := 0 to 5 do
    MakeBtn(cardThemeEngine, I, 18 + I * 114, 214, 106, 28, PRESET_NAMES[I], PresetButtonClick);

  MakeLabel(cardThemeEngine, 18, 256, 'Gradient Start:');
  pnlGradStartSwatch := TPanel.Create(Self);
  pnlGradStartSwatch.Parent := cardThemeEngine;
  pnlGradStartSwatch.SetBounds(132, 252, 34, 26);
  pnlGradStartSwatch.BevelOuter := bvNone;
  MakeBtn(cardThemeEngine, 0, 174, 252, 118, 26, 'Pick Start...', PickGradStartClick);

  MakeLabel(cardThemeEngine, 326, 256, 'Gradient End:');
  pnlGradEndSwatch := TPanel.Create(Self);
  pnlGradEndSwatch.Parent := cardThemeEngine;
  pnlGradEndSwatch.SetBounds(424, 252, 34, 26);
  pnlGradEndSwatch.BevelOuter := bvNone;
  MakeBtn(cardThemeEngine, 0, 466, 252, 118, 26, 'Pick End...', PickGradEndClick);

  MakeLabel(cardThemeEngine, 18, 294, 'Live Surface Preview:');
  pbThemePreview := TPaintBox.Create(Self);
  pbThemePreview.Parent := cardThemeEngine;
  pbThemePreview.SetBounds(18, 318, 690, 132);
  pbThemePreview.OnPaint := ThemePreviewPaint;

  // 4. Page 8: Floating Toolbar (moves cardAppClassic cleanly here)
  pageFloatingBar := MakePage(420);
  cardFloatControls := MakeCard(pageFloatingBar, 0, 152, 'Floating Language & Voice Bar');
  chkTopBarVoiceIcon := TCheckBox.Create(Self);
  chkTopBarVoiceIcon.Parent := cardFloatControls;
  chkTopBarVoiceIcon.SetBounds(18, 48, 460, 22);
  chkTopBarVoiceIcon.Caption := 'Show Microphone / Voice Typing button on Floating TopBar';
  chkTopBarVoiceIcon.OnClick := FloatingBarControlChange;

  MakeBtn(cardFloatControls, 0, 18, 82, 196, 30, 'Show / Hide TopBar', btnDashTopBarClick);
  MakeBtn(cardFloatControls, 0, 224, 82, 196, 30, 'Dock TopBar to Top Edge', FloatingDockTopClick);

  lblFloatInfo := MakeLabel(cardFloatControls, 18, 122,
    'Floating bar supports dragging, screen-edge clamping, position persistence, always-on-top, and DPI awareness.');

  cardAppClassic.Parent := pageFloatingBar;
  cardAppClassic.Top := 166;
  pageAppearance.Height := 472;

  // 5. Page 9: Spell Checker
  pageSpellChecker := MakePage(380);
  cardSpellOptions := MakeCard(pageSpellChecker, 0, 318, 'Bangla Spell Checker Preferences');

  chkSpellIgnoreNumber := TCheckBox.Create(Self);
  chkSpellIgnoreNumber.Parent := cardSpellOptions;
  chkSpellIgnoreNumber.SetBounds(18, 48, 420, 22);
  chkSpellIgnoreNumber.Caption := 'Ignore words containing numbers';
  chkSpellIgnoreNumber.OnClick := SpellControlChange;

  chkSpellIgnoreSingle := TCheckBox.Create(Self);
  chkSpellIgnoreSingle.Parent := cardSpellOptions;
  chkSpellIgnoreSingle.SetBounds(18, 78, 420, 22);
  chkSpellIgnoreSingle.Caption := 'Ignore single-character words';
  chkSpellIgnoreSingle.OnClick := SpellControlChange;

  chkSpellIgnoreAncient := TCheckBox.Create(Self);
  chkSpellIgnoreAncient.Parent := cardSpellOptions;
  chkSpellIgnoreAncient.SetBounds(18, 108, 420, 22);
  chkSpellIgnoreAncient.Caption := 'Ignore archaic / ancient Bangla spellings';
  chkSpellIgnoreAncient.OnClick := SpellControlChange;

  chkSpellIgnoreAssamese := TCheckBox.Create(Self);
  chkSpellIgnoreAssamese.Parent := cardSpellOptions;
  chkSpellIgnoreAssamese.SetBounds(18, 138, 420, 22);
  chkSpellIgnoreAssamese.Caption := 'Ignore Assamese characters';
  chkSpellIgnoreAssamese.OnClick := SpellControlChange;

  chkSpellFullSuggestion := TCheckBox.Create(Self);
  chkSpellFullSuggestion.Parent := cardSpellOptions;
  chkSpellFullSuggestion.SetBounds(18, 168, 420, 22);
  chkSpellFullSuggestion.Caption := 'Generate full dictionary suggestion list (more thorough)';
  chkSpellFullSuggestion.OnClick := SpellControlChange;

  MakeBtn(cardSpellOptions, 0, 18, 210, 220, 34, 'Open Avro Spell Checker', btnDashSpellCheckerClick);
  lblSpellNote := MakeLabel(cardSpellOptions, 18, 260,
    'Changes sync directly with HKCU\Software\OmicronLab\Avro Spell Checker used by AvroSpell.dll.');

  // 6. Page 10: Shortcuts (reparents hotkey controls cleanly from cardTypOutput)
  pageShortcuts := MakePage(360);
  cardShortcuts := MakeCard(pageShortcuts, 0, 290, 'Global Hotkeys & Shortcuts');
  lblHotkeysTitle.Parent := cardShortcuts;
  lblHotkeysTitle.Caption := 'Customize global shortcuts (changes apply immediately):';
  lblHotkeysTitle.Top := 44;

  lblModeKey.Parent := cardShortcuts;
  lblModeKey.Top := 76;
  cmbModeSwitchKey.Parent := cardShortcuts;
  cmbModeSwitchKey.Top := 100;

  lblOutputKey.Parent := cardShortcuts;
  lblOutputKey.Top := 76;
  cmbOutputSwitchKey.Parent := cardShortcuts;
  cmbOutputSwitchKey.Top := 100;

  lblSpellerKey.Parent := cardShortcuts;
  lblSpellerKey.Top := 76;
  cmbSpellerKey.Parent := cardShortcuts;
  cmbSpellerKey.Top := 100;

  lblVoiceKey.Parent := cardShortcuts;
  lblVoiceKey.Top := 76;
  cmbVoiceKey.Parent := cardShortcuts;
  cmbVoiceKey.Top := 100;

  lblShortcutRef := MakeLabel(cardShortcuts, 18, 148,
    'Built-in Shortcuts:' + #13#10 +
    '  - Mode Switch (Bangla / English): Uses Mode Switch key above (default F12)' + #13#10 +
    '  - Output Encoding Toggle (Unicode / ANSI): Shift + Output key' + #13#10 +
    '  - Launch Spell Checker: Ctrl + Speller key (default Ctrl+F7)' + #13#10 +
    '  - Toggle Voice Typing Panel: Selected Voice Typing hotkey (default Ctrl+Shift+V)');
  lblShortcutRef.AutoSize := True;

  lblTypOutputTitle.Caption := 'Output Encoding';
  cardTypOutput.Height := 90;
  pageTyping.Height := 540;
end;

procedure TfrmAvroXMain.ThemePreviewPaint(Sender: TObject);
var
  C: TCanvas;
  R, InnerR, LogoR: TRect;
  P: TAvroThemePalette;
  ModeName, EffName: string;
begin
  if not Assigned(pbThemePreview) then
    Exit;
  C := pbThemePreview.Canvas;
  R := pbThemePreview.ClientRect;
  P := AvroTheme.Palette;

  DrawGradientSurface(C, R, P.GradientStart, P.GradientEnd, 240, 220);

  InnerR := Rect(R.Left + 12, R.Top + 12, R.Right - 12, R.Bottom - 12);
  C.Brush.Color := P.CardBg;
  C.FillRect(InnerR);
  DrawGradientBorder(C, InnerR, P.GradientStart, P.GradientEnd, 8.0);

  LogoR := Rect(InnerR.Left + 16, InnerR.Top + 18, InnerR.Left + 74, InnerR.Top + 76);
  DrawAvroXLogo(C, LogoR);

  ModeName := AvroTheme.ModeToSettingString(AvroTheme.Mode);
  EffName := AvroXWindowEffect;
  C.Brush.Style := bsClear;
  C.Font.Name := Font.Name;
  C.Font.Height := -16;
  C.Font.Style := [fsBold];
  C.Font.Color := P.TextPrimary;
  C.TextOut(InnerR.Left + 92, InnerR.Top + 22, 'Avro X Surface Preview - ' + ModeName);

  C.Font.Height := -13;
  C.Font.Style := [];
  C.Font.Color := P.TextSecondary;
  C.TextOut(InnerR.Left + 92, InnerR.Top + 48,
    Format('Effect: %s | Accent: %s | Gradient: %s -> %s',
    [EffName, AvroXAccentColor, AvroXGradientStart, AvroXGradientEnd]));

  C.Brush.Style := bsSolid;
  C.Brush.Color := P.Accent;
  C.FillRect(Rect(InnerR.Left + 92, InnerR.Top + 74, InnerR.Left + 216, InnerR.Top + 98));
  C.Font.Color := P.AccentText;
  C.Font.Height := -12;
  C.TextOut(InnerR.Left + 110, InnerR.Top + 79, 'Accent Button');
end;

procedure TfrmAvroXMain.PresetButtonClick(Sender: TObject);
var
  TagIdx: Integer;
begin
  if not (Sender is TButton) then
    Exit;
  TagIdx := TButton(Sender).Tag;
  case TagIdx of
    0: // Aurora
      begin
        AvroTheme.SetThemeMode(atmAurora);
        AvroTheme.SetGradientColors(AVROX_AURORA_START, AVROX_AURORA_END);
        AvroTheme.SetAccentColor(AVROX_AURORA_MID);
      end;
    1: // Ocean
      begin
        AvroTheme.SetThemeMode(atmOcean);
        AvroTheme.SetGradientColors(AVROX_OCEAN_START, AVROX_OCEAN_END);
        AvroTheme.SetAccentColor(AVROX_OCEAN_START);
      end;
    2: // Sunset
      begin
        AvroTheme.SetThemeMode(atmCustom);
        AvroTheme.SetGradientColors(AVROX_SUNSET_START, AVROX_SUNSET_END);
        AvroTheme.SetAccentColor(AVROX_SUNSET_START);
      end;
    3: // Emerald
      begin
        AvroTheme.SetThemeMode(atmCustom);
        AvroTheme.SetGradientColors(AVROX_EMERALD_START, AVROX_EMERALD_END);
        AvroTheme.SetAccentColor(AVROX_EMERALD_START);
      end;
    4: // Minimal
      begin
        AvroTheme.SetThemeMode(atmCustom);
        AvroTheme.SetGradientColors($006B6B6B, $003F3F3F);
        AvroTheme.SetAccentColor(AVROX_DEFAULT_ACCENT);
      end;
  else // Restore theme defaults
    begin
      AvroTheme.SetThemeMode(atmAdaptive);
      AvroTheme.SetWindowEffect(aweAuto);
      AvroTheme.SetCornerRadius(acrRound);
      AvroTheme.SetAccentColor(AVROX_DEFAULT_ACCENT);
      AvroTheme.SetGradientColors(AVROX_AURORA_START, AVROX_AURORA_END);
      AvroTheme.SetTransparencyEnabled(True);
      AvroTheme.SetGlassOpacity(234);
      AvroTheme.SetFontScalePct(100);
    end;
  end;
  SaveSettings;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.QuickThemeButtonClick(Sender: TObject);
var
  Mode: TAvroThemeMode;
begin
  if not (Sender is TButton) then
    Exit;
  case TButton(Sender).Tag of
    1: Mode := atmLight;
    2: Mode := atmDark;
    3: Mode := atmMica;
    4: Mode := atmAcrylic;
    5: Mode := atmGlass;
    6: Mode := atmAurora;
    7: Mode := atmOcean;
    8: Mode := atmCustom;
  else
    Mode := atmAdaptive;
  end;
  AvroTheme.SetThemeMode(Mode);
  SaveSettings;
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.PickGradStartClick(Sender: TObject);
begin
  dlgColor.Color := AvroTheme.GradientStart;
  if dlgColor.Execute then
  begin
    AvroTheme.SetThemeMode(atmCustom);
    AvroTheme.SetGradientColors(dlgColor.Color, AvroTheme.GradientEnd);
    SaveSettings;
    RefreshFromAppState;
  end;
end;

procedure TfrmAvroXMain.PickGradEndClick(Sender: TObject);
begin
  dlgColor.Color := AvroTheme.GradientEnd;
  if dlgColor.Execute then
  begin
    AvroTheme.SetThemeMode(atmCustom);
    AvroTheme.SetGradientColors(AvroTheme.GradientStart, dlgColor.Color);
    SaveSettings;
    RefreshFromAppState;
  end;
end;

procedure TfrmAvroXMain.FloatingBarControlChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if Assigned(chkTopBarVoiceIcon) and chkTopBarVoiceIcon.Checked then
    TopBarVoiceIcon := 'YES'
  else
    TopBarVoiceIcon := 'NO';

  if Assigned(AvroMainForm1) then
    AvroMainForm1.RefreshSettings
  else
    SaveSettings;
end;

procedure TfrmAvroXMain.FloatingDockTopClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) then
    AvroMainForm1.TopBarDocToTop;
end;

procedure TfrmAvroXMain.LoadSpellCheckerSettings;
var
  Reg: TRegistry;
  PrevSync: Boolean;
  function ReadFlag(const KeyName, DefVal: string): Boolean;
  var
    S: string;
  begin
    if Reg.ValueExists(KeyName) then
      S := UpperCase(Trim(Reg.ReadString(KeyName)))
    else
      S := UpperCase(DefVal);
    Result := S = 'YES';
  end;
begin
  if not Assigned(chkSpellIgnoreNumber) then
    Exit;

  PrevSync := FIsSyncing;
  FIsSyncing := True;
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly('Software\OmicronLab\Avro Spell Checker') then
    begin
      chkSpellIgnoreNumber.Checked := ReadFlag('IgnoreNumber', 'YES');
      chkSpellIgnoreSingle.Checked := ReadFlag('IgnoreSingle', 'YES');
      chkSpellIgnoreAncient.Checked := ReadFlag('IgnoreAncient', 'YES');
      chkSpellIgnoreAssamese.Checked := ReadFlag('IgnoreAssamese', 'YES');
      chkSpellFullSuggestion.Checked := ReadFlag('FullSuggestion', 'NO');
      Reg.CloseKey;
    end
    else
    begin
      chkSpellIgnoreNumber.Checked := True;
      chkSpellIgnoreSingle.Checked := True;
      chkSpellIgnoreAncient.Checked := True;
      chkSpellIgnoreAssamese.Checked := True;
      chkSpellFullSuggestion.Checked := False;
    end;
  finally
    Reg.Free;
    FIsSyncing := PrevSync;
  end;
end;

procedure TfrmAvroXMain.SaveSpellCheckerSettings;
var
  Reg: TRegistry;
  function BoolToYesNo(const B: Boolean): string;
  begin
    if B then Result := 'YES' else Result := 'NO';
  end;
begin
  if not Assigned(chkSpellIgnoreNumber) then
    Exit;

  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKey('Software\OmicronLab\Avro Spell Checker', True) then
    begin
      Reg.WriteString('IgnoreNumber', BoolToYesNo(chkSpellIgnoreNumber.Checked));
      Reg.WriteString('IgnoreSingle', BoolToYesNo(chkSpellIgnoreSingle.Checked));
      Reg.WriteString('IgnoreAncient', BoolToYesNo(chkSpellIgnoreAncient.Checked));
      Reg.WriteString('IgnoreAssamese', BoolToYesNo(chkSpellIgnoreAssamese.Checked));
      Reg.WriteString('FullSuggestion', BoolToYesNo(chkSpellFullSuggestion.Checked));
      Reg.CloseKey;
    end;
  finally
    Reg.Free;
  end;
end;

procedure TfrmAvroXMain.SpellControlChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;
  SaveSpellCheckerSettings;
end;

end.
