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
      FHoverAlpha: Single;
      FHoverTarget: Single;
      FOnRequestAnim: TNotifyEvent;
      procedure SetActive(const Value: Boolean);
      procedure CMMouseEnter(var Msg: TMessage); message CM_MOUSEENTER;
      procedure CMMouseLeave(var Msg: TMessage); message CM_MOUSELEAVE;
      procedure BMSetStyle(var Msg: TMessage); message BM_SETSTYLE;
      procedure WMEraseBkgnd(var Msg: TWMEraseBkgnd); message WM_ERASEBKGND;
      procedure WMPaint(var Msg: TWMPaint); message WM_PAINT;
      procedure CNDrawItem(var Msg: TWMDrawItem); message CN_DRAWITEM;
      procedure PaintNavToCanvas(const C: TCanvas; const R: TRect; const HasFocus: Boolean);
    protected
      procedure CreateParams(var Params: TCreateParams); override;
      procedure CreateWnd; override;
      procedure SetButtonStyle(ADefault: Boolean); override;
    public
      class constructor Create;
      constructor Create(AOwner: TComponent); override;
      function StepHoverAnim: Boolean;
      property Active: Boolean read FActive write SetActive;
      property OnRequestAnim: TNotifyEvent read FOnRequestAnim write FOnRequestAnim;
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
    chkTopBarTransparent: TCheckBox;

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
      lblTopBarOpacity: TLabel;
      tbTopBarOpacity: TTrackBar;
      lblFloatInfo: TLabel;

      // Extra Important Typing & Layout Viewer Controls
      chkFollowCaret: TCheckBox;
      chkAddToPhoneticDict: TCheckBox;
      cardLayoutViewerPrefs: TPanel;
      chkLayoutViewerTop: TCheckBox;
      chkLayoutViewerSavePos: TCheckBox;
      cmbLayoutViewerSize: TComboBox;

      // About Page (Hero Badges, Developer & Credits Cards)
      pbAboutHeroBadges: TPaintBox;
      pnlAboutHeroRule: TPanel;
      btnAboutCopyInfo: TButton;
      cardAboutDeveloper: TPanel;
      lblAboutDevKey1, lblAboutDevVal1, lblAboutDevKey2, lblAboutDevVal2, lblAboutDevKey3, lblAboutDevVal3: TLabel;
      cardAboutCredits: TPanel;
      lblAboutCredKey1, lblAboutCredVal1, lblAboutCredKey2, lblAboutCredVal2, lblAboutCredKey3, lblAboutCredVal3,
      lblAboutCredKey4, lblAboutCredVal4: TLabel;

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
      FAnimTimer: TTimer;
      FPageSweep: Single;
      FBtnWinMin: TButton;
      FBtnWinClose: TButton;

      procedure HeaderDragMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
      procedure FormMouseWheelHandler(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
      procedure FormResizeHandler(Sender: TObject);
      procedure LayoutHeaderButtons;
      function CalcPageHeight(const APage: TPanel): Integer;
      procedure WinMinClick(Sender: TObject);
      procedure WinCloseClick(Sender: TObject);
      procedure NavRequestAnim(Sender: TObject);
      procedure AnimTimerTick(Sender: TObject);
      procedure StartUiAnim;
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
      procedure LayoutViewerPrefChange(Sender: TObject);
      procedure AboutBadgesPaint(Sender: TObject);
      procedure AboutCopyInfoClick(Sender: TObject);
      procedure AboutOmicronLabClick(Sender: TObject);
      procedure AboutUpstreamClick(Sender: TObject);
      procedure AboutLicenseClick(Sender: TObject);
      procedure SpellControlChange(Sender: TObject);
      procedure LoadSpellCheckerSettings;
      procedure SaveSpellCheckerSettings;
      procedure HandleUpdateStatus(const StatusText: string; const UpdateAvailable: Boolean; const ReleaseUrl: string);

      procedure ThemeChangedHandler;
      procedure ApplyTheme;
      procedure SelectPage(const PageIndex: Integer);
      procedure PopulateStaticCombos;
      procedure RefreshLayoutList;
      procedure RefreshMicrophoneList;
      procedure RefreshVoiceDiagnostic;
      procedure RefreshLogoAssets;
    protected
      procedure CreateParams(var Params: TCreateParams); override;
    public
      procedure RefreshFromAppState;
      procedure OpenPage(const PageIndex: Integer);
  end;

var
  frmAvroXMain: TfrmAvroXMain;

implementation

uses
  Vcl.Clipbrd,
  uForm1,
  Vcl.Themes,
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

class constructor TAvroNavButton.Create;
begin
  // Bypass VCL TButtonStyleHook so custom theme-aware left-aligned painting always runs
  TCustomStyleEngine.RegisterStyleHook(TAvroNavButton, TStyleHook);
end;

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
  Params.Style := (Params.Style and not $0F) or BS_OWNERDRAW;
end;

procedure TAvroNavButton.CreateWnd;
begin
  inherited CreateWnd;
  SetWindowLongPtr(Handle, GWL_STYLE,
    (GetWindowLongPtr(Handle, GWL_STYLE) and not $0F) or BS_OWNERDRAW);
end;

procedure TAvroNavButton.SetButtonStyle(ADefault: Boolean);
begin
  if HandleAllocated then
    SetWindowLongPtr(Handle, GWL_STYLE,
      (GetWindowLongPtr(Handle, GWL_STYLE) and not $0F) or BS_OWNERDRAW);
end;

procedure TAvroNavButton.BMSetStyle(var Msg: TMessage);
begin
  Msg.WParam := BS_OWNERDRAW;
  inherited;
end;

procedure TAvroNavButton.WMEraseBkgnd(var Msg: TWMEraseBkgnd);
begin
  Msg.Result := 1;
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
  if AvroTheme.EffectiveReducedMotion then
  begin
    FHoverAlpha := 1.0;
    FHoverTarget := 1.0;
    Invalidate;
  end
  else
  begin
    FHoverTarget := 1.0;
    if Assigned(FOnRequestAnim) then
      FOnRequestAnim(Self);
  end;
end;

procedure TAvroNavButton.CMMouseLeave(var Msg: TMessage);
begin
  inherited;
  FHover := False;
  if AvroTheme.EffectiveReducedMotion then
  begin
    FHoverAlpha := 0.0;
    FHoverTarget := 0.0;
    Invalidate;
  end
  else
  begin
    FHoverTarget := 0.0;
    if Assigned(FOnRequestAnim) then
      FOnRequestAnim(Self);
  end;
end;

function TAvroNavButton.StepHoverAnim: Boolean;
const
  STEP = 0.18;
begin
  if Abs(FHoverTarget - FHoverAlpha) <= 0.02 then
  begin
    if FHoverAlpha <> FHoverTarget then
    begin
      FHoverAlpha := FHoverTarget;
      Invalidate;
    end;
    Exit(False);
  end;
  if FHoverAlpha < FHoverTarget then
    FHoverAlpha := FHoverAlpha + STEP
  else
    FHoverAlpha := FHoverAlpha - STEP;
  if FHoverAlpha < 0.0 then FHoverAlpha := 0.0
  else if FHoverAlpha > 1.0 then FHoverAlpha := 1.0;
  Invalidate;
  Result := True;
end;

procedure TAvroNavButton.PaintNavToCanvas(const C: TCanvas; const R: TRect; const HasFocus: Boolean);
var
  BarR, IconR, TxtR, PillR: TRect;
  P: TAvroThemePalette;
  FillCol, TextCol: TColor;
  CleanCaption: string;
  T: Single;
begin
  P := AvroTheme.Palette;
  C.Brush.Style := bsSolid;
  C.Brush.Color := P.SidebarBg;
  C.FillRect(R);

  PillR := Rect(R.Left + 2, R.Top + 1, R.Right - 2, R.Bottom - 1);
  if FActive then
  begin
    if P.UseGradient then
    begin
      FillCol := BlendColors(P.SidebarBg, P.GradientStart, 0.45);
      DrawGradientSurface(C, PillR, FillCol, BlendColors(P.SidebarBg, P.GradientEnd, 0.45), 240, 230);
      DrawGradientBorder(C, PillR, P.GradientStart, P.GradientEnd, 6.0);
    end
    else
    begin
      FillCol := P.SidebarActiveBg;
      DrawRoundedPill(C, PillR, FillCol, P.BorderHighlight, 6.0);
    end;
    BarR := Rect(R.Left + 5, R.Top + 5, R.Left + 8, R.Bottom - 5);
    C.Brush.Color := P.Accent;
    C.FillRect(BarR);
    TextCol := ContrastTextColor(FillCol);
    C.Font.Style := [fsBold];
  end
  else if FHoverAlpha > 0.01 then
  begin
    T := EaseOutCubic(FHoverAlpha);
    FillCol := BlendColors(P.SidebarBg, P.CardHoverBg, T);
    DrawRoundedPill(C, PillR, FillCol, BlendColors(P.SidebarBg, P.BorderSubtle, T), 6.0);
    TextCol := ContrastTextColor(FillCol);
    C.Font.Style := [];
  end
  else
  begin
    TextCol := ContrastTextColor(P.SidebarBg);
    C.Font.Style := [];
  end;

  CleanCaption := StringReplace(Caption, '&&', '&', [rfReplaceAll]);
  IconR := Rect(R.Left + MulDiv(10, CurrentPPI, 96), R.Top + MulDiv(5, CurrentPPI, 96),
    R.Left + MulDiv(26, CurrentPPI, 96), R.Bottom - MulDiv(5, CurrentPPI, 96));
  DrawSidebarNavIcon(C, IconR, Tag, TextCol);

  C.Brush.Style := bsClear;
  C.Font.Name := ResolveFontFamily;
  C.Font.Height := -MulDiv(12, CurrentPPI, 96);
  C.Font.Color := TextCol;
  TxtR := Rect(R.Left + MulDiv(31, CurrentPPI, 96), R.Top, R.Right - MulDiv(6, CurrentPPI, 96), R.Bottom);
  DrawText(C.Handle, PChar(CleanCaption), Length(CleanCaption), TxtR,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);

  if HasFocus then
    C.DrawFocusRect(Rect(R.Left + 3, R.Top + 2, R.Right - 3, R.Bottom - 2));
end;

procedure TAvroNavButton.WMPaint(var Msg: TWMPaint);
var
  PS: TPaintStruct;
  DC: HDC;
  Buf: TBitmap;
begin
  DC := BeginPaint(Handle, PS);
  try
    Buf := TBitmap.Create;
    try
      Buf.SetSize(Width, Height);
      PaintNavToCanvas(Buf.Canvas, Rect(0, 0, Width, Height), Focused);
      BitBlt(DC, 0, 0, Width, Height, Buf.Canvas.Handle, 0, 0, SRCCOPY);
    finally
      Buf.Free;
    end;
  finally
    EndPaint(Handle, PS);
  end;
  Msg.Result := 0;
end;

procedure TAvroNavButton.CNDrawItem(var Msg: TWMDrawItem);
var
  C: TCanvas;
begin
  if Msg.DrawItemStruct = nil then
    Exit;

  C := TCanvas.Create;
  try
    C.Handle := Msg.DrawItemStruct^.hDC;
    PaintNavToCanvas(C, ClientRect, (Msg.DrawItemStruct^.itemState and ODS_FOCUS) <> 0);
  finally
    C.Handle := 0;
    C.Free;
  end;
end;

{ TfrmAvroXMain }

procedure TfrmAvroXMain.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_MINIMIZEBOX or WS_SYSMENU;
end;

procedure TfrmAvroXMain.FormCreate(Sender: TObject);
var
  Ver: TFileVersion;
begin
  FIsSyncing := True;
  FPageSweep := 1.0;
  FAnimTimer := TTimer.Create(Self);
  FAnimTimer.Interval := 16;
  FAnimTimer.OnTimer := AnimTimerTick;
  FAnimTimer.Enabled := False;
  OnResize := FormResizeHandler;
  OnMouseWheel := FormMouseWheelHandler;
  try
    Font.Name := ResolveFontFamily;
    BuildExtendedPages;
    PopulateStaticCombos;
    RefreshLogoAssets;

    Ver := TFileVersion.Create;
    try
      lblAboutVersion.Caption := Format('Version %d.%d.%d.%d  |  Bangla Typing, Reimagined.',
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
  if Assigned(FAnimTimer) then
    FAnimTimer.Enabled := False;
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
  LayoutHeaderButtons;
  RefreshFromAppState;
  AnimateWindowReveal(Self, 160);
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
  Cards: array[0..23] of TPanel;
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
  Cards[11] := nil;
  Cards[12] := cardSetGeneral;
  Cards[13] := cardSetTools;
  Cards[14] := cardSetBackup;
  Cards[15] := cardAboutHero;
  Cards[16] := cardAppBackdrop;
  Cards[17] := cardThemeEngine;
  Cards[18] := cardFloatControls;
  Cards[19] := cardSpellOptions;
  Cards[20] := cardShortcuts;
  Cards[21] := cardLayoutViewerPrefs;
  Cards[22] := cardAboutDeveloper;
  Cards[23] := cardAboutCredits;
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
  AvroTheme.StyleLabel(lblAboutTitle, 0);
  AvroTheme.StyleLabel(lblAboutVersion, 1);
  AvroTheme.StyleLabel(lblAboutDev, 1);
  AvroTheme.StyleLabel(lblAboutUpdateStatus, 1);
  AvroTheme.StyleLabel(lblFloatInfo, 1);
  AvroTheme.StyleLabel(lblSpellNote, 1);
  AvroTheme.StyleLabel(lblShortcutRef, 1);
  AvroTheme.StyleLabel(lblTopBarOpacity, 1);
  AvroTheme.StyleLabel(lblAboutDevKey1, 2);
  AvroTheme.StyleLabel(lblAboutDevVal1, 0);
  AvroTheme.StyleLabel(lblAboutDevKey2, 2);
  AvroTheme.StyleLabel(lblAboutDevVal2, 1);
  AvroTheme.StyleLabel(lblAboutDevKey3, 2);
  AvroTheme.StyleLabel(lblAboutDevVal3, 1);
  if Assigned(lblAboutDevVal3) then
    lblAboutDevVal3.Caption := GetGlassCapabilitySummary + '  |  Theme: ' + AvroTheme.ModeToSettingString(AvroTheme.Mode);
  AvroTheme.StyleLabel(lblAboutCredKey1, 2);
  AvroTheme.StyleLabel(lblAboutCredVal1, 0);
  AvroTheme.StyleLabel(lblAboutCredKey2, 2);
  AvroTheme.StyleLabel(lblAboutCredVal2, 1);
  AvroTheme.StyleLabel(lblAboutCredKey3, 2);
  AvroTheme.StyleLabel(lblAboutCredVal3, 1);
  AvroTheme.StyleLabel(lblAboutCredKey4, 2);
  AvroTheme.StyleLabel(lblAboutCredVal4, 1);
  if Assigned(pnlAboutHeroRule) then
  begin
    pnlAboutHeroRule.StyleElements := [];
    pnlAboutHeroRule.ParentBackground := False;
    pnlAboutHeroRule.Color := P.BorderSubtle;
  end;
  if Assigned(pbAboutHeroBadges) then
    pbAboutHeroBadges.Invalidate;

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

procedure TfrmAvroXMain.HeaderDragMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    ReleaseCapture;
    Perform(WM_SYSCOMMAND, $F012, 0);
  end;
end;

procedure TfrmAvroXMain.FormResizeHandler(Sender: TObject);
begin
  LayoutHeaderButtons;
end;

procedure TfrmAvroXMain.FormMouseWheelHandler(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(sbContent) and sbContent.VertScrollBar.IsScrollBarVisible then
  begin
    sbContent.VertScrollBar.Position := sbContent.VertScrollBar.Position - (WheelDelta div 2);
    Handled := True;
  end;
end;

function TfrmAvroXMain.CalcPageHeight(const APage: TPanel): Integer;
var
  I, SumH: Integer;
  Ctrl: TControl;
begin
  Result := 0;
  if APage = nil then
    Exit;
  SumH := 0;
  for I := 0 to APage.ControlCount - 1 do
  begin
    Ctrl := APage.Controls[I];
    if Ctrl.Visible then
    begin
      Inc(SumH, Ctrl.Height);
      if Ctrl.AlignWithMargins then
        Inc(SumH, Ctrl.Margins.Top + Ctrl.Margins.Bottom)
      else
        Inc(SumH, MulDiv(12, CurrentPPI, 96));
    end;
  end;
  Result := SumH + MulDiv(12, CurrentPPI, 96);
end;

procedure TfrmAvroXMain.LayoutHeaderButtons;
var
  W, Pad, Gap, BtnY, BtnH: Integer;
  X: Integer;
  function S(const V: Integer): Integer;
  begin
    Result := MulDiv(V, CurrentPPI, 96);
  end;
begin
  if not Assigned(pnlTopBar) then
    Exit;
  W := pnlTopBar.ClientWidth;
  if W <= S(320) then
    Exit;

  Pad := S(10);
  Gap := S(4);
  BtnY := S(12);
  BtnH := S(28);
  X := W - Pad;

  if Assigned(FBtnWinClose) then
  begin
    Dec(X, S(28));
    FBtnWinClose.SetBounds(X, BtnY, S(28), BtnH);
    Dec(X, Gap);
  end;
  if Assigned(FBtnWinMin) then
  begin
    Dec(X, S(28));
    FBtnWinMin.SetBounds(X, BtnY, S(28), BtnH);
    Dec(X, S(8));
  end;

  Dec(X, S(64));
  btnTopMinimizeTray.SetBounds(X, BtnY, S(64), BtnH);
  Dec(X, Gap);

  Dec(X, S(84));
  btnTopTheme.SetBounds(X, BtnY, S(84), BtnH);
  Dec(X, Gap);

  Dec(X, S(84));
  btnTopVoice.SetBounds(X, BtnY, S(84), BtnH);
  Dec(X, Gap);

  Dec(X, S(94));
  btnTopModeToggle.SetBounds(X, BtnY, S(94), BtnH);

  lblPageDesc.Left := S(16);
  lblPageDesc.Width := X - S(24);
end;

procedure TfrmAvroXMain.WinMinClick(Sender: TObject);
begin
  WindowState := wsMinimized;
end;

procedure TfrmAvroXMain.WinCloseClick(Sender: TObject);
begin
  Hide;
end;

procedure TfrmAvroXMain.NavRequestAnim(Sender: TObject);
begin
  StartUiAnim;
end;

procedure TfrmAvroXMain.StartUiAnim;
begin
  if Assigned(FAnimTimer) and (not AvroTheme.EffectiveReducedMotion) then
    FAnimTimer.Enabled := True;
end;

procedure TfrmAvroXMain.AnimTimerTick(Sender: TObject);
var
  I: Integer;
  NeedMore: Boolean;
begin
  NeedMore := False;
  if FPageSweep < 1.0 then
  begin
    FPageSweep := FPageSweep + 0.12;
    if FPageSweep >= 1.0 then
      FPageSweep := 1.0
    else
      NeedMore := True;
    if Assigned(pbTopBarBg) then
      pbTopBarBg.Invalidate;
  end;

  for I := Low(FNavBtns) to High(FNavBtns) do
  begin
    if Assigned(FNavBtns[I]) and FNavBtns[I].StepHoverAnim then
      NeedMore := True;
  end;

  if (not NeedMore) and Assigned(FAnimTimer) then
    FAnimTimer.Enabled := False;
end;

procedure TfrmAvroXMain.TopBarBgPaint(Sender: TObject);
var
  P: TAvroThemePalette;
  R, LineR, SweepR: TRect;
  C: TCanvas;
  SweepW: Integer;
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
  C.Brush.Color := P.BorderSubtle;
  C.FillRect(LineR);

  SweepW := Round(R.Width * EaseOutCubic(FPageSweep));
  if SweepW > 0 then
  begin
    SweepR := Rect(R.Left, R.Bottom - 3, R.Left + SweepW, R.Bottom);
    if P.UseGradient then
      DrawGradientSurface(C, SweepR, P.GradientStart, P.GradientEnd)
    else
    begin
      C.Brush.Color := P.Accent;
      C.FillRect(SweepR);
    end;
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
    0: pageDashboard.Height := CalcPageHeight(pageDashboard);
    1: pageTyping.Height := CalcPageHeight(pageTyping);
    2: pageVoice.Height := CalcPageHeight(pageVoice);
    3: pageLayouts.Height := CalcPageHeight(pageLayouts);
    4: pageAppearance.Height := CalcPageHeight(pageAppearance);
    5: pageSettings.Height := CalcPageHeight(pageSettings);
    6: pageAbout.Height := CalcPageHeight(pageAbout);
    7: pageThemes.Height := CalcPageHeight(pageThemes);
    8: pageFloatingBar.Height := CalcPageHeight(pageFloatingBar);
    9: pageSpellChecker.Height := CalcPageHeight(pageSpellChecker);
    10: pageShortcuts.Height := CalcPageHeight(pageShortcuts);
  end;
  sbContent.Realign;

  case PageIndex of
    0:
      begin
        lblPageTitle.Caption := 'Dashboard';
        lblPageDesc.Caption := 'Status, voice, and quick controls.';
      end;
    1:
      begin
        lblPageTitle.Caption := 'Typing Preferences';
        lblPageDesc.Caption := 'Phonetic, fixed layouts, and output.';
      end;
    2:
      begin
        lblPageTitle.Caption := 'Voice Typing';
        lblPageDesc.Caption := 'Bangla, English speech and mics.';
        RefreshMicrophoneList;
        RefreshVoiceDiagnostic;
      end;
    3:
      begin
        lblPageTitle.Caption := 'Keyboard Layout';
        lblPageDesc.Caption := 'Switch or edit keyboard layouts.';
        RefreshLayoutList;
      end;
    4:
      begin
        lblPageTitle.Caption := 'Appearance';
        lblPageDesc.Caption := 'Mica, Acrylic, corners, and scale.';
      end;
    5:
      begin
        lblPageTitle.Caption := 'Startup & Behavior';
        lblPageDesc.Caption := 'Launch options, tools, and backup.';
      end;
    6:
      begin
        lblPageTitle.Caption := 'About Avro X';
        lblPageDesc.Caption := 'Credits, license, and updates.';
      end;
    7:
      begin
        lblPageTitle.Caption := 'Themes & Gradient Studio';
        lblPageDesc.Caption := 'Switch themes and 2050 palettes.';
      end;
    8:
      begin
        lblPageTitle.Caption := 'Floating Toolbar';
        lblPageDesc.Caption := 'Capsule controls and transparency.';
      end;
    9:
      begin
        lblPageTitle.Caption := 'Spell Checker';
        lblPageDesc.Caption := 'Bangla dictionary and checker options.';
        LoadSpellCheckerSettings;
      end;
    10:
      begin
        lblPageTitle.Caption := 'Shortcuts';
        lblPageDesc.Caption := 'Global keyboard and voice hotkeys.';
      end;
  end;
  UpdateNavVisuals;
  if AvroTheme.EffectiveReducedMotion then
    FPageSweep := 1.0
  else
  begin
    FPageSweep := 0.12;
    StartUiAnim;
  end;
  if Assigned(pbTopBarBg) then
    pbTopBarBg.Invalidate;
end;

procedure TfrmAvroXMain.OpenPage(const PageIndex: Integer);
begin
  SelectPage(PageIndex);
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
    if Assigned(chkFollowCaret) then
      chkFollowCaret.Checked := FollowCaretByDefault = 'YES';
    if Assigned(chkAddToPhoneticDict) then
      chkAddToPhoneticDict.Checked := AddToPhoneticDict = 'YES';

    if Assigned(chkLayoutViewerTop) then
      chkLayoutViewerTop.Checked := ShowLayoutOnTop = 'YES';
    if Assigned(chkLayoutViewerSavePos) then
      chkLayoutViewerSavePos.Checked := SavePosLayoutViewer = 'YES';
    if Assigned(cmbLayoutViewerSize) then
    begin
      if SameText(LayoutViewerSize, '120%') then
        cmbLayoutViewerSize.ItemIndex := 3
      else if SameText(LayoutViewerSize, '100%') then
        cmbLayoutViewerSize.ItemIndex := 2
      else if SameText(LayoutViewerSize, '80%') then
        cmbLayoutViewerSize.ItemIndex := 1
      else
        cmbLayoutViewerSize.ItemIndex := 0;
    end;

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

    if Assigned(chkTopBarTransparent) then
      chkTopBarTransparent.Checked := TopBarTransparent = 'YES';
    if Assigned(chkTopBarVoiceIcon) then
      chkTopBarVoiceIcon.Checked := UpperCase(TopBarVoiceIcon) <> 'NO';
    if Assigned(tbTopBarOpacity) then
    begin
      Idx := StrToIntDef(TopBarTransparencyLevel, 80);
      if Idx < 80 then Idx := 80
      else if Idx > 255 then Idx := 255;
      tbTopBarOpacity.Position := Idx;
    end;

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
  if Assigned(chkFollowCaret) then
  begin
    if chkFollowCaret.Checked then FollowCaretByDefault := 'YES' else FollowCaretByDefault := 'NO';
  end;
  if Assigned(chkAddToPhoneticDict) then
  begin
    if chkAddToPhoneticDict.Checked then AddToPhoneticDict := 'YES' else AddToPhoneticDict := 'NO';
  end;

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
  SideBrand := MulDiv(34, CurrentPPI, 96);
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
  function S(const V: Integer): Integer;
  begin
    Result := MulDiv(V, CurrentPPI, 96);
  end;

  function MakeNavBtn(const ATag, ATop: Integer; const ACaption: string): TAvroNavButton;
  begin
    Result := TAvroNavButton.Create(Self);
    Result.Parent := pnlSidebar;
    Result.Align := alTop;
    Result.Top := S(ATop);
    Result.Height := S(27);
    Result.AlignWithMargins := True;
    Result.Margins.SetBounds(S(2), S(1), S(2), S(1));
    Result.Tag := ATag;
    Result.Caption := ACaption;
    Result.OnClick := NavButtonClick;
    Result.OnRequestAnim := NavRequestAnim;
  end;

  function MakePage(const AHeight: Integer): TPanel;
  begin
    Result := TPanel.Create(Self);
    Result.Parent := sbContent;
    Result.Left := S(14);
    Result.Top := S(10);
    Result.Width := S(608);
    Result.Height := S(AHeight);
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
    Result.Top := S(ATop);
    Result.Width := S(608);
    Result.Height := S(AHeight);
    Result.Align := alTop;
    Result.BevelOuter := bvNone;

    Lbl := TLabel.Create(Self);
    Lbl.Parent := Result;
    Lbl.Left := S(18);
    Lbl.Top := S(13);
    Lbl.Caption := ATitle;
    Lbl.Font.Name := ResolveFontFamily;
    Lbl.Font.Height := -S(14);
    Lbl.Font.Style := [fsBold];
  end;

  function MakeLabel(const AParent: TWinControl; const ALeft, ATop: Integer; const ACaption: string): TLabel;
  begin
    Result := TLabel.Create(Self);
    Result.Parent := AParent;
    Result.Left := S(ALeft);
    Result.Top := S(ATop);
    Result.Caption := ACaption;
  end;

  function MakeBtn(const AParent: TWinControl; const ATag, ALeft, ATop, AWidth, AHeight: Integer;
    const ACaption: string; const OnClickProc: TNotifyEvent): TButton;
  begin
    Result := TButton.Create(Self);
    Result.Parent := AParent;
    Result.Tag := ATag;
    Result.Left := S(ALeft);
    Result.Top := S(ATop);
    Result.Width := S(AWidth);
    Result.Height := S(AHeight);
    Result.Caption := ACaption;
    Result.OnClick := OnClickProc;
  end;

const
  PRESET_NAMES: array[0..5] of string = ('Aurora', 'Ocean', 'Sunset', 'Emerald', 'Minimal', 'Defaults');
  QUICK_THEMES: array[0..8] of string = ('Adaptive', 'Light', 'Dark', 'Mica', 'Acrylic', 'Glassmorphism', 'Aurora', 'Ocean', 'Custom');
var
  I: Integer;
begin
  // 0. Modern top header gradient canvas + borderless window drag & controls
  pbTopBarBg := TPaintBox.Create(Self);
  pbTopBarBg.Parent := pnlTopBar;
  pbTopBarBg.Align := alClient;
  pbTopBarBg.OnPaint := TopBarBgPaint;
  pbTopBarBg.OnMouseDown := HeaderDragMouseDown;
  pbTopBarBg.SendToBack;

  pnlTopBar.OnMouseDown := HeaderDragMouseDown;
  lblPageTitle.OnMouseDown := HeaderDragMouseDown;
  lblPageDesc.OnMouseDown := HeaderDragMouseDown;
  pnlBrand.OnMouseDown := HeaderDragMouseDown;
  imgBrandLogo.OnMouseDown := HeaderDragMouseDown;
  lblBrandTitle.OnMouseDown := HeaderDragMouseDown;
  lblBrandTagline.OnMouseDown := HeaderDragMouseDown;

  FBtnWinMin := TButton.Create(Self);
  FBtnWinMin.Parent := pnlTopBar;
  FBtnWinMin.Caption := '-';
  FBtnWinMin.Hint := 'Minimize';
  FBtnWinMin.ShowHint := True;
  FBtnWinMin.OnClick := WinMinClick;

  FBtnWinClose := TButton.Create(Self);
  FBtnWinClose.Parent := pnlTopBar;
  FBtnWinClose.Caption := 'X';
  FBtnWinClose.Hint := 'Hide to Tray';
  FBtnWinClose.ShowHint := True;
  FBtnWinClose.OnClick := WinCloseClick;

  LayoutHeaderButtons;

  // 1. Accessible left-aligned sidebar navigation buttons (in display order)
  FNavBtns[0]  := MakeNavBtn(0,  64,  'Dashboard');
  FNavBtns[1]  := MakeNavBtn(4,  94,  'Appearance');
  FNavBtns[2]  := MakeNavBtn(7,  124, 'Themes');
  FNavBtns[3]  := MakeNavBtn(8,  154, 'Floating Toolbar');
  FNavBtns[4]  := MakeNavBtn(2,  184, 'Voice Typing');
  FNavBtns[5]  := MakeNavBtn(3,  214, 'Keyboard Layout');
  FNavBtns[6]  := MakeNavBtn(1,  244, 'Typing Preferences');
  FNavBtns[7]  := MakeNavBtn(9,  274, 'Spell Checker');
  FNavBtns[8]  := MakeNavBtn(10, 304, 'Shortcuts');
  FNavBtns[9]  := MakeNavBtn(5,  334, 'Startup && Behavior');
  FNavBtns[10] := MakeNavBtn(6,  364, 'About Avro X');

  // 2. Extend pageAppearance with Window Effect / Corner Radius / Font Scale (all fits cleanly!)
  lblGlassStatus.Top := S(254);
  cardAppTheme.Height := S(286);
  cardAppBackdrop := MakeCard(pageAppearance, 298, 124, 'Windows 11 Material, Corners & Scale');
  MakeLabel(cardAppBackdrop, 18, 46, 'Window Effect:');
  cmbWindowEffect := TComboBox.Create(Self);
  cmbWindowEffect.Parent := cardAppBackdrop;
  cmbWindowEffect.SetBounds(S(132), S(43), S(174), S(27));
  cmbWindowEffect.Style := csDropDownList;
  cmbWindowEffect.OnChange := AppearanceControlChange;

  MakeLabel(cardAppBackdrop, 314, 46, 'Corners:');
  cmbCornerRadius := TComboBox.Create(Self);
  cmbCornerRadius.Parent := cardAppBackdrop;
  cmbCornerRadius.SetBounds(S(392), S(43), S(190), S(27));
  cmbCornerRadius.Style := csDropDownList;
  cmbCornerRadius.OnChange := AppearanceControlChange;

  MakeLabel(cardAppBackdrop, 18, 84, 'Interface Scale:');
  cmbFontScale := TComboBox.Create(Self);
  cmbFontScale.Parent := cardAppBackdrop;
  cmbFontScale.SetBounds(S(132), S(81), S(174), S(27));
  cmbFontScale.Style := csDropDownList;
  cmbFontScale.OnChange := AppearanceControlChange;
  pageAppearance.Height := S(438);

  // 3. Page 7: Themes & Gradient Studio
  pageThemes := MakePage(480);
  cardThemeEngine := MakeCard(pageThemes, 0, 456, 'Theme Modes, Gradients & Accent Studio');

  MakeLabel(cardThemeEngine, 18, 48, 'Active Theme:');
  cmbThemeModeMirror := TComboBox.Create(Self);
  cmbThemeModeMirror.Parent := cardThemeEngine;
  cmbThemeModeMirror.SetBounds(S(118), S(45), S(206), S(27));
  cmbThemeModeMirror.Style := csDropDownList;
  cmbThemeModeMirror.OnChange := AppearanceControlChange;

  MakeBtn(cardThemeEngine, 0, 334, 44, 118, 28, 'Accent Color...', btnPickAccentClick);
  MakeBtn(cardThemeEngine, 0, 460, 44, 122, 28, 'System Accent', btnSystemAccentClick);

  MakeLabel(cardThemeEngine, 18, 86, 'Quick Switch:');
  for I := 0 to 8 do
  begin
    if I < 5 then
      MakeBtn(cardThemeEngine, I, 18 + I * 114, 108, 108, 27, QUICK_THEMES[I], QuickThemeButtonClick)
    else if I = 5 then
      MakeBtn(cardThemeEngine, I, 18, 140, 128, 27, QUICK_THEMES[I], QuickThemeButtonClick)
    else
      MakeBtn(cardThemeEngine, I, 154 + (I - 6) * 110, 140, 102, 27, QUICK_THEMES[I], QuickThemeButtonClick);
  end;

  MakeLabel(cardThemeEngine, 18, 180, 'Gradient Presets:');
  for I := 0 to 5 do
    MakeBtn(cardThemeEngine, I, 18 + I * 94, 202, 88, 27, PRESET_NAMES[I], PresetButtonClick);

  MakeLabel(cardThemeEngine, 18, 242, 'Gradient Start:');
  pnlGradStartSwatch := TPanel.Create(Self);
  pnlGradStartSwatch.Parent := cardThemeEngine;
  pnlGradStartSwatch.SetBounds(S(118), S(238), S(32), S(26));
  pnlGradStartSwatch.BevelOuter := bvNone;
  MakeBtn(cardThemeEngine, 0, 158, 238, 112, 26, 'Pick Start...', PickGradStartClick);

  MakeLabel(cardThemeEngine, 304, 242, 'Gradient End:');
  pnlGradEndSwatch := TPanel.Create(Self);
  pnlGradEndSwatch.Parent := cardThemeEngine;
  pnlGradEndSwatch.SetBounds(S(398), S(238), S(32), S(26));
  pnlGradEndSwatch.BevelOuter := bvNone;
  MakeBtn(cardThemeEngine, 0, 438, 238, 112, 26, 'Pick End...', PickGradEndClick);

  MakeLabel(cardThemeEngine, 18, 278, 'Live Surface Preview:');
  pbThemePreview := TPaintBox.Create(Self);
  pbThemePreview.Parent := cardThemeEngine;
  pbThemePreview.SetBounds(S(18), S(302), S(564), S(136));
  pbThemePreview.OnPaint := ThemePreviewPaint;

  // 4. Page 8: Floating Toolbar (4-button capsule configuration)
  pageFloatingBar := MakePage(266);
  cardFloatControls := MakeCard(pageFloatingBar, 0, 248, 'Floating Language & Voice Capsule');
  chkTopBarVoiceIcon := TCheckBox.Create(Self);
  chkTopBarVoiceIcon.Parent := cardFloatControls;
  chkTopBarVoiceIcon.SetBounds(S(18), S(44), S(460), S(22));
  chkTopBarVoiceIcon.Caption := 'Show Microphone / Voice Typing button on Floating TopBar';
  chkTopBarVoiceIcon.OnClick := FloatingBarControlChange;

  chkTopBarTransparent := TCheckBox.Create(Self);
  chkTopBarTransparent.Parent := cardFloatControls;
  chkTopBarTransparent.SetBounds(S(18), S(72), S(460), S(22));
  chkTopBarTransparent.Caption := 'Auto-transparent Floating Capsule when idle';
  chkTopBarTransparent.OnClick := FloatingBarControlChange;

  lblTopBarOpacity := MakeLabel(cardFloatControls, 18, 102, 'Idle Capsule Opacity:');
  tbTopBarOpacity := TTrackBar.Create(Self);
  tbTopBarOpacity.Parent := cardFloatControls;
  tbTopBarOpacity.SetBounds(S(168), S(98), S(228), S(26));
  tbTopBarOpacity.Min := 80;
  tbTopBarOpacity.Max := 255;
  tbTopBarOpacity.Frequency := 25;
  tbTopBarOpacity.TickMarks := tmBottomRight;
  tbTopBarOpacity.OnChange := FloatingBarControlChange;

  MakeBtn(cardFloatControls, 0, 18, 134, 176, 30, 'Show / Hide TopBar', btnDashTopBarClick);
  MakeBtn(cardFloatControls, 0, 204, 134, 192, 30, 'Dock TopBar to Top Edge', FloatingDockTopClick);

  lblFloatInfo := MakeLabel(cardFloatControls, 18, 176,
    'Floating capsule displays Logo, Language, Voice, and Settings with edge clamping and DPI scaling.');
  lblFloatInfo.AutoSize := False;
  lblFloatInfo.Width := S(560);
  lblFloatInfo.Height := S(48);
  lblFloatInfo.WordWrap := True;

  // 5. Page 9: Spell Checker
  pageSpellChecker := MakePage(342);
  cardSpellOptions := MakeCard(pageSpellChecker, 0, 322, 'Bangla Spell Checker Preferences');

  chkSpellIgnoreNumber := TCheckBox.Create(Self);
  chkSpellIgnoreNumber.Parent := cardSpellOptions;
  chkSpellIgnoreNumber.SetBounds(S(18), S(46), S(420), S(22));
  chkSpellIgnoreNumber.Caption := 'Ignore words containing numbers';
  chkSpellIgnoreNumber.OnClick := SpellControlChange;

  chkSpellIgnoreSingle := TCheckBox.Create(Self);
  chkSpellIgnoreSingle.Parent := cardSpellOptions;
  chkSpellIgnoreSingle.SetBounds(S(18), S(76), S(420), S(22));
  chkSpellIgnoreSingle.Caption := 'Ignore single-character words';
  chkSpellIgnoreSingle.OnClick := SpellControlChange;

  chkSpellIgnoreAncient := TCheckBox.Create(Self);
  chkSpellIgnoreAncient.Parent := cardSpellOptions;
  chkSpellIgnoreAncient.SetBounds(S(18), S(106), S(420), S(22));
  chkSpellIgnoreAncient.Caption := 'Ignore archaic / ancient Bangla spellings';
  chkSpellIgnoreAncient.OnClick := SpellControlChange;

  chkSpellIgnoreAssamese := TCheckBox.Create(Self);
  chkSpellIgnoreAssamese.Parent := cardSpellOptions;
  chkSpellIgnoreAssamese.SetBounds(S(18), S(136), S(420), S(22));
  chkSpellIgnoreAssamese.Caption := 'Ignore Assamese characters';
  chkSpellIgnoreAssamese.OnClick := SpellControlChange;

  chkSpellFullSuggestion := TCheckBox.Create(Self);
  chkSpellFullSuggestion.Parent := cardSpellOptions;
  chkSpellFullSuggestion.SetBounds(S(18), S(166), S(460), S(22));
  chkSpellFullSuggestion.Caption := 'Generate full dictionary suggestion list (more thorough)';
  chkSpellFullSuggestion.OnClick := SpellControlChange;

  MakeBtn(cardSpellOptions, 0, 18, 206, 210, 32, 'Open Avro Spell Checker', btnDashSpellCheckerClick);
  lblSpellNote := MakeLabel(cardSpellOptions, 18, 250,
    'Changes sync directly with HKCU\Software\OmicronLab\Avro Spell Checker used by AvroSpell.dll.');
  lblSpellNote.AutoSize := False;
  lblSpellNote.Width := S(560);
  lblSpellNote.Height := S(48);
  lblSpellNote.WordWrap := True;

  // 6. Page 10: Shortcuts (reparents hotkey controls cleanly from cardTypOutput)
  pageShortcuts := MakePage(320);
  cardShortcuts := MakeCard(pageShortcuts, 0, 290, 'Global Hotkeys & Shortcuts');
  lblHotkeysTitle.Parent := cardShortcuts;
  lblHotkeysTitle.Caption := 'Customize global shortcuts (changes apply immediately):';
  lblHotkeysTitle.Top := S(44);

  lblModeKey.Parent := cardShortcuts;
  lblModeKey.Top := S(76);
  cmbModeSwitchKey.Parent := cardShortcuts;
  cmbModeSwitchKey.Top := S(100);

  lblOutputKey.Parent := cardShortcuts;
  lblOutputKey.Top := S(76);
  cmbOutputSwitchKey.Parent := cardShortcuts;
  cmbOutputSwitchKey.Top := S(100);

  lblSpellerKey.Parent := cardShortcuts;
  lblSpellerKey.Top := S(76);
  cmbSpellerKey.Parent := cardShortcuts;
  cmbSpellerKey.Top := S(100);

  lblVoiceKey.Parent := cardShortcuts;
  lblVoiceKey.Top := S(76);
  cmbVoiceKey.Parent := cardShortcuts;
  cmbVoiceKey.Top := S(100);

  lblShortcutRef := MakeLabel(cardShortcuts, 18, 148,
    'Built-in Shortcuts:' + #13#10 +
    '  - Mode Switch (Bangla / English): Uses Mode Switch key above (default F12)' + #13#10 +
    '  - Output Encoding Toggle (Unicode / ANSI): Shift + Output key' + #13#10 +
    '  - Launch Spell Checker: Ctrl + Speller key (default Ctrl+F7)' + #13#10 +
    '  - Toggle Voice Typing Panel: Selected Voice Typing hotkey (default Ctrl+Shift+V)');
  lblShortcutRef.AutoSize := False;
  lblShortcutRef.Width := S(560);
  lblShortcutRef.Height := S(116);
  lblShortcutRef.WordWrap := True;

  lblTypOutputTitle.Caption := 'Output Encoding';
  cardTypOutput.Height := S(92);

  // 7. Extend Phonetic card with Follow Caret & Dictionary Learning cleanly below row 3
  cardTypPhonetic.Height := S(260);
  chkFollowCaret := TCheckBox.Create(Self);
  chkFollowCaret.Parent := cardTypPhonetic;
  chkFollowCaret.SetBounds(S(18), S(138), S(274), S(22));
  chkFollowCaret.Caption := 'Candidate window follows caret';
  chkFollowCaret.OnClick := TypingControlChange;

  chkAddToPhoneticDict := TCheckBox.Create(Self);
  chkAddToPhoneticDict.Parent := cardTypPhonetic;
  chkAddToPhoneticDict.SetBounds(S(304), S(138), S(274), S(22));
  chkAddToPhoneticDict.Caption := 'Learn custom words in dictionary';
  chkAddToPhoneticDict.OnClick := TypingControlChange;

  lblPhoneticMode.Top := S(178);
  cmbPhoneticMode.Top := S(174);
  btnManageAutoCorrect.Top := S(214);

  // 8. Compact Keyboard Layouts card + Layout Viewer Preferences card (fits cleanly in 1 view!)
  lstLayouts.Height := S(210);
  cardLayoutsList.Height := S(296);
  cardLayoutViewerPrefs := MakeCard(pageLayouts, 308, 120, 'Layout Viewer Preferences');
  chkLayoutViewerTop := TCheckBox.Create(Self);
  chkLayoutViewerTop.Parent := cardLayoutViewerPrefs;
  chkLayoutViewerTop.SetBounds(S(18), S(44), S(274), S(22));
  chkLayoutViewerTop.Caption := 'Keep Layout Viewer always on top';
  chkLayoutViewerTop.OnClick := LayoutViewerPrefChange;

  chkLayoutViewerSavePos := TCheckBox.Create(Self);
  chkLayoutViewerSavePos.Parent := cardLayoutViewerPrefs;
  chkLayoutViewerSavePos.SetBounds(S(304), S(44), S(274), S(22));
  chkLayoutViewerSavePos.Caption := 'Remember Layout Viewer position';
  chkLayoutViewerSavePos.OnClick := LayoutViewerPrefChange;

  MakeLabel(cardLayoutViewerPrefs, 18, 80, 'Viewer Scale:');
  cmbLayoutViewerSize := TComboBox.Create(Self);
  cmbLayoutViewerSize.Parent := cardLayoutViewerPrefs;
  cmbLayoutViewerSize.SetBounds(S(126), S(76), S(130), S(27));
  cmbLayoutViewerSize.Style := csDropDownList;
  cmbLayoutViewerSize.Items.Add('60%');
  cmbLayoutViewerSize.Items.Add('80%');
  cmbLayoutViewerSize.Items.Add('100%');
  cmbLayoutViewerSize.Items.Add('120%');
  cmbLayoutViewerSize.OnChange := LayoutViewerPrefChange;

  // 9. Modern About Page: Hero + Badges, Developer & Credits Cards
  imgAboutLogo.SetBounds(S(18), S(18), S(64), S(64));
  lblAboutTitle.SetBounds(S(98), S(14), S(470), S(28));
  lblAboutTitle.Font.Height := -S(20);
  lblAboutTitle.Font.Style := [fsBold];
  lblAboutVersion.SetBounds(S(98), S(44), S(470), S(19));
  lblAboutDev.SetBounds(S(98), S(65), S(470), S(19));
  lblAboutDev.Font.Style := [];

  pbAboutHeroBadges := TPaintBox.Create(Self);
  pbAboutHeroBadges.Parent := cardAboutHero;
  pbAboutHeroBadges.SetBounds(S(98), S(90), S(480), S(24));
  pbAboutHeroBadges.OnPaint := AboutBadgesPaint;

  pnlAboutHeroRule := TPanel.Create(Self);
  pnlAboutHeroRule.Parent := cardAboutHero;
  pnlAboutHeroRule.BevelOuter := bvNone;
  pnlAboutHeroRule.SetBounds(S(18), S(124), S(564), 1);

  lblAboutUpdateStatus.SetBounds(S(18), S(133), S(564), S(20));
  btnAboutCheckUpdate.SetBounds(S(18), S(160), S(142), S(30));
  btnAboutReleases.SetBounds(S(168), S(160), S(116), S(30));
  btnAboutGitHub.SetBounds(S(292), S(160), S(124), S(30));
  btnAboutGitHub.Caption := 'Avro X Repo';
  btnAboutGitHub.OnClick := btnAboutGitHubClick;
  btnAboutCopyInfo := MakeBtn(cardAboutHero, 0, 424, 160, 136, 30, 'Copy Build Info', AboutCopyInfoClick);
  cardAboutHero.Height := S(204);

  cardAboutDeveloper := MakeCard(pageAbout, 216, 158, 'Lead Developer & Avro X Modernization');
  lblAboutDevKey1 := MakeLabel(cardAboutDeveloper, 18, 44, 'Developer:');
  lblAboutDevVal1 := MakeLabel(cardAboutDeveloper, 142, 44, 'Mahatab Hossen Sudip');
  lblAboutDevVal1.Font.Style := [fsBold];
  lblAboutDevKey2 := MakeLabel(cardAboutDeveloper, 18, 66, 'Architecture:');
  lblAboutDevVal2 := MakeLabel(cardAboutDeveloper, 142, 66, 'Fluent & Glass UI, Theme Studio, Native Voice Typing');
  lblAboutDevKey3 := MakeLabel(cardAboutDeveloper, 18, 88, 'Active Surface:');
  lblAboutDevVal3 := MakeLabel(cardAboutDeveloper, 142, 88, GetGlassCapabilitySummary);
  MakeBtn(cardAboutDeveloper, 0, 18, 116, 160, 30, 'GitHub (@SudipMHX)', btnAboutDevGitHubClick);
  btnAboutPortfolio.Parent := cardAboutDeveloper;
  btnAboutPortfolio.SetBounds(S(186), S(116), S(156), S(30));
  btnAboutPortfolio.Caption := 'Portfolio Website';

  cardAboutCredits := MakeCard(pageAbout, 386, 246, 'Original Avro Keyboard Heritage & Credits');
  lblAboutCredKey1 := MakeLabel(cardAboutCredits, 18, 44, 'Original Creator:');
  lblAboutCredVal1 := MakeLabel(cardAboutCredits, 142, 44, 'Mehdi Hasan Khan (OmicronLab)');
  lblAboutCredVal1.Font.Style := [fsBold];
  lblAboutCredKey2 := MakeLabel(cardAboutCredits, 18, 66, 'Core Team:');
  lblAboutCredVal2 := MakeLabel(cardAboutCredits, 142, 66,
    'M.M. Rifat-Un-Nabi (Keyboard Hook, Font Fixer, IComplex), Md. Tanbin Islam Siyam (Fonts & Art), ' +
    'Jayed Ahsan Saad (Delphi), Raiyan Kamal, Sumaiya Nazmun, Nipon Haque & Shabab Mustafa');
  lblAboutCredVal2.AutoSize := False;
  lblAboutCredVal2.Width := S(440);
  lblAboutCredVal2.Height := S(56);
  lblAboutCredVal2.WordWrap := True;
  lblAboutCredKey3 := MakeLabel(cardAboutCredits, 18, 128, 'Upstream Base:');
  lblAboutCredVal3 := MakeLabel(cardAboutCredits, 142, 128, 'github.com/mugli/Avro-Keyboard (Phonetic & Fixed IME)');
  lblAboutCredKey4 := MakeLabel(cardAboutCredits, 18, 150, 'License:');
  lblAboutCredVal4 := MakeLabel(cardAboutCredits, 142, 150, 'Mozilla Public License 2.0 (MPL-2.0) - Original engine preserved');
  MakeBtn(cardAboutCredits, 0, 18, 196, 162, 30, 'Visit OmicronLab', AboutOmicronLabClick);
  MakeBtn(cardAboutCredits, 0, 188, 196, 152, 30, 'Upstream GitHub', AboutUpstreamClick);
  MakeBtn(cardAboutCredits, 0, 348, 196, 142, 30, 'MPL-2.0 License', AboutLicenseClick);
end;

procedure TfrmAvroXMain.ThemePreviewPaint(Sender: TObject);
var
  C: TCanvas;
  R, InnerR, LogoR, PillR: TRect;
  P: TAvroThemePalette;
  ModeName, EffName: string;
begin
  if not Assigned(pbThemePreview) then
    Exit;
  C := pbThemePreview.Canvas;
  R := pbThemePreview.ClientRect;
  P := AvroTheme.Palette;

  C.Brush.Color := P.CardBg;
  C.FillRect(R);
  DrawGradientSurface(C, R, P.GradientStart, P.GradientEnd, 235, 215);

  InnerR := Rect(R.Left + 10, R.Top + 10, R.Right - 10, R.Bottom - 10);
  Draw2050GlassCapsule(C, InnerR, P.CardBg, P.GradientStart, P.GradientEnd,
    P.BorderHighlight, P.UseGradient, P.IsDark, 10.0);

  LogoR := Rect(InnerR.Left + 16, InnerR.Top + 20, InnerR.Left + 74, InnerR.Top + 78);
  DrawAvroXLogo(C, LogoR);

  ModeName := AvroTheme.ModeToSettingString(AvroTheme.Mode);
  EffName := AvroXWindowEffect;
  C.Brush.Style := bsClear;
  C.Font.Name := Font.Name;
  C.Font.Height := -15;
  C.Font.Style := [fsBold];
  C.Font.Color := P.TextPrimary;
  C.TextOut(InnerR.Left + 90, InnerR.Top + 18, 'Avro X 2050 Surface - ' + ModeName);

  C.Font.Height := -12;
  C.Font.Style := [];
  C.Font.Color := P.TextSecondary;
  C.TextOut(InnerR.Left + 90, InnerR.Top + 44,
    Format('Effect: %s | Accent: %s | Grad: %s -> %s',
    [EffName, AvroXAccentColor, AvroXGradientStart, AvroXGradientEnd]));

  PillR := Rect(InnerR.Left + 90, InnerR.Top + 70, InnerR.Left + 216, InnerR.Top + 96);
  DrawRoundedPill(C, PillR, P.Accent, P.BorderHighlight, 8.0);
  C.Brush.Style := bsClear;
  C.Font.Color := P.AccentText;
  C.Font.Height := -12;
  C.Font.Style := [fsBold];
  DrawText(C.Handle, 'Accent Action', 13, PillR, DT_CENTER or DT_VCENTER or DT_SINGLELINE);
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

  if Assigned(chkTopBarTransparent) and chkTopBarTransparent.Checked then
    TopBarTransparent := 'YES'
  else
    TopBarTransparent := 'NO';

  if Assigned(tbTopBarOpacity) then
    TopBarTransparencyLevel := IntToStr(tbTopBarOpacity.Position);

  if Assigned(AvroMainForm1) then
    AvroMainForm1.RefreshSettings
  else
    SaveSettings;
end;

procedure TfrmAvroXMain.LayoutViewerPrefChange(Sender: TObject);
begin
  if FIsSyncing then
    Exit;

  if Assigned(chkLayoutViewerTop) and chkLayoutViewerTop.Checked then
    ShowLayoutOnTop := 'YES'
  else
    ShowLayoutOnTop := 'NO';

  if Assigned(chkLayoutViewerSavePos) and chkLayoutViewerSavePos.Checked then
    SavePosLayoutViewer := 'YES'
  else
    SavePosLayoutViewer := 'NO';

  if Assigned(cmbLayoutViewerSize) and (cmbLayoutViewerSize.ItemIndex >= 0) then
    LayoutViewerSize := cmbLayoutViewerSize.Items[cmbLayoutViewerSize.ItemIndex];

  SaveSettings;
end;

procedure TfrmAvroXMain.AboutBadgesPaint(Sender: TObject);
var
  C: TCanvas;
  P: TAvroThemePalette;
  X, PillH, Gap, PadX, TextW: Integer;
  Labels: array[0..2] of string;
  Fills: array[0..2] of TColor;
  Borders: array[0..2] of TColor;
  R: TRect;
  I: Integer;
begin
  if not Assigned(pbAboutHeroBadges) then
    Exit;
  P := AvroTheme.Palette;
  C := pbAboutHeroBadges.Canvas;

  {$IFDEF WIN64}
  Labels[0] := 'Win64 Native';
  {$ELSE}
  Labels[0] := 'Win32 Native';
  {$ENDIF}
  {$IFDEF PortableOn}
  Labels[1] := 'Portable Edition';
  {$ELSE}
  Labels[1] := 'Standard Edition';
  {$ENDIF}
  Labels[2] := 'MPL-2.0 Open Source';

  Fills[0] := BlendColors(P.CardBg, P.Accent, 0.24);
  Borders[0] := P.Accent;
  Fills[1] := P.CardAltBg;
  Borders[1] := P.BorderHighlight;
  Fills[2] := P.CardAltBg;
  Borders[2] := P.BorderSubtle;

  C.Font.Name := ResolveFontFamily;
  C.Font.Height := -MulDiv(11, CurrentPPI, 96);
  C.Font.Style := [fsBold];

  X := 0;
  Gap := MulDiv(8, CurrentPPI, 96);
  PadX := MulDiv(10, CurrentPPI, 96);
  PillH := pbAboutHeroBadges.Height - 1;

  for I := 0 to 2 do
  begin
    TextW := C.TextWidth(Labels[I]) + PadX * 2;
    R := Rect(X, 1, X + TextW, PillH);
    DrawRoundedPill(C, R, Fills[I], Borders[I], 6.0);
    C.Brush.Style := bsClear;
    C.Font.Color := ContrastTextColor(Fills[I]);
    DrawText(C.Handle, PChar(Labels[I]), Length(Labels[I]), R,
      DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
    X := R.Right + Gap;
  end;
end;

procedure TfrmAvroXMain.AboutCopyInfoClick(Sender: TObject);
var
  Ver: TFileVersion;
  VerStr, ArchStr, EdStr, Summary: string;
begin
  Ver := TFileVersion.Create;
  try
    VerStr := Format('%d.%d.%d.%d', [Ver.VerMajor, Ver.VerMinor, Ver.VerRelease, Ver.VerBuild]);
  finally
    Ver.Free;
  end;
  {$IFDEF WIN64}
  ArchStr := 'Win64 Native';
  {$ELSE}
  ArchStr := 'Win32 Native';
  {$ENDIF}
  {$IFDEF PortableOn}
  EdStr := 'Portable Edition';
  {$ELSE}
  EdStr := 'Standard Edition';
  {$ENDIF}

  Summary :=
    'Product: Avro X (' + EdStr + ', ' + ArchStr + ')' + #13#10 +
    'Version: ' + VerStr + #13#10 +
    'Theme: ' + AvroTheme.ModeToSettingString(AvroTheme.Mode) + ' (' + GetGlassCapabilitySummary + ')' + #13#10 +
    'Voice Provider: ' + VoicePrimaryProvider + ' (' + VoiceLanguage + ')' + #13#10 +
    'Developer: Mahatab Hossen Sudip (https://github.com/SudipMHX)' + #13#10 +
    'Repository: https://github.com/SudipMHX/avro-x';

  try
    Clipboard.AsText := Summary;
    if Assigned(lblAboutUpdateStatus) then
    begin
      lblAboutUpdateStatus.Caption := 'Build & diagnostic info copied to clipboard.';
      lblAboutUpdateStatus.Font.Color := AvroTheme.Palette.StatusSuccess;
    end;
  except
    if Assigned(lblAboutUpdateStatus) then
      lblAboutUpdateStatus.Caption := 'Could not access clipboard cleanly.';
  end;
end;

procedure TfrmAvroXMain.AboutOmicronLabClick(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com');
end;

procedure TfrmAvroXMain.AboutUpstreamClick(Sender: TObject);
begin
  Execute_Something('https://github.com/mugli/Avro-Keyboard');
end;

procedure TfrmAvroXMain.AboutLicenseClick(Sender: TObject);
begin
  Execute_Something('https://www.mozilla.org/en-US/MPL/2.0/');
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
