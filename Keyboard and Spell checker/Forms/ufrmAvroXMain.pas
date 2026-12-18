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
  uVoiceInterfaces,
  uVoiceManager,
  uAvroXConfig;

type
  TfrmAvroXMain = class(TForm)
    pnlSidebar: TPanel;
    pnlBrand: TPanel;
    lblBrandTitle: TLabel;
    lblBrandTagline: TLabel;
    navDashboard: TSpeedButton;
    navTyping: TSpeedButton;
    navVoice: TSpeedButton;
    navLayouts: TSpeedButton;
    navAppearance: TSpeedButton;
    navSettings: TSpeedButton;
    navAbout: TSpeedButton;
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
    lblAboutTitle: TLabel;
    lblAboutVersion: TLabel;
    lblAboutDesc: TLabel;
    btnAboutCheckUpdate: TButton;
    btnAboutGitHub: TButton;
    cardAboutHelp: TPanel;
    lblAboutHelpTitle: TLabel;
    btnHelpBeforeStart: TButton;
    btnHelpOverview: TButton;
    btnHelpPhonetic: TButton;
    btnHelpFixed: TButton;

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
    procedure HelpButtonClick(Sender: TObject);
    private
      FIsSyncing: Boolean;
      procedure ThemeChangedHandler;
      procedure ApplyTheme;
      procedure SelectPage(const PageIndex: Integer);
      procedure PopulateStaticCombos;
      procedure RefreshLayoutList;
      procedure RefreshSkinList;
      procedure RefreshMicrophoneList;
      procedure RefreshVoiceDiagnostic;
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
  ufrmVoicePanel;

{$R *.dfm}

{ TfrmAvroXMain }

procedure TfrmAvroXMain.FormCreate(Sender: TObject);
var
  Ver: TFileVersion;
begin
  FIsSyncing := True;
  try
    Font.Name := ResolveFontFamily;
    PopulateStaticCombos;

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

  AvroTheme.RegisterListener(ThemeChangedHandler);
  ApplyTheme;
  SelectPage(0);
  RefreshFromAppState;
end;

procedure TfrmAvroXMain.FormDestroy(Sender: TObject);
begin
  AvroTheme.UnregisterListener(ThemeChangedHandler);
end;

procedure TfrmAvroXMain.FormShow(Sender: TObject);
var
  WA: TRect;
begin
  WA := Screen.WorkAreaRect;
  if Width > WA.Width - 24 then
    Width := WA.Width - 24;
  if Height > WA.Height - 24 then
    Height := WA.Height - 24;
  if (Left < WA.Left) or (Left + Width > WA.Right) then
    Left := WA.Left + (WA.Width - Width) div 2;
  if (Top < WA.Top) or (Top + Height > WA.Bottom) then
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
  Cards: array[0..14] of TPanel;
  NavBtns: array[0..6] of TSpeedButton;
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
  for I := Low(Cards) to High(Cards) do
  begin
    Cards[I].AlignWithMargins := True;
    Cards[I].Margins.SetBounds(0, 0, 0, 12);
    AvroTheme.StyleCard(Cards[I]);
  end;
  cardAboutHero.AlignWithMargins := True;
  cardAboutHero.Margins.SetBounds(0, 0, 0, 12);
  cardAboutHelp.AlignWithMargins := True;
  cardAboutHelp.Margins.SetBounds(0, 0, 0, 12);
  AvroTheme.StyleCard(cardAboutHero);
  AvroTheme.StyleCard(cardAboutHelp);

  AvroTheme.StyleLabel(lblBrandTitle, 0);
  AvroTheme.StyleLabel(lblBrandTagline, 2);
  AvroTheme.StyleLabel(lblPageTitle, 0);
  AvroTheme.StyleLabel(lblPageDesc, 1);

  NavBtns[0] := navDashboard;
  NavBtns[1] := navTyping;
  NavBtns[2] := navVoice;
  NavBtns[3] := navLayouts;
  NavBtns[4] := navAppearance;
  NavBtns[5] := navSettings;
  NavBtns[6] := navAbout;
  for I := Low(NavBtns) to High(NavBtns) do
  begin
    NavBtns[I].Font.Color := P.TextPrimary;
    NavBtns[I].Font.Name := Font.Name;
  end;

  pnlAccentSwatch.ParentBackground := False;
  pnlAccentSwatch.Color := P.Accent;

  lstLayouts.Color := P.InputBg;
  lstLayouts.Font.Color := P.TextPrimary;
  lstMicrophones.Color := P.InputBg;
  lstMicrophones.Font.Color := P.TextPrimary;
  edtWhisperExe.Color := P.InputBg;
  edtWhisperExe.Font.Color := P.TextPrimary;
  edtWhisperModel.Color := P.InputBg;
  edtWhisperModel.Font.Color := P.TextPrimary;

  lblGlassStatus.Caption := 'Active Surface: ' + GetGlassCapabilitySummary;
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
  cmbThemeMode.Items.Add('Adaptive (Follow Windows)');
  cmbThemeMode.Items.Add('Light');
  cmbThemeMode.Items.Add('Dark');
  cmbThemeMode.Items.Add('Liquid Glass');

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
  pageDashboard.Visible := PageIndex = 0;
  pageTyping.Visible := PageIndex = 1;
  pageVoice.Visible := PageIndex = 2;
  pageLayouts.Visible := PageIndex = 3;
  pageAppearance.Visible := PageIndex = 4;
  pageSettings.Visible := PageIndex = 5;
  pageAbout.Visible := PageIndex = 6;

  sbContent.VertScrollBar.Position := 0;

  case PageIndex of
    0:
      begin
        navDashboard.Down := True;
        lblPageTitle.Caption := 'Dashboard';
        lblPageDesc.Caption := 'Live keyboard status, voice readiness, and quick controls.';
      end;
    1:
      begin
        navTyping.Down := True;
        lblPageTitle.Caption := 'Typing & Input Engine';
        lblPageDesc.Caption := 'Configure Avro Phonetic, fixed keyboard layouts, encoding, and shortcuts.';
      end;
    2:
      begin
        navVoice.Down := True;
        lblPageTitle.Caption := 'Voice Typing';
        lblPageDesc.Caption := 'Bangla (bn-BD) and English (en-US) speech recognition providers and microphones.';
        RefreshMicrophoneList;
        RefreshVoiceDiagnostic;
      end;
    3:
      begin
        navLayouts.Down := True;
        lblPageTitle.Caption := 'Keyboard Layouts';
        lblPageDesc.Caption := 'Switch layouts, inspect visual keymaps, or open Layout Editor.';
        RefreshLayoutList;
      end;
    4:
      begin
        navAppearance.Down := True;
        lblPageTitle.Caption := 'Appearance & Liquid Glass';
        lblPageDesc.Caption := 'Customize Adaptive, Light, Dark, and Liquid Glass surfaces and TopBar skins.';
        RefreshSkinList;
      end;
    5:
      begin
        navSettings.Down := True;
        lblPageTitle.Caption := 'Settings & Backup';
        lblPageDesc.Caption := 'Startup behavior, tools, configuration backup, and reset options.';
      end;
    6:
      begin
        navAbout.Down := True;
        lblPageTitle.Caption := 'About Avro X';
        lblPageDesc.Caption := 'Avro Keyboard modernization built on OmicronLab open-source foundations.';
      end;
  end;
end;

procedure TfrmAvroXMain.NavButtonClick(Sender: TObject);
begin
  if Sender is TSpeedButton then
    SelectPage(TSpeedButton(Sender).Tag);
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

    // Appearance page
    case AvroTheme.Mode of
      atmLight:       cmbThemeMode.ItemIndex := 1;
      atmDark:        cmbThemeMode.ItemIndex := 2;
      atmLiquidGlass: cmbThemeMode.ItemIndex := 3;
    else
      cmbThemeMode.ItemIndex := 0;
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
    atmAdaptive:    NextMode := atmLight;
    atmLight:       NextMode := atmDark;
    atmDark:        NextMode := atmLiquidGlass;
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
begin
  if FIsSyncing then
    Exit;

  case cmbThemeMode.ItemIndex of
    1: Mode := atmLight;
    2: Mode := atmDark;
    3: Mode := atmLiquidGlass;
  else
    Mode := atmAdaptive;
  end;
  AvroTheme.SetThemeMode(Mode);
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

procedure TfrmAvroXMain.HelpButtonClick(Sender: TObject);
begin
  if Assigned(AvroMainForm1) and (Sender is TButton) then
    AvroMainForm1.OpenHelpFile(TButton(Sender).Tag);
end;

end.
