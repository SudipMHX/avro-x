{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit uForm1;

interface

uses
  Windows,
  Messages,
  SysUtils,
  Variants,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls,
  ImgList,
  ExtCtrls,
  Menus,
  clsLayout,
  Generics.Collections,
  StrUtils,
  clsUpdateInfoDownloader,
  DateUtils,
  System.ImageList,
  Vcl.AppEvnts,
  uVoiceInterfaces;

type
  TMenuItemExtended = class(TMenuItem)
    private
      fValue: string;
    published
      property Value: string read fValue write fValue;
  end;

type
  TWindowRecord = record
    Mode: string;
  end;

type
  TAvroMainForm1 = class(TForm)
    Tray: TTrayIcon;
    ImageList1: TImageList;
    Popup_Web: TPopupMenu;
    Popup_LayoutList: TPopupMenu;
    Popup_Exit: TPopupMenu;
    Popup_Help: TPopupMenu;
    Popup_Main: TPopupMenu;
    Popup_Tools: TPopupMenu;
    AvroPhonetic1: TMenuItem;
    EnableAutoCorrect1: TMenuItem;
    ManageAutoCorrectentries1: TMenuItem;
    LayoutViewerShowactivekeyboardlayout1: TMenuItem;
    KeyboardLayoutEditorBuildcustomlayouts1: TMenuItem;
    N3: TMenuItem;
    Options1: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    CheckupdateforAvroKeyboard1: TMenuItem;
    N6: TMenuItem;
    MoreFreeDownloads1: TMenuItem;
    FreeBanglaFonts1: TMenuItem;
    UsefultoolsforBangla1: TMenuItem;
    AvroKeyboardontheweb1: TMenuItem;
    PortableAvroKeyboardontheweb1: TMenuItem;
    wwwOmicronLabcom1: TMenuItem;
    UserForum1: TMenuItem;
    AvroPhoneticEnglishtoBangla1: TMenuItem;
    N7: TMenuItem;
    Showactivekeyboardlayout1: TMenuItem;
    N8: TMenuItem;
    Jumptosystemtray1: TMenuItem;
    Exit1: TMenuItem;
    Configuringyoursystem1: TMenuItem;
    OTFBanglaFontscamewithAvroKeyboard1: TMenuItem;
    Helponhelp1: TMenuItem;
    N9: TMenuItem;
    BeforeYouStart1: TMenuItem;
    Overview1: TMenuItem;
    CustomizingAvroKeyboard1: TMenuItem;
    BanglaTypingwithAvroPhonetic1: TMenuItem;
    BanglaTypingwithFixedKeyboardLayouts1: TMenuItem;
    FrequentlyAskedQuestionsFAQ1: TMenuItem;
    N10: TMenuItem;
    CreatingEditingFixedKeyboardLayouts1: TMenuItem;
    N11: TMenuItem;
    Moredocumentsontheweb1: TMenuItem;
    N15: TMenuItem;
    Aboutcurrentkeyboardlayout1: TMenuItem;
    AboutAvroKeyboard1: TMenuItem;
    ogglekeyboardmode1: TMenuItem;
    Docktotop1: TMenuItem;
    Jumptosystemtray2: TMenuItem;
    N16: TMenuItem;
    Selectkeyboardlayout1: TMenuItem;
    AvroPhoneticEnglishtoBangla2: TMenuItem;
    N17: TMenuItem;
    Showactivekeyboardlayout2: TMenuItem;
    N18: TMenuItem;
    Ontheweb1: TMenuItem;
    CheckupdateforAvroKeyboard2: TMenuItem;
    N19: TMenuItem;
    MoreFreeDownloads2: TMenuItem;
    FreeBanglaFonts2: TMenuItem;
    UsefultoolsforBangla2: TMenuItem;
    AvroKeyboardontheweb2: TMenuItem;
    PortableAvroKeyboardontheweb2: TMenuItem;
    wwwOmicronLabcom2: TMenuItem;
    UserForum2: TMenuItem;
    N20: TMenuItem;
    CustomizeAvroKeyboard1: TMenuItem;
    N21: TMenuItem;
    Helpfiles1: TMenuItem;
    Configuringyoursystem2: TMenuItem;
    OTFBanglaFontscamewithAvroKeyboard2: TMenuItem;
    Helponhelp2: TMenuItem;
    N22: TMenuItem;
    BeforeYouStart2: TMenuItem;
    Overview2: TMenuItem;
    CustomizingAvroKeyboard2: TMenuItem;
    BanglaTypingwithAvroPhonetic2: TMenuItem;
    BanglaTypingwithFixedKeyboardLayouts2: TMenuItem;
    FrequentlyAskedQuestionsFAQ2: TMenuItem;
    N23: TMenuItem;
    CreatingEditingFixedKeyboardLayouts2: TMenuItem;
    N24: TMenuItem;
    HowtoBanglaFileFolderName2: TMenuItem;
    HowtoBanglaChat2: TMenuItem;
    HowtoSearchingwebinBangla2: TMenuItem;
    N25: TMenuItem;
    HowtoDevelopBanglaWebPage2: TMenuItem;
    HowtoEmbedBanglaFontinWebPages2: TMenuItem;
    N26: TMenuItem;
    Moredocumentsontheweb2: TMenuItem;
    FreeOnlineSupport2: TMenuItem;
    N27: TMenuItem;
    GetAcrobatReader2: TMenuItem;
    AboutAvroKeyboard2: TMenuItem;
    N28: TMenuItem;
    Exit2: TMenuItem;
    Popup_Tray: TPopupMenu;
    MenuItem26: TMenuItem;
    ogglekeyboardmode2: TMenuItem;
    RestoreAvroTopBar1: TMenuItem;
    N29: TMenuItem;
    Selectkeyboardlayout2: TMenuItem;
    Ontheweb2: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    Helpfiles2: TMenuItem;
    AboutAvroKeyboard3: TMenuItem;
    N32: TMenuItem;
    Exit3: TMenuItem;
    CheckupdateforAvroKeyboard3: TMenuItem;
    MoreFreeDownloads3: TMenuItem;
    AvroKeyboardontheweb3: TMenuItem;
    PortableAvroKeyboardontheweb3: TMenuItem;
    wwwOmicronLabcom3: TMenuItem;
    UserForum3: TMenuItem;
    N33: TMenuItem;
    FreeBanglaFonts3: TMenuItem;
    UsefultoolsforBangla3: TMenuItem;
    AvroPhoneticEnglishtoBangla3: TMenuItem;
    N34: TMenuItem;
    Showactivekeyboardlayout3: TMenuItem;
    Configuringyoursystem3: TMenuItem;
    OTFBanglaFontscamewithAvroKeyboard3: TMenuItem;
    Helponhelp3: TMenuItem;
    N35: TMenuItem;
    BeforeYouStart3: TMenuItem;
    Overview3: TMenuItem;
    CustomizingAvroKeyboard3: TMenuItem;
    BanglaTypingwithAvroPhonetic3: TMenuItem;
    BanglaTypingwithFixedKeyboardLayouts3: TMenuItem;
    FrequentlyAskedQuestionsFAQ3: TMenuItem;
    N36: TMenuItem;
    CreatingEditingFixedKeyboardLayouts3: TMenuItem;
    N37: TMenuItem;
    HowtoBanglaFileFolderName3: TMenuItem;
    HowtoBanglaChat3: TMenuItem;
    HowtoSearchingwebinBangla3: TMenuItem;
    N38: TMenuItem;
    HowtoDevelopBanglaWebPage3: TMenuItem;
    HowtoEmbedBanglaFontinWebPages3: TMenuItem;
    N39: TMenuItem;
    Moredocumentsontheweb3: TMenuItem;
    FreeOnlineSupport3: TMenuItem;
    N40: TMenuItem;
    GetAcrobatReader3: TMenuItem;
    WindowCheck: TTimer;
    InternetCheck: TTimer;
    Spellcheck1: TMenuItem;
    N41: TMenuItem;
    Spellcheck2: TMenuItem;
    Spellcheck3: TMenuItem;
    N43: TMenuItem;
    IdleTimer: TTimer;
    AboutCurrentskin1: TMenuItem;
    N2: TMenuItem;
    Aboutcurrentkeyboardlayout2: TMenuItem;
    Aboutcurrentskin2: TMenuItem;
    UnicodetoBijoytextconverter1: TMenuItem;
    ools1: TMenuItem;
    N46: TMenuItem;
    AvroPhonetic2: TMenuItem;
    EnableAutoCorrect2: TMenuItem;
    ManageAutoCorrectentries2: TMenuItem;
    UnicodetoBijoytextconverter2: TMenuItem;
    KeyboardLayoutEditorBuildcustomlayouts2: TMenuItem;
    LayoutViewerShowactivekeyboardlayout2: TMenuItem;
    N48: TMenuItem;
    Options2: TMenuItem;
    FixedKeyboardLayout1: TMenuItem;
    UseModernStyleTyping1: TMenuItem;
    UseOldStyleTyping1: TMenuItem;
    N1: TMenuItem;
    EnableOldStyleRephInModernTypingStyle1: TMenuItem;
    AutomaticVowelFormatingInModernTypingStyle1: TMenuItem;
    AutomaticallyfixChandrapositionInModernTypingStyle1: TMenuItem;
    EnableBanglainNumberPadInFixedkeyboardLayouts1: TMenuItem;
    FixedKeyboardLayout2: TMenuItem;
    UseModernStyleTyping2: TMenuItem;
    UseOldStyleTyping2: TMenuItem;
    N44: TMenuItem;
    EnableOldStyleRephInModernTypingStyle2: TMenuItem;
    AutomaticVowelFormatingInModernTypingStyle2: TMenuItem;
    AutomaticallyfixChandrapositionInModernTypingStyle2: TMenuItem;
    EnableBanglainNumberPadInFixedkeyboardLayouts2: TMenuItem;
    ShowPreviewWindow1: TMenuItem;
    Dictionarymodeisdefault1: TMenuItem;
    Charactermodeisdefault1: TMenuItem;
    Classicphoneticnohint1: TMenuItem;
    UseTabforBrowsingSuggestions1: TMenuItem;
    N45: TMenuItem;
    N47: TMenuItem;
    Remembermychoiceamongsuggestions1: TMenuItem;
    UseVerticalLinePipekeytotypeDot1: TMenuItem;
    TypeJoNuktawithShiftJ1: TMenuItem;
    ShowPreviewWindow2: TMenuItem;
    Dictionarymodeisdefault2: TMenuItem;
    Charactermodeisdefault2: TMenuItem;
    Classicphoneticnohint2: TMenuItem;
    UseTabforbrowsingsuggestions2: TMenuItem;
    Remembermychoiceamongsuggestions2: TMenuItem;
    N42: TMenuItem;
    UseVerticalLinePipekeytotypeDot2: TMenuItem;
    TypeJoNuktawithShiftJ2: TMenuItem;
    N49: TMenuItem;
    OutputasUnicodeRecommended1: TMenuItem;
    OutputasANSIAreyousure1: TMenuItem;
    N50: TMenuItem;
    N51: TMenuItem;
    OutputasUnicodeRecommended2: TMenuItem;
    OutputasANSIAreyousure2: TMenuItem;
    N52: TMenuItem;
    AvroKeyboardonFacebook1: TMenuItem;
    OmicronLabonTwitter1: TMenuItem;
    N53: TMenuItem;
    AvroKeyboardonFacebook2: TMenuItem;
    OmicronLabonTwitter2: TMenuItem;
    N54: TMenuItem;
    AvroKeyboardonFacebook3: TMenuItem;
    OmicronLabonTwitter3: TMenuItem;
    AppEvents: TApplicationEvents;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure AvroPhoneticEnglishtoBangla3Click(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure ogglekeyboardmode2Click(Sender: TObject);
    procedure Docktotop1Click(Sender: TObject);
    procedure Showactivekeyboardlayout1Click(Sender: TObject);
    procedure PortableAvroKeyboardontheweb1Click(Sender: TObject);
    procedure AvroKeyboardontheweb1Click(Sender: TObject);
    procedure wwwOmicronLabcom1Click(Sender: TObject);
    procedure UserForum1Click(Sender: TObject);
    procedure CheckupdateforAvroKeyboard1Click(Sender: TObject);
    procedure FreeBanglaFonts1Click(Sender: TObject);
    procedure UsefultoolsforBangla1Click(Sender: TObject);
    procedure Jumptosystemtray1Click(Sender: TObject);
    procedure Options1Click(Sender: TObject);
    procedure Configuringyoursystem1Click(Sender: TObject);
    procedure OTFBanglaFontscamewithAvroKeyboard1Click(Sender: TObject);
    procedure Helponhelp1Click(Sender: TObject);
    procedure BeforeYouStart1Click(Sender: TObject);
    procedure Overview1Click(Sender: TObject);
    procedure CustomizingAvroKeyboard1Click(Sender: TObject);
    procedure BanglaTypingwithAvroPhonetic1Click(Sender: TObject);
    procedure BanglaTypingwithFixedKeyboardLayouts1Click(Sender: TObject);
    procedure FrequentlyAskedQuestionsFAQ1Click(Sender: TObject);
    procedure CreatingEditingFixedKeyboardLayouts1Click(Sender: TObject);
    procedure Moredocumentsontheweb1Click(Sender: TObject);
    procedure GetAcrobatReader1Click(Sender: TObject);
    procedure Aboutcurrentkeyboardlayout1Click(Sender: TObject);
    procedure AboutAvroKeyboard1Click(Sender: TObject);
    procedure RestoreAvroTopBar1Click(Sender: TObject);
    procedure EnableOldStyleRephInModernTypingStyle1Click(Sender: TObject);
    procedure UseOldStyleTyping1Click(Sender: TObject);
    procedure UseModernStyleTyping1Click(Sender: TObject);
    procedure AutomaticallyfixChandrapositionInModernTypingStyle1Click(Sender: TObject);
    procedure AutomaticVowelFormatingInModernTypingStyle1Click(Sender: TObject);
    procedure EnableBanglainNumberPadInFixedkeyboardLayouts1Click(Sender: TObject);
    procedure EnableAutoCorrect1Click(Sender: TObject);
    procedure ManageAutoCorrectentries1Click(Sender: TObject);
    procedure KeyboardLayoutEditorBuildcustomlayouts1Click(Sender: TObject);
    procedure InternetCheckTimer(Sender: TObject);
    procedure TrayDblClick(Sender: TObject);
    procedure TrayClick(Sender: TObject);
    procedure WindowCheckTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Spellcheck1Click(Sender: TObject);
    procedure IdleTimerTimer(Sender: TObject);
    procedure AboutCurrentskin1Click(Sender: TObject);
    procedure UnicodetoBijoytextconverter1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ShowPreviewWindow1Click(Sender: TObject);
    procedure Dictionarymodeisdefault1Click(Sender: TObject);
    procedure Charactermodeisdefault1Click(Sender: TObject);
    procedure Classicphoneticnohint1Click(Sender: TObject);
    procedure UseTabforBrowsingSuggestions1Click(Sender: TObject);
    procedure Remembermychoiceamongsuggestions1Click(Sender: TObject);
    procedure UseVerticalLinePipekeytotypeDot1Click(Sender: TObject);
    procedure TypeJoNuktawithShiftJ1Click(Sender: TObject);
    procedure OutputasUnicodeRecommended1Click(Sender: TObject);
    procedure OutputasANSIAreyousure1Click(Sender: TObject);
    procedure AvroKeyboardonFacebook1Click(Sender: TObject);
    procedure OmicronLabonTwitter1Click(Sender: TObject);
    procedure AppEventsSettingChange(Sender: TObject; Flag: Integer; const Section: string; var Result: LongInt);
    private
      { Private declarations }
      WindowDict:            TDictionary<HWND, TWindowRecord>;
      MyCurrentLayout:       string;
      MyCurrentKeyboardMode: enumMode;
      LastWindow:            HWND;
      FDirectDictationActive: Boolean;
      FDirectCommittedRaw:   string;
      FDirectInsertedAny:    Boolean;
      FDirectLastPunctuated: Boolean;
      FDirectLastWasBangla:  Boolean;
      FDirectLastTargetWnd:  HWND;

      procedure ChangeTypingStyle(const sStyle: string);
      function IgnorableWindow(const lngHWND: HWND): Boolean;

      procedure ToggleAutoCorrect;
      procedure ToggleFixChandra;
      procedure ToggleNumPadBangla;
      procedure ToggleOldStyleReph;
      procedure ToggleVowelFormat;
      procedure LoadApp;
      procedure MenuFixedLayoutClick(Sender: TObject);
      procedure KeyLayout_KeyboardLayoutChanged(CurrentKeyboardLayout: string);
      procedure KeyLayout_KeyboardModeChanged(CurrentMode: enumMode);

      procedure HandleThemes;

      procedure WMCopyData(var Msg: TWMCopyData); message WM_COPYDATA;
      procedure OpenDashboardClick(Sender: TObject);
      procedure OpenVoiceTypingClick(Sender: TObject);
      procedure InjectAvroXMenuItems;
      procedure HandleDirectVoiceState(const State: TVoiceSessionState; const StatusMsg: string);
      procedure HandleDirectVoiceTranscript(const Text: string; const IsFinal: Boolean);
      procedure HandleDirectVoiceError(const Code, Msg, Guidance: string);
      procedure HandleDirectInsertError(const ErrMsg: string);
    public
      { Public declarations }
      KeyboardModeChanged: Boolean;
      KeyLayout:           TLayout;
      Updater:             TUpdateCheck;

      function GetMyCurrentKeyboardMode: enumMode;
      procedure ExitApp;
      function GetMyCurrentLayout: string;
      procedure RefreshSettings;
      procedure RestoreFromTray;
      procedure OpenDashboard;
      procedure OpenDashboardPage(const PageIndex: Integer);
      procedure OpenVoiceTyping;
      procedure ToggleDirectVoiceDictation;
      procedure OpenHelpFile(const HelpID: Integer);
      procedure ShowOnTray;
      procedure ToggleMode;
      procedure TopBarDocToTop;
      function TransferKeyDown(const KeyCode: Integer; var Block: Boolean): string;
      procedure TransferKeyUp(const KeyCode: Integer; var Block: Boolean);
      procedure TrimAppMemorySize;
      procedure Initmenu;
      procedure ToggleOutputEncoding;
    protected
      procedure CreateParams(var Params: TCreateParams); override;
  end;

var
  AvroMainForm1: TAvroMainForm1;

implementation

{$R *.dfm}

uses
  uRegistrySettings,
  uProcessHandler,
  uAutoCorrect,
  KeyboardLayoutLoader,
  uFileFolderHandling,
  WindowsVersion,
  uWindowHandlers,
  uTopBar,
  uLayoutViewer,
  ufrmOptions,
  ufrmAboutSkinLayout,
  ufrmAbout,
  ufrmAutoCorrect,
  clsRegistry_XMLSetting,
  KeyboardHook,
  uFrmSplash,
  ufrmPrevW,
  uDBase,
  SkinLoader,
  u_VirtualFontInstall,
  ufrmEncodingWarning,
  DebugLog,
  WindowsDarkMode,
  uAvroTheme,
  uVoiceManager,
  uVoiceNormalizer,
  uVoiceTextInserter,
  ufrmAvroXMain,
  ufrmVoicePanel;

{ =============================================================================== }

procedure TAvroMainForm1.AboutAvroKeyboard1Click(Sender: TObject);
begin
  CheckCreateForm(TfrmAbout, frmAbout, 'frmAbout');
  frmAbout.Show;
end;

procedure TAvroMainForm1.Aboutcurrentkeyboardlayout1Click(Sender: TObject);
var
  KeyboardLayoutPath, KeyboardLayout: string;
begin
  KeyboardLayout := AvroMainForm1.GetMyCurrentLayout;
  if Lowercase(KeyboardLayout) = 'avrophonetic*' then
    KeyboardLayoutPath := KeyboardLayout
  else
    KeyboardLayoutPath := GetAvroDataDir + 'Keyboard Layouts\' + KeyboardLayout + '.avrolayout';

  ShowLayoutDescription(KeyboardLayoutPath);
end;

procedure TAvroMainForm1.AboutCurrentskin1Click(Sender: TObject);
var
  SkinPath: string;
begin
  if Lowercase(InterfaceSkin) = 'internalskin*' then
    SkinPath := InterfaceSkin
  else
    SkinPath := GetAvroDataDir + 'Skin\' + InterfaceSkin + '.avroskin';

  GetSkinDescription(SkinPath);
end;

procedure TAvroMainForm1.AppEventsSettingChange(Sender: TObject; Flag: Integer; const Section: string; var Result: LongInt);
begin
  if SameText('ImmersiveColorSet', string(Section)) then
    HandleThemes;
end;

procedure TAvroMainForm1.AutomaticallyfixChandrapositionInModernTypingStyle1Click(Sender: TObject);
begin
  ToggleFixChandra;
end;

procedure TAvroMainForm1.AutomaticVowelFormatingInModernTypingStyle1Click(Sender: TObject);
begin
  ToggleVowelFormat;
end;

procedure TAvroMainForm1.AvroKeyboardonFacebook1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=39');
end;

procedure TAvroMainForm1.AvroKeyboardontheweb1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=1');
end;

procedure TAvroMainForm1.AvroPhoneticEnglishtoBangla3Click(Sender: TObject);
begin
  KeyLayout.CurrentKeyboardLayout := 'avrophonetic*';
end;

procedure TAvroMainForm1.BanglaTypingwithAvroPhonetic1Click(Sender: TObject);
begin
  OpenHelpFile(26);
end;

procedure TAvroMainForm1.BanglaTypingwithFixedKeyboardLayouts1Click(Sender: TObject);
begin
  OpenHelpFile(27);
end;

procedure TAvroMainForm1.BeforeYouStart1Click(Sender: TObject);
begin
  OpenHelpFile(23);
end;

procedure TAvroMainForm1.ChangeTypingStyle(const sStyle: string);
begin
  if Lowercase(sStyle) = Lowercase('ModernStyle') then
    FullOldStyleTyping := 'NO'
  else if Lowercase(sStyle) = Lowercase('OldStyle') then
    FullOldStyleTyping := 'YES';
  RefreshSettings;
end;

procedure TAvroMainForm1.Charactermodeisdefault1Click(Sender: TObject);
begin
  PhoneticMode := 'CHAR';
  RefreshSettings;
end;

procedure TAvroMainForm1.CheckupdateforAvroKeyboard1Click(Sender: TObject);
begin
  Updater.Check;
  AvroUpdateLastCheck := Now;
end;

procedure TAvroMainForm1.Classicphoneticnohint1Click(Sender: TObject);
begin
  PhoneticMode := 'ONLYCHAR';
  RefreshSettings;
end;

procedure TAvroMainForm1.Configuringyoursystem1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'Configuring_system.htm');
end;

procedure TAvroMainForm1.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW and not WS_EX_APPWINDOW;
end;

procedure TAvroMainForm1.CreatingEditingFixedKeyboardLayouts1Click(Sender: TObject);
begin
  OpenHelpFile(35);
end;

procedure TAvroMainForm1.CustomizingAvroKeyboard1Click(Sender: TObject);
begin
  OpenHelpFile(25);
end;

procedure TAvroMainForm1.Dictionarymodeisdefault1Click(Sender: TObject);
begin
  PhoneticMode := 'DICT';
  RefreshSettings;
end;

procedure TAvroMainForm1.Docktotop1Click(Sender: TObject);
begin
  TopBarDocToTop;
end;

{ =============================================================================== }

procedure TAvroMainForm1.EnableAutoCorrect1Click(Sender: TObject);
begin
  ToggleAutoCorrect;
end;

procedure TAvroMainForm1.EnableBanglainNumberPadInFixedkeyboardLayouts1Click(Sender: TObject);
begin
  ToggleNumPadBangla;
end;

procedure TAvroMainForm1.EnableOldStyleRephInModernTypingStyle1Click(Sender: TObject);
begin
  ToggleOldStyleReph;
end;

procedure TAvroMainForm1.Exit1Click(Sender: TObject);
begin
  Self.Close;
end;

procedure TAvroMainForm1.ExitApp;
begin
  {$IFDEF PortableOn}
  RemoveVirtualFont(ExtractFilePath(Application.ExeName) + 'Virtual Font\Siyamrupali.ttf');
  Log('Portable: RemoveVirtualFont');
  {$ENDIF}
  SaveSettings;
  Log('SaveSettings');

  WindowCheck.Enabled := False;
  InternetCheck.Enabled := False;
  Log('Disabled timers: WindowCheck, InternetCheck');

  Tray.Visible := False;
  Log('Tray invisible');

  FreeAndNil(WindowDict);
  FreeAndNil(KeyLayout);
  Log('FreeAndNil: WindowDict, KeyLayout');
  RemoveHook;
  Log('RemoveHook');
  FreeAndNil(Updater);
  Log('FreeAndNil: Updater');

  DestroyDict;
  Log('DestroyDict');
  Destroy_KeyboardLayoutData;
  Log('Destroy_KeyboardLayoutData');
  FreeAndNil(KeyboardLayouts);
  Log('FreeAndNil: KeyboardLayouts');
  UnloadWordDatabase;
  Log('UnloadWordDatabase');

  Topbar.ApplicationClosing := True;
  Log('Topbar.ApplicationClosing := True');

  if Assigned(Topbar) then
  begin
    Topbar.Close;
    Log('Topbar.Close');
  end;

  if Assigned(frmPrevW) then
  begin
    frmPrevW.Close;
    Log('frmPrevW.Close');
  end;

  VoiceManager.Shutdown;
  if IsFormLoaded('frmVoicePanel') and Assigned(frmVoicePanel) then
    frmVoicePanel.Close;
  if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) then
    frmAvroXMain.Hide;

  Application.Terminate;
  Log('Application.Terminate');

  Application.ProcessMessages;
  Log('Application.ProcessMessages');
  ExitProcess(0);
  Log('ExitProcess');
end;

{ =============================================================================== }

procedure TAvroMainForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;

  AvroMainForm1 := nil;
end;

procedure TAvroMainForm1.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  ExitApp;
  CanClose := True;
end;

procedure TAvroMainForm1.FormCreate(Sender: TObject);
begin
  HandleThemes;

  // Hide the form
  Left := Screen.Width + 5000;
  Show;
  Application.ProcessMessages;

  LoadSettings;

  { TODO :
    If DontShowStartupWizard <> 'YES Then
    ConfigurationWizard.Show;
    End If }

  LoadApp;
end;

{ =============================================================================== }

procedure TAvroMainForm1.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_F4) { And (ssAlt In Shift) } then
    Key := 0;
end;

procedure TAvroMainForm1.FreeBanglaFonts1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=4');
end;

procedure TAvroMainForm1.FrequentlyAskedQuestionsFAQ1Click(Sender: TObject);
begin
  OpenHelpFile(29);
end;

{ =============================================================================== }

procedure TAvroMainForm1.GetAcrobatReader1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=13');
end;

function TAvroMainForm1.GetMyCurrentKeyboardMode: enumMode;
begin
  Result := MyCurrentKeyboardMode;
end;

{ =============================================================================== }

function TAvroMainForm1.GetMyCurrentLayout: string;
begin
  Result := MyCurrentLayout;
end;

procedure TAvroMainForm1.Helponhelp1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'help_on_help.htm');
end;

{ =============================================================================== }

{$HINTS Off}

procedure TAvroMainForm1.IdleTimerTimer(Sender: TObject);
var
  liInfo:      TLastInputInfo;
  SecondsIdle: DWord;
begin
  liInfo.cbSize := SizeOf(TLastInputInfo);
  GetLastInputInfo(liInfo);
  SecondsIdle := (GetTickCount - liInfo.dwTime) div 1000;
  if SecondsIdle > 30 then
    TrimAppMemorySize;
end;

function TAvroMainForm1.IgnorableWindow(const lngHWND: HWND): Boolean;
begin
  Result := False;

  // System tray
  if (lngHWND = FindWindow('Shell_TrayWnd', nil)) or (lngHWND = FindWindowEx(FindWindow('Shell_TrayWnd', nil), 0, 'TrayNotifyWnd', nil)) then
    Result := True
  else if lngHWND = Self.Handle then
    Result := True
  else if IsFormLoaded('TopBar') then
  begin
    if lngHWND = Topbar.Handle then
      Result := True;
  end
  else if IsFormLoaded('frmEncodingWarning') and (lngHWND = frmEncodingWarning.Handle) then
    Result := True
  else if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) and (lngHWND = frmAvroXMain.Handle) then
    Result := True
  else if IsFormLoaded('frmVoicePanel') and Assigned(frmVoicePanel) and (lngHWND = frmVoicePanel.Handle) then
    Result := True
  // Photoshop drag window exception
  else if GetWindowClassName(lngHWND) = 'PSDocDragFeedback' then
    Result := True;
end;

{$HINTS ON}
{ =============================================================================== }

procedure TAvroMainForm1.Initmenu;
var
  I, J:                            Integer;
  TempMenu1, TempMenu2, TempMenu3: TMenuItemExtended;
  sCaption:                        string;
  ItemFound:                       Boolean;
begin
  for I := KeyboardLayouts.Count - 1 downto 0 do
  begin

    sCaption := RemoveExtension(KeyboardLayouts[I]);

    /// ////
    ItemFound := False;
    for J := 0 to Selectkeyboardlayout1.Count - 1 do
    begin
      if Selectkeyboardlayout1.Items[J].Tag = 9903 then
        if Lowercase((Selectkeyboardlayout1.Items[J] as TMenuItemExtended).Value) = Lowercase(sCaption) then
          ItemFound := True;
    end;
    if not(ItemFound) then
    begin
      TempMenu1 := TMenuItemExtended.Create(Popup_Tray);
      TempMenu1.Caption := sCaption;
      TempMenu1.Value := sCaption;
      TempMenu1.RadioItem := True;
      TempMenu1.Tag := 9903;
      TempMenu1.OnClick := MenuFixedLayoutClick;
      Selectkeyboardlayout2.Insert(AvroPhoneticEnglishtoBangla3.MenuIndex + 1, TempMenu1);
    end;

    /// ///
    ItemFound := False;
    for J := 0 to Selectkeyboardlayout1.Count - 1 do
    begin
      if Selectkeyboardlayout1.Items[J].Tag = 9903 then
        if Lowercase((Selectkeyboardlayout1.Items[J] as TMenuItemExtended).Value) = Lowercase(sCaption) then
          ItemFound := True;
    end;
    if not(ItemFound) then
    begin
      TempMenu2 := TMenuItemExtended.Create(Popup_Main);
      TempMenu2.Caption := sCaption;
      TempMenu2.Value := sCaption;
      TempMenu2.RadioItem := True;
      TempMenu2.Tag := 9903;
      TempMenu2.OnClick := MenuFixedLayoutClick;
      Selectkeyboardlayout1.Insert(AvroPhoneticEnglishtoBangla2.MenuIndex + 1, TempMenu2);
    end;

    /// ////
    ItemFound := False;
    for J := 0 to Popup_LayoutList.Items.Count - 1 do
    begin
      if Popup_LayoutList.Items.Items[J].Tag = 9903 then
        if Lowercase((Popup_LayoutList.Items.Items[J] as TMenuItemExtended).Value) = Lowercase(sCaption) then
          ItemFound := True;
    end;
    if not(ItemFound) then
    begin
      TempMenu3 := TMenuItemExtended.Create(Popup_LayoutList);
      TempMenu3.Caption := sCaption;
      TempMenu3.Value := sCaption;
      TempMenu3.RadioItem := True;
      TempMenu3.Tag := 9903;
      TempMenu3.OnClick := MenuFixedLayoutClick;
      Popup_LayoutList.Items.Insert(AvroPhoneticEnglishtoBangla1.MenuIndex + 1, TempMenu3);
    end;
  end;
end;

{$HINTS Off}

procedure TAvroMainForm1.InternetCheckTimer(Sender: TObject);
var
  HowMayDay: Integer;
begin
  HowMayDay := 0;
  if AvroUpdateCheck <> 'YES' then
    exit;

  try
    HowMayDay := DaysBetween(Now, AvroUpdateLastCheck);
  except
    HowMayDay := 7;
  end;

  if HowMayDay >= 7 then
  begin
    if Updater.IsConnected = False then
      exit;

    Updater.CheckSilent;
    AvroUpdateLastCheck := Now;
  end;
end;

{$HINTS On}

procedure TAvroMainForm1.Jumptosystemtray1Click(Sender: TObject);
begin
  if Topbar.Visible = True then
  begin
    Topbar.Hide;
    ShowOnTray;
  end;
end;

procedure TAvroMainForm1.KeyboardLayoutEditorBuildcustomlayouts1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'Layout Editor.exe');
end;

procedure TAvroMainForm1.KeyLayout_KeyboardLayoutChanged(CurrentKeyboardLayout: string);
var
  I: Integer;
begin
  if Lowercase(CurrentKeyboardLayout) = 'avrophonetic*' then
  begin
    AvroPhoneticEnglishtoBangla3.Checked := True;
    AvroPhoneticEnglishtoBangla2.Checked := True;
    AvroPhoneticEnglishtoBangla1.Checked := True;

  end
  else
  begin
    for I := 0 to Selectkeyboardlayout2.Count - 1 do
    begin
      if Selectkeyboardlayout2.Items[I].Tag = 9903 then
        if Lowercase((Selectkeyboardlayout2.Items[I] as TMenuItemExtended).Value) = Lowercase(CurrentKeyboardLayout) then
          Selectkeyboardlayout2.Items[I].Checked := True;
    end;

    for I := 0 to Selectkeyboardlayout1.Count - 1 do
    begin
      if Selectkeyboardlayout1.Items[I].Tag = 9903 then
        if Lowercase((Selectkeyboardlayout1.Items[I] as TMenuItemExtended).Value) = Lowercase(CurrentKeyboardLayout) then
          Selectkeyboardlayout1.Items[I].Checked := True;
    end;

    for I := 0 to Popup_LayoutList.Items.Count - 1 do
    begin
      if Popup_LayoutList.Items[I].Tag = 9903 then
        if Lowercase((Popup_LayoutList.Items[I] as TMenuItemExtended).Value) = Lowercase(CurrentKeyboardLayout) then
          Popup_LayoutList.Items[I].Checked := True;
    end;

  end;
  MyCurrentLayout := CurrentKeyboardLayout;
  if IsFormLoaded('LayoutViewer') then
    LayoutViewer.UpdateLayout;
  DefaultLayout := CurrentKeyboardLayout;

  RefreshSettings;

  if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) then
    frmAvroXMain.RefreshFromAppState;

end;

procedure TAvroMainForm1.KeyLayout_KeyboardModeChanged(CurrentMode: enumMode);
var
  hforewnd:                                         HWND;
  ICN:                                              TIcon;
  WindowRecord, ParenWindowRecord, NewWindowRecord: TWindowRecord;
begin
  { This is for Top Bar, when Keyboard Mode is changed,
    it removes transparency }
  if CurrentMode <> MyCurrentKeyboardMode then
    KeyboardModeChanged := True;
  hforewnd := GetForegroundWindow;

  if hforewnd = 0 then
    exit;
  { Experimental use }
  if IsWindow(hforewnd) = False then
    exit;

  if IgnorableWindow(hforewnd) then
  begin
    hforewnd := LastWindow;
  end;

  if not WindowDict.TryGetValue(hforewnd, WindowRecord) then
  begin

    { This is a new window, so add it in Window collection
      update/add process information }

    if CurrentMode = bangla then
    begin
      NewWindowRecord.Mode := 'B';
      WindowDict.AddOrSetValue(hforewnd, NewWindowRecord);
      MyCurrentKeyboardMode := bangla;
    end
    else if CurrentMode = SysDefault then
    begin
      NewWindowRecord.Mode := 'S';
      WindowDict.AddOrSetValue(hforewnd, NewWindowRecord);

      MyCurrentKeyboardMode := SysDefault;
    end;
  end
  else
  begin
    // The window already exist, so update information
    if CurrentMode = bangla then
    begin
      NewWindowRecord.Mode := 'B';
      WindowDict.AddOrSetValue(hforewnd, NewWindowRecord);

      MyCurrentKeyboardMode := bangla;
    end
    else if CurrentMode = SysDefault then
    begin
      NewWindowRecord.Mode := 'S';
      WindowDict.AddOrSetValue(hforewnd, NewWindowRecord);

      MyCurrentKeyboardMode := SysDefault;

      WindowDict.Remove(hforewnd);
    end;
  end;

  { Update User inteface }
  if IsFormVisible('TopBar') = False then
  begin
    // now icon mode, so update system tray
    ICN := TIcon.Create;
    if CurrentMode = bangla then
    begin
      if IsWin2000 = True then
        ImageList1.GetIcon(14, ICN)
      else
        ImageList1.GetIcon(20, ICN);

      Tray.Hint := 'Avro Keyboard.' + #13 + 'Running Bangla Keyboard Mode.' + #13 + 'Press ' + ModeSwitchKey + ' to switch to System default.';
    end
    else if CurrentMode = SysDefault then
    begin
      if IsWin2000 = True then
        ImageList1.GetIcon(19, ICN)
      else
        ImageList1.GetIcon(21, ICN);

      Tray.Hint := 'Avro Keyboard.' + #13 + 'Running System default Keyboard Mode.' + #13 + 'Press ' + ModeSwitchKey + ' to switch to Bangla.';
    end;
    Tray.Icon.Assign(Application.Icon);
    ICN.Free;
  end
  else
  begin
    // Top Bar displayed, so update it
    if CurrentMode = bangla then
      Topbar.SetButtonModeState(State2)
    else if CurrentMode = SysDefault then
      Topbar.SetButtonModeState(State1);
  end;

  if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) then
    frmAvroXMain.RefreshFromAppState;

end;

procedure TAvroMainForm1.LoadApp;
var
  tempLastUIMode: string;
begin
  Set_Process_Priority(HIGH_PRIORITY_CLASS);

  AvroTheme.LoadFromSettings;
  InitDict;
  LoadKeyboardLayoutNames;
  Initmenu;
  InjectAvroXMenuItems;

  Updater := TUpdateCheck.Create;
  WindowDict := TDictionary<HWND, TWindowRecord>.Create;
  WindowCheck.Enabled := True;

  Topbar := TTopBar.Create(Application);
  Topbar.ApplicationClosing := False;

  { To solve focus loosing
    problem of Preview window }
  frmPrevW := TfrmPrevW.Create(Application);

  tempLastUIMode := LastUIMode;
  KeyLayout := TLayout.Create;
  KeyLayout.OnKeyboardLayoutChanged := KeyLayout_KeyboardLayoutChanged;
  KeyLayout.OnKeyboardModeChanged := KeyLayout_KeyboardModeChanged;
  KeyLayout.CurrentKeyboardLayout := DefaultLayout;
  LastUIMode := tempLastUIMode;

  if DefaultUIMode = 'TOP BAR' then
  begin
    Topbar.Visible := True;
    Tray.Visible := False;
  end
  else if DefaultUIMode = 'ICON' then
  begin
    Topbar.Hide;
    ShowOnTray;
  end
  else if DefaultUIMode = 'LASTUI' then
  begin
    if LastUIMode = 'TOP BAR' then
    begin
      Topbar.Visible := True;
      Tray.Visible := False;
    end
    else if LastUIMode = 'ICON' then
    begin
      Topbar.Hide;
      ShowOnTray;
    end
    else
    begin
      Topbar.Visible := True;
      Tray.Visible := False;
    end;
  end
  else
  begin
    Topbar.Visible := True;
    Tray.Visible := False;
  end;

  {$IFDEF PortableOn}
  InstallVirtualFont(ExtractFilePath(Application.ExeName) + 'Virtual Font\Siyamrupali.ttf');

  {$ENDIF}
  if AvroUpdateCheck = 'YES' then
    InternetCheck.Enabled := True
  else
    InternetCheck.Enabled := False;

  if (ShowOutputwarning <> 'NO') and (OutputIsBijoy = 'YES') then
  begin
    CheckCreateForm(TfrmEncodingWarning, frmEncodingWarning, 'frmEncodingWarning');
    frmEncodingWarning.ShowModal;
    RefreshSettings;
  end;

  Application.ProcessMessages;
  if ShowSplash = 'YES' then
  begin
    frmSplash := TfrmSplash.Create(Application);
    frmSplash.Show;
  end;

  if AvroXShowDashboardOnStart = 'YES' then
    OpenDashboard;

end;

procedure TAvroMainForm1.ManageAutoCorrectentries1Click(Sender: TObject);
begin
  CheckCreateForm(TfrmAutoCorrect, frmAutoCorrect, 'frmAutoCorrect');
  frmAutoCorrect.Show;
end;

procedure TAvroMainForm1.MenuFixedLayoutClick(Sender: TObject);
begin
  KeyLayout.CurrentKeyboardLayout := (Sender as TMenuItemExtended).Value;
end;

procedure TAvroMainForm1.Moredocumentsontheweb1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=12');
end;

procedure TAvroMainForm1.ogglekeyboardmode2Click(Sender: TObject);
begin
  KeyLayout.ToggleMode;
end;

{ =============================================================================== }

procedure TAvroMainForm1.OmicronLabonTwitter1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=40');
end;

{ =============================================================================== }

procedure TAvroMainForm1.OpenHelpFile(const HelpID: Integer);
begin
  case HelpID of
    23:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Before You Start.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Before You Start.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    24:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Overview.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Overview.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    25:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Customizing Avro Keyboard.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Customizing Avro Keyboard.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    26:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Bangla Typing with Avro Phonetic.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Bangla Typing with Avro Phonetic.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    27:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Bangla Typing with Fixed Keyboard Layouts.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Bangla Typing with Fixed Keyboard Layouts.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    29:
      if FileExists(ExtractFilePath(Application.ExeName) + 'faq.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'faq.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));

    35:
      if FileExists(ExtractFilePath(Application.ExeName) + 'Editing Keyboard Layout.pdf') then
        Execute_Something(ExtractFilePath(Application.ExeName) + 'Editing Keyboard Layout.pdf')
      else
        Execute_Something('https://www.omicronlab.com/go.php?id=' + IntToStr(HelpID));
  end;
end;

procedure TAvroMainForm1.Options1Click(Sender: TObject);
begin
  CheckCreateForm(TfrmOptions, frmOptions, 'frmOptions');
  frmOptions.Show;
end;

procedure TAvroMainForm1.OTFBanglaFontscamewithAvroKeyboard1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'open_type_font_list.htm');
end;

procedure TAvroMainForm1.OutputasANSIAreyousure1Click(Sender: TObject);
begin
  if ShowOutputwarning <> 'NO' then
  begin
    CheckCreateForm(TfrmEncodingWarning, frmEncodingWarning, 'frmEncodingWarning');
    frmEncodingWarning.Show;
  end
  else
    OutputIsBijoy := 'YES';

  RefreshSettings;
end;

procedure TAvroMainForm1.OutputasUnicodeRecommended1Click(Sender: TObject);
begin
  OutputIsBijoy := 'NO';
  RefreshSettings;
end;

procedure TAvroMainForm1.Overview1Click(Sender: TObject);
begin
  OpenHelpFile(24);
end;

{ =============================================================================== }

procedure TAvroMainForm1.PortableAvroKeyboardontheweb1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=22');
end;

{ =============================================================================== }

procedure TAvroMainForm1.RefreshSettings;
begin

  // Update Spell Checker Shortcut in Menu
  Spellcheck1.ShortCut := TextToShortcut('Ctrl+' + SpellerLauncherKey);
  Spellcheck2.ShortCut := TextToShortcut('Ctrl+' + SpellerLauncherKey);
  Spellcheck3.ShortCut := TextToShortcut('Ctrl+' + SpellerLauncherKey);

  if VowelFormating = 'NO' then
  begin
    AutomaticVowelFormatingInModernTypingStyle1.Checked := False;
    AutomaticVowelFormatingInModernTypingStyle2.Checked := False;
  end
  else
  begin
    AutomaticVowelFormatingInModernTypingStyle1.Checked := True;
    AutomaticVowelFormatingInModernTypingStyle2.Checked := True;
  end;

  if OldStyleReph = 'NO' then
  begin
    EnableOldStyleRephInModernTypingStyle1.Checked := False;
    EnableOldStyleRephInModernTypingStyle2.Checked := False;
  end
  else
  begin
    EnableOldStyleRephInModernTypingStyle1.Checked := True;
    EnableOldStyleRephInModernTypingStyle2.Checked := True;
  end;

  if NumPadBangla = 'NO' then
  begin
    EnableBanglainNumberPadInFixedkeyboardLayouts1.Checked := False;
    EnableBanglainNumberPadInFixedkeyboardLayouts2.Checked := False;
  end
  else
  begin
    EnableBanglainNumberPadInFixedkeyboardLayouts1.Checked := True;
    EnableBanglainNumberPadInFixedkeyboardLayouts2.Checked := True;
  end;

  if ShowPrevWindow = 'YES' then
  begin
    ShowPreviewWindow1.Checked := True;
    ShowPreviewWindow2.Checked := True;

    Dictionarymodeisdefault1.Enabled := True;
    Dictionarymodeisdefault2.Enabled := True;
    Charactermodeisdefault1.Enabled := True;
    Charactermodeisdefault2.Enabled := True;
    Classicphoneticnohint1.Enabled := True;
    Classicphoneticnohint2.Enabled := True;
    UseTabforBrowsingSuggestions1.Enabled := True;
    UseTabforbrowsingsuggestions2.Enabled := True;
    Remembermychoiceamongsuggestions1.Enabled := True;
    Remembermychoiceamongsuggestions2.Enabled := True;
  end
  else
  begin
    ShowPreviewWindow1.Checked := False;
    ShowPreviewWindow2.Checked := False;

    Dictionarymodeisdefault1.Enabled := False;
    Dictionarymodeisdefault2.Enabled := False;
    Charactermodeisdefault1.Enabled := False;
    Charactermodeisdefault2.Enabled := False;
    Classicphoneticnohint1.Enabled := False;
    Classicphoneticnohint2.Enabled := False;
    UseTabforBrowsingSuggestions1.Enabled := False;
    UseTabforbrowsingsuggestions2.Enabled := False;
    Remembermychoiceamongsuggestions1.Enabled := False;
    Remembermychoiceamongsuggestions2.Enabled := False;
  end;

  if Lowercase(MyCurrentLayout) = 'avrophonetic*' then
  begin
    UseModernStyleTyping1.Enabled := False;
    UseModernStyleTyping2.Enabled := False;
    UseOldStyleTyping1.Enabled := False;
    UseOldStyleTyping2.Enabled := False;
    EnableOldStyleRephInModernTypingStyle1.Enabled := False;
    EnableOldStyleRephInModernTypingStyle2.Enabled := False;
    AutomaticVowelFormatingInModernTypingStyle1.Enabled := False;
    AutomaticVowelFormatingInModernTypingStyle2.Enabled := False;
    AutomaticallyfixChandrapositionInModernTypingStyle1.Enabled := False;
    AutomaticallyfixChandrapositionInModernTypingStyle2.Enabled := False;
    EnableBanglainNumberPadInFixedkeyboardLayouts1.Enabled := False;
    EnableBanglainNumberPadInFixedkeyboardLayouts2.Enabled := False;

    ShowPreviewWindow1.Enabled := True;
    ShowPreviewWindow2.Enabled := True;
    Dictionarymodeisdefault1.Enabled := True;
    Dictionarymodeisdefault2.Enabled := True;
    Charactermodeisdefault1.Enabled := True;
    Charactermodeisdefault2.Enabled := True;
    Classicphoneticnohint1.Enabled := True;
    Classicphoneticnohint2.Enabled := True;
    UseTabforBrowsingSuggestions1.Enabled := True;
    UseTabforbrowsingsuggestions2.Enabled := True;
    Remembermychoiceamongsuggestions1.Enabled := True;
    Remembermychoiceamongsuggestions2.Enabled := True;
    UseVerticalLinePipekeytotypeDot1.Enabled := True;
    UseVerticalLinePipekeytotypeDot2.Enabled := True;
    TypeJoNuktawithShiftJ1.Enabled := True;
    TypeJoNuktawithShiftJ2.Enabled := True;

    EnableAutoCorrect1.Enabled := True;
    EnableAutoCorrect2.Enabled := True;
    ManageAutoCorrectentries1.Enabled := True;
    ManageAutoCorrectentries2.Enabled := True;

    if ShowPrevWindow = 'NO' then
      UnloadWordDatabase
    else
    begin
      if PhoneticMode = 'ONLYCHAR' then
        UnloadWordDatabase
      else
        LoadWordDatabase;
    end;
  end
  else
  begin
    UseModernStyleTyping1.Enabled := True;
    UseModernStyleTyping2.Enabled := True;
    UseOldStyleTyping1.Enabled := True;
    UseOldStyleTyping2.Enabled := True;

    if FullOldStyleTyping = 'NO' then
    begin
      UseOldStyleTyping1.Checked := False;
      UseOldStyleTyping2.Checked := False;
      UseModernStyleTyping1.Checked := True;
      UseModernStyleTyping2.Checked := True;
      EnableOldStyleRephInModernTypingStyle1.Enabled := True;
      EnableOldStyleRephInModernTypingStyle2.Enabled := True;
      AutomaticVowelFormatingInModernTypingStyle1.Enabled := True;
      AutomaticVowelFormatingInModernTypingStyle2.Enabled := True;
      AutomaticallyfixChandrapositionInModernTypingStyle1.Enabled := True;
      AutomaticallyfixChandrapositionInModernTypingStyle2.Enabled := True;
    end
    else
    begin
      UseOldStyleTyping1.Checked := True;
      UseOldStyleTyping2.Checked := True;
      UseModernStyleTyping1.Checked := False;
      UseModernStyleTyping2.Checked := False;
      EnableOldStyleRephInModernTypingStyle1.Enabled := False;
      EnableOldStyleRephInModernTypingStyle2.Enabled := False;
      AutomaticVowelFormatingInModernTypingStyle1.Enabled := False;
      AutomaticVowelFormatingInModernTypingStyle2.Enabled := False;
      AutomaticallyfixChandrapositionInModernTypingStyle1.Enabled := False;
      AutomaticallyfixChandrapositionInModernTypingStyle2.Enabled := False;
    end;

    EnableBanglainNumberPadInFixedkeyboardLayouts1.Enabled := True;
    EnableBanglainNumberPadInFixedkeyboardLayouts2.Enabled := True;

    ShowPreviewWindow1.Enabled := False;
    ShowPreviewWindow2.Enabled := False;
    Dictionarymodeisdefault1.Enabled := False;
    Dictionarymodeisdefault2.Enabled := False;
    Charactermodeisdefault1.Enabled := False;
    Charactermodeisdefault2.Enabled := False;
    Classicphoneticnohint1.Enabled := False;
    Classicphoneticnohint2.Enabled := False;
    UseTabforBrowsingSuggestions1.Enabled := False;
    UseTabforbrowsingsuggestions2.Enabled := False;
    Remembermychoiceamongsuggestions1.Enabled := False;
    Remembermychoiceamongsuggestions2.Enabled := False;
    UseVerticalLinePipekeytotypeDot1.Enabled := False;
    UseVerticalLinePipekeytotypeDot2.Enabled := False;
    TypeJoNuktawithShiftJ1.Enabled := False;
    TypeJoNuktawithShiftJ2.Enabled := False;

    EnableAutoCorrect1.Enabled := False;
    EnableAutoCorrect2.Enabled := False;
    ManageAutoCorrectentries1.Enabled := False;
    ManageAutoCorrectentries2.Enabled := False;

    UnloadWordDatabase;
  end;

  if PhoneticMode = 'DICT' then
  begin
    Dictionarymodeisdefault1.Checked := True;
    Dictionarymodeisdefault2.Checked := True;
    Charactermodeisdefault1.Checked := False;
    Charactermodeisdefault2.Checked := False;
    Classicphoneticnohint1.Checked := False;
    Classicphoneticnohint2.Checked := False;
  end
  else if PhoneticMode = 'CHAR' then
  begin
    Dictionarymodeisdefault1.Checked := False;
    Dictionarymodeisdefault2.Checked := False;
    Charactermodeisdefault1.Checked := True;
    Charactermodeisdefault2.Checked := True;
    Classicphoneticnohint1.Checked := False;
    Classicphoneticnohint2.Checked := False;
  end
  else if PhoneticMode = 'ONLYCHAR' then
  begin
    Dictionarymodeisdefault1.Checked := False;
    Dictionarymodeisdefault2.Checked := False;
    Charactermodeisdefault1.Checked := False;
    Charactermodeisdefault2.Checked := False;
    Classicphoneticnohint1.Checked := True;
    Classicphoneticnohint2.Checked := True;
  end;

  if SaveCandidate = 'YES' then
  begin
    Remembermychoiceamongsuggestions1.Checked := True;
    Remembermychoiceamongsuggestions2.Checked := True;
  end
  else
  begin
    Remembermychoiceamongsuggestions1.Checked := False;
    Remembermychoiceamongsuggestions2.Checked := False;
  end;

  if TabBrowsing = 'YES' then
  begin
    UseTabforBrowsingSuggestions1.Checked := True;
    UseTabforbrowsingsuggestions2.Checked := True;
  end
  else
  begin
    UseTabforBrowsingSuggestions1.Checked := False;
    UseTabforbrowsingsuggestions2.Checked := False;
  end;

  if PipeToDot = 'YES' then
  begin
    UseVerticalLinePipekeytotypeDot1.Checked := True;
    UseVerticalLinePipekeytotypeDot2.Checked := True;
  end
  else
  begin
    UseVerticalLinePipekeytotypeDot1.Checked := False;
    UseVerticalLinePipekeytotypeDot2.Checked := False;
  end;

  if EnableJoNukta = 'YES' then
  begin
    TypeJoNuktawithShiftJ1.Checked := True;
    TypeJoNuktawithShiftJ2.Checked := True;
  end
  else
  begin
    TypeJoNuktawithShiftJ1.Checked := False;
    TypeJoNuktawithShiftJ2.Checked := False;
  end;

  if AutomaticallyFixChandra = 'NO' then
  begin
    AutomaticallyfixChandrapositionInModernTypingStyle1.Checked := False;
    AutomaticallyfixChandrapositionInModernTypingStyle2.Checked := False;
  end
  else
  begin
    AutomaticallyfixChandrapositionInModernTypingStyle1.Checked := True;
    AutomaticallyfixChandrapositionInModernTypingStyle2.Checked := True;
  end;

  if IsFormLoaded('LayoutViewer') then
    LayoutViewer.SetMyZOrder;

  if PhoneticAutoCorrect = 'YES' then
  begin
    EnableAutoCorrect1.Checked := True;
    EnableAutoCorrect2.Checked := True;
    KeyLayout.AutoCorrectEnabled := True;
  end
  else
  begin
    EnableAutoCorrect1.Checked := False;
    EnableAutoCorrect2.Checked := False;
    KeyLayout.AutoCorrectEnabled := False;
  end;

  Topbar.ApplySkin;
  Topbar.LayoutVoiceButton;
  Topbar.InitHints;

  if TopBarTransparent = 'YES' then
    Topbar.TransparencyTimer.Enabled := True
  else
    Topbar.TransparencyTimer.Enabled := False;

  if AvroUpdateCheck = 'YES' then
    InternetCheck.Enabled := True
  else
    InternetCheck.Enabled := False;

  if OutputIsBijoy = 'YES' then
  begin
    OutputasANSIAreyousure1.Checked := True;
    OutputasANSIAreyousure2.Checked := True;
    OutputasUnicodeRecommended1.Checked := False;
    OutputasUnicodeRecommended2.Checked := False;
  end
  else
  begin
    OutputasUnicodeRecommended1.Checked := True;
    OutputasUnicodeRecommended2.Checked := True;
    OutputasANSIAreyousure1.Checked := False;
    OutputasANSIAreyousure2.Checked := False;
  end;

  SaveUISettings;

  if IsFormLoaded('frmAvroXMain') and Assigned(frmAvroXMain) then
    frmAvroXMain.RefreshFromAppState;

end;

procedure TAvroMainForm1.Remembermychoiceamongsuggestions1Click(Sender: TObject);
begin
  if SaveCandidate = 'YES' then
    SaveCandidate := 'NO'
  else
    SaveCandidate := 'YES';

  RefreshSettings;
end;

procedure TAvroMainForm1.HandleThemes;
begin
  AvroTheme.NotifySystemThemeChanged;
end;

procedure TAvroMainForm1.InjectAvroXMenuItems;
  procedure AddPair(Menu: TPopupMenu);
  var
    MiDash, MiVoice, MiSep: TMenuItem;
  begin
    if Menu = nil then
      Exit;
    MiDash := TMenuItem.Create(Menu);
    MiDash.Caption := 'Open Avro X Dashboard...';
    MiDash.OnClick := OpenDashboardClick;

    MiVoice := TMenuItem.Create(Menu);
    MiVoice.Caption := 'Voice Typing...';
    MiVoice.OnClick := OpenVoiceTypingClick;

    MiSep := TMenuItem.Create(Menu);
    MiSep.Caption := '-';

    Menu.Items.Insert(0, MiSep);
    Menu.Items.Insert(0, MiVoice);
    Menu.Items.Insert(0, MiDash);
  end;
begin
  AddPair(Popup_Tray);
end;

procedure TAvroMainForm1.OpenDashboard;
begin
  OpenDashboardPage(0);
end;

procedure TAvroMainForm1.OpenDashboardPage(const PageIndex: Integer);
begin
  CheckCreateForm(TfrmAvroXMain, frmAvroXMain, 'frmAvroXMain');
  frmAvroXMain.OpenPage(PageIndex);
  frmAvroXMain.Show;
  ForceForegroundWindow(frmAvroXMain.Handle);
end;

procedure TAvroMainForm1.OpenDashboardClick(Sender: TObject);
begin
  OpenDashboard;
end;

procedure TAvroMainForm1.OpenVoiceTyping;
begin
  FDirectDictationActive := False;
  CheckCreateForm(TfrmVoicePanel, frmVoicePanel, 'frmVoicePanel');
  frmVoicePanel.PrepareForTargetWindow;
  frmVoicePanel.Show;
end;

procedure TAvroMainForm1.ToggleDirectVoiceDictation;
var
  Kind: TVoiceProviderKind;
  Lang: TVoiceLanguage;
  Detail: string;
begin
  if FDirectDictationActive or (VoiceManager.State in [vssListening, vssProcessing]) then
  begin
    FDirectDictationActive := False;
    if VoiceManager.State = vssListening then
      VoiceManager.StopListening
    else
      VoiceManager.CancelListening;
    if Assigned(TopBar) then
      TopBar.InvalidateVoiceButton;
    Exit;
  end;

  Kind := SettingToProviderKind(VoicePrimaryProvider);
  Lang := CodeToVoiceLanguage(VoiceLanguage);

  if (Kind = vpkBrowser) and (UpperCase(VoiceCloudNoticeAccepted) <> 'YES') then
  begin
    if Application.MessageBox(
      'Voice Typing uses your browser speech service (Chrome/Edge) for recognition while active.' + #13#10 +
      'No audio is stored when stopped. Start listening?',
      'Avro X - Voice Privacy Notice',
      MB_YESNO or MB_ICONINFORMATION or MB_TOPMOST) <> IDYES then
      Exit;
    VoiceCloudNoticeAccepted := 'YES';
    SaveSettings;
  end;

  if not VoiceManager.CheckProviderAvailability(Kind, Lang, Detail) then
  begin
    Application.MessageBox(PChar(Detail), 'Avro X Voice Typing', MB_OK or MB_ICONWARNING or MB_TOPMOST);
    Exit;
  end;

  ClearInsertionQueue;
  VoiceManager.CaptureTargetWindow([TopBar.Handle, Self.Handle]);
  FDirectCommittedRaw := '';
  FDirectInsertedAny := False;
  FDirectLastPunctuated := False;
  FDirectLastWasBangla := CodeToVoiceLanguage(VoiceLanguage) = vlBanglaBD;
  FDirectLastTargetWnd := VoiceManager.TargetWindow;
  FDirectDictationActive := True;

  VoiceManager.OnUIState := HandleDirectVoiceState;
  VoiceManager.OnUITranscript := HandleDirectVoiceTranscript;
  VoiceManager.OnUIError := HandleDirectVoiceError;
  VoiceManager.OnUILevel := nil;

  if not VoiceManager.StartListening(Kind, Lang) then
    FDirectDictationActive := False;

  if Assigned(TopBar) then
    TopBar.InvalidateVoiceButton;
end;

procedure TAvroMainForm1.HandleDirectVoiceState(const State: TVoiceSessionState; const StatusMsg: string);
var
  TrailPunc: string;
begin
  if State = vssListening then
  begin
    if (VoiceManager.TargetWindow <> 0) and IsWindow(VoiceManager.TargetWindow) and
       (GetForegroundWindow <> VoiceManager.TargetWindow) then
      ForceForegroundWindow(VoiceManager.TargetWindow);
  end
  else if State in [vssIdle, vssSuccess, vssError] then
  begin
    if (State = vssSuccess) and FDirectDictationActive and FDirectInsertedAny and
       (UpperCase(VoiceAutoPunctuation) <> 'NO') and (not FDirectLastPunctuated) then
    begin
      if FDirectLastWasBangla then
        TrailPunc := #$0964
      else
        TrailPunc := '.';
      if (FDirectLastTargetWnd <> 0) and IsWindow(FDirectLastTargetWnd) then
        EnqueueTextInsertion(FDirectLastTargetWnd, TrailPunc, HandleDirectInsertError);
      FDirectLastPunctuated := True;
    end;
    FDirectDictationActive := False;
  end;

  if Assigned(TopBar) then
    TopBar.InvalidateVoiceButton;
end;

procedure TAvroMainForm1.HandleDirectInsertError(const ErrMsg: string);
begin
  HandleDirectVoiceError('insert_failed', ErrMsg, 'Click inside the target editor and try again.');
end;

procedure TAvroMainForm1.HandleDirectVoiceTranscript(const Text: string; const IsFinal: Boolean);
var
  CleanCurr, BasePrev, DeltaRaw, NewTail, ToSend, TitleStr: string;
  Fg, DestWnd: HWND;
  Buf: array[0..255] of Char;
  Pid: DWORD;
  HasExactDelta: Boolean;
  I, MaxLen, CommonIdx, LastSpace: Integer;
  LastCh: WideChar;
begin
  if (not FDirectDictationActive) or (not IsFinal) then
    Exit;

  CleanCurr := CleanLiveVoiceSegment(Text);
  if CleanCurr = '' then
    Exit;

  if VoiceManager.ActiveKind = vpkBrowser then
  begin
    DeltaRaw := '';
    HasExactDelta := VoiceManager.ConsumeDirectDelta(DeltaRaw);
    if HasExactDelta and (Trim(DeltaRaw) <> '') then
    begin
      // Clean spacing & Unicode safely without adding premature Dari mid-sentence
      NewTail := CleanLiveVoiceSegment(DeltaRaw);
      FDirectCommittedRaw := CleanCurr;
    end
    else
    begin
      if SameStr(CleanCurr, FDirectCommittedRaw) then
        Exit;

      BasePrev := FDirectCommittedRaw;
      while (BasePrev <> '') and
        (CharInSet(BasePrev[Length(BasePrev)], [' ', '.', ',', '!', '?', ';', ':']) or
         (BasePrev[Length(BasePrev)] = WideChar(#$0964))) do
        Delete(BasePrev, Length(BasePrev), 1);

      if (BasePrev <> '') and StartsText(BasePrev, CleanCurr) then
        NewTail := Trim(Copy(CleanCurr, Length(BasePrev) + 1, MaxInt))
      else if BasePrev = '' then
        NewTail := CleanCurr
      else
      begin
        // Word-boundary longest common prefix so Bangla combining clusters are never sliced
        MaxLen := Length(BasePrev);
        if Length(CleanCurr) < MaxLen then
          MaxLen := Length(CleanCurr);
        CommonIdx := 0;
        LastSpace := 0;
        for I := 1 to MaxLen do
        begin
          if BasePrev[I] <> CleanCurr[I] then
            Break;
          CommonIdx := I;
          if CleanCurr[I] = ' ' then
            LastSpace := I;
        end;
        if CommonIdx = Length(BasePrev) then
          NewTail := Trim(Copy(CleanCurr, CommonIdx + 1, MaxInt))
        else if LastSpace > 0 then
          NewTail := Trim(Copy(CleanCurr, LastSpace + 1, MaxInt))
        else if Length(CleanCurr) > Length(BasePrev) then
          NewTail := Trim(Copy(CleanCurr, CommonIdx + 1, MaxInt))
        else
          NewTail := '';
      end;

      while (NewTail <> '') and
        (CharInSet(NewTail[1], ['.', ',', '!', '?']) or
         (NewTail[1] = WideChar(#$0964))) do
        Delete(NewTail, 1, 1);
      NewTail := CleanLiveVoiceSegment(NewTail);

      FDirectCommittedRaw := CleanCurr;
    end;

    if NewTail = '' then
      Exit;
  end
  else
  begin
    NewTail := CleanCurr;
  end;

  if FDirectInsertedAny then
    ToSend := ' ' + NewTail
  else
    ToSend := NewTail;

  LastCh := NewTail[Length(NewTail)];
  FDirectLastPunctuated := CharInSet(LastCh, ['.', ',', '!', '?', ';', ':']) or (LastCh = WideChar(#$0964));
  FDirectLastWasBangla := (Ord(LastCh) >= $0980) and (Ord(LastCh) <= $09FF);

  DestWnd := VoiceManager.TargetWindow;
  Fg := GetForegroundWindow;
  if (Fg <> 0) and IsWindow(Fg) then
  begin
    Pid := 0;
    GetWindowThreadProcessId(Fg, @Pid);
    TitleStr := '';
    if GetWindowText(Fg, Buf, Length(Buf)) > 0 then
      TitleStr := string(Buf);
    if (Pid <> GetCurrentProcessId) and
       (Pos('Avro X Voice', TitleStr) = 0) and
       (Pos('127.0.0.1', TitleStr) = 0) then
      DestWnd := Fg;
  end;

  FDirectLastTargetWnd := DestWnd;
  EnqueueTextInsertion(DestWnd, ToSend, HandleDirectInsertError);
  FDirectInsertedAny := True;
end;

procedure TAvroMainForm1.HandleDirectVoiceError(const Code, Msg, Guidance: string);
begin
  FDirectDictationActive := False;
  if Assigned(TopBar) then
    TopBar.InvalidateVoiceButton;
  if Code <> 'aborted' then
    Application.MessageBox(PChar(Msg + #13#10#13#10 + Guidance), 'Avro X Voice Typing',
      MB_OK or MB_ICONWARNING or MB_TOPMOST);
end;

procedure TAvroMainForm1.OpenVoiceTypingClick(Sender: TObject);
begin
  OpenVoiceTyping;
end;

procedure TAvroMainForm1.RestoreAvroTopBar1Click(Sender: TObject);
begin
  RestoreFromTray;
end;

procedure TAvroMainForm1.RestoreFromTray;
begin
  if Topbar.Visible = False then
  begin

    if KeyLayout.KeyboardMode = bangla then
      Topbar.SetButtonModeState(State2)
    else if KeyLayout.KeyboardMode = SysDefault then
      Topbar.SetButtonModeState(State1);

    Tray.Visible := False;
    { Setasmainform(TopBar); }{ Required to maintain Topbar's Topmost behaviour }
    SaveUISettings;
    Topbar.Visible := True;
    // SetForegroundWindow(TopBar.Handle);

  end;
end;

{ =============================================================================== }

procedure TAvroMainForm1.Showactivekeyboardlayout1Click(Sender: TObject);
begin
  CheckCreateForm(TLayoutViewer, LayoutViewer, 'LayoutViewer');
  LayoutViewer.Show;
end;

procedure TAvroMainForm1.ShowOnTray;
var
  ICN: TIcon;
begin
  ICN := TIcon.Create;
  if KeyLayout.KeyboardMode = bangla then
  begin
    if IsWin2000 = True then
      ImageList1.GetIcon(14, ICN)
    else
      ImageList1.GetIcon(20, ICN);

    Tray.Hint := 'Avro Keyboard.' + #13 + 'Running Bangla Keyboard Mode.' + #13 + 'Press ' + ModeSwitchKey + ' to switch to System default.';
  end
  else if KeyLayout.KeyboardMode = SysDefault then
  begin
    if IsWin2000 = True then
      ImageList1.GetIcon(19, ICN)
    else
      ImageList1.GetIcon(21, ICN);

    Tray.Hint := 'Avro Keyboard.' + #13 + 'Running System default Keyboard Mode.' + #13 + 'Press ' + ModeSwitchKey + ' to switch to Bangla.';
  end;

  Tray.Icon.Assign(Application.Icon);
  ICN.Free;
  Tray.Visible := True;

  if StrToInt(TrayHintShowTimes) < NumberOfVisibleHints then
  begin
    Tray.BalloonHint := 'Avro Keyboard is running here.';
    Tray.BalloonTimeout := 5000;
    Tray.BalloonTitle := 'Avro Keyboard';
    Tray.ShowBalloonHint;
    TrayHintShowTimes := IntToStr(StrToInt(TrayHintShowTimes) + 1);
  end;

  SaveUISettings;
end;

procedure TAvroMainForm1.ShowPreviewWindow1Click(Sender: TObject);
begin
  if ShowPrevWindow = 'YES' then
    ShowPrevWindow := 'NO'
  else
    ShowPrevWindow := 'YES';

  RefreshSettings;
end;

procedure TAvroMainForm1.Spellcheck1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'Avro Spell checker.exe');
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleAutoCorrect;
begin
  if PhoneticAutoCorrect = 'YES' then
    PhoneticAutoCorrect := 'NO'
  else
    PhoneticAutoCorrect := 'YES';
  RefreshSettings;
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleFixChandra;
begin
  if AutomaticallyFixChandra = 'YES' then
    AutomaticallyFixChandra := 'NO'
  else
    AutomaticallyFixChandra := 'YES';
  RefreshSettings;
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleMode;
begin
  KeyLayout.ToggleMode;
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleNumPadBangla;
begin
  if NumPadBangla = 'YES' then
    NumPadBangla := 'NO'
  else
    NumPadBangla := 'YES';
  RefreshSettings;
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleOldStyleReph;
begin
  if OldStyleReph = 'YES' then
    OldStyleReph := 'NO'
  else
    OldStyleReph := 'YES';
  RefreshSettings;
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleOutputEncoding;
begin
  if OutputIsBijoy = 'YES' then
    OutputasUnicodeRecommended1Click(nil)
  else
    OutputasANSIAreyousure1Click(nil);
end;

{ =============================================================================== }

procedure TAvroMainForm1.ToggleVowelFormat;
begin
  if VowelFormating = 'YES' then
    VowelFormating := 'NO'
  else
    VowelFormating := 'YES';
  RefreshSettings;
end;

{ =============================================================================== }

procedure TAvroMainForm1.TopBarDocToTop;
begin
  Topbar.Top := 0;
  if (Topbar.Left + Topbar.Width > Screen.Width) or (Topbar.Left < 0) then
    Topbar.Left := Screen.Width - Topbar.Width - 250;
end;

{ =============================================================================== }

function TAvroMainForm1.TransferKeyDown(const KeyCode: Integer; var Block: Boolean): string;
begin
  Result := KeyLayout.ProcessVKeyDown(KeyCode, Block);
end;

{ =============================================================================== }

procedure TAvroMainForm1.TransferKeyUp(const KeyCode: Integer; var Block: Boolean);
begin
  KeyLayout.ProcessVKeyUP(KeyCode, Block);
end;

procedure TAvroMainForm1.TrayClick(Sender: TObject);
begin
  KeyLayout.ToggleMode;
end;

procedure TAvroMainForm1.TrayDblClick(Sender: TObject);
begin
  KeyLayout.ToggleMode;
  RestoreFromTray;
end;

procedure TAvroMainForm1.TrimAppMemorySize;
var
  MainHandle: THandle;
begin
  try
    MainHandle := OpenProcess(PROCESS_ALL_ACCESS, False, GetCurrentProcessID);
    SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF);
    CloseHandle(MainHandle);
  except
  end;
  Application.ProcessMessages;
end;

procedure TAvroMainForm1.TypeJoNuktawithShiftJ1Click(Sender: TObject);
begin
  if EnableJoNukta = 'YES' then
    EnableJoNukta := 'NO'
  else
    EnableJoNukta := 'YES';
  RefreshSettings;
end;

procedure TAvroMainForm1.UnicodetoBijoytextconverter1Click(Sender: TObject);
begin
  Execute_Something(ExtractFilePath(Application.ExeName) + 'Unicode to Bijoy.exe');
end;

procedure TAvroMainForm1.UsefultoolsforBangla1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=15');
end;

procedure TAvroMainForm1.UseModernStyleTyping1Click(Sender: TObject);
begin
  ChangeTypingStyle('ModernStyle');
end;

procedure TAvroMainForm1.UseOldStyleTyping1Click(Sender: TObject);
begin
  ChangeTypingStyle('OldStyle');
end;

procedure TAvroMainForm1.UserForum1Click(Sender: TObject);
begin
  Execute_Something('https://github.com/mugli/Avro-Keyboard/issues');
end;

procedure TAvroMainForm1.UseTabforBrowsingSuggestions1Click(Sender: TObject);
begin
  if TabBrowsing = 'YES' then
    TabBrowsing := 'NO'
  else
    TabBrowsing := 'YES';
  RefreshSettings;
end;

procedure TAvroMainForm1.UseVerticalLinePipekeytotypeDot1Click(Sender: TObject);
begin
  if PipeToDot = 'YES' then
    PipeToDot := 'NO'
  else
    PipeToDot := 'YES';
  RefreshSettings;
end;

procedure TAvroMainForm1.WindowCheckTimer(Sender: TObject);
var
  WindoRecord: TWindowRecord;
  hforewnd:    HWND;
begin

  hforewnd := GetForegroundWindow;
  if hforewnd = 0 then
    exit;
  if IsWindow(hforewnd) = False then
    exit; { Experimental use }

  if IgnorableWindow(hforewnd) = True then
    exit;
  if hforewnd = LastWindow then
    exit;

  // window z-order has been changed
  // ==================================
  // Aggressive mode
  RemoveHook;
  Sethook;

  if Topbar.Visible = True then
    TOPMOST(Topbar.Handle);
  // ==================================

  if not WindowDict.TryGetValue(hforewnd, WindoRecord) then
  begin
    // This is a new window, make the keyboard mode English Keyboard
    // If DefaultKeyboardMode = 'SYSTEM' Then Begin
    { Highly experimental! }
    if KeyLayout.KeyboardMode <> SysDefault then
      KeyLayout.KeyboardMode := SysDefault;
    // End
    // Else Begin
    { Highly experimental! }
    // If KeyLayout.KeyboardMode <> bangla Then
    // KeyLayout.KeyboardMode := bangla;
    // End;
  end
  else
  begin
    { This window is already being tracked, change keyboard mode
      to the lastly recorded one }
    if (WindoRecord.Mode = 'B') and (KeyLayout.KeyboardMode = SysDefault) then
      KeyLayout.KeyboardMode := bangla;
    if (WindoRecord.Mode = 'S') and (KeyLayout.KeyboardMode = bangla) then
      KeyLayout.KeyboardMode := SysDefault;
  end;
  // A new window came to the top, we must reset dead key now
  KeyLayout.ResetDeadKey;
  LastWindow := hforewnd;

end;

procedure TAvroMainForm1.WMCopyData(var Msg: TWMCopyData);
var
  cmd: string;
begin
  cmd := PChar(Msg.CopyDataStruct.lpData);
  cmd := Lowercase(cmd);

  if cmd = 'refresh_layout' then
  begin
    FreeAndNil(KeyboardLayouts);
    LoadKeyboardLayoutNames;
    Initmenu;

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'toggle' then
  begin
    KeyLayout.ToggleMode;

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'bn' then
  begin
    KeyLayout.BanglaMode;

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'sys' then
  begin
    KeyLayout.SysMode;

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'minimize' then
  begin
    Jumptosystemtray1Click(nil);

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'restore' then
  begin
    RestoreFromTray;
    Topbar.AlphaBlendValue := 255;

    // Send something back
    Msg.Result := 21;
  end;

  if cmd = 'dashboard' then
  begin
    OpenDashboard;
    Msg.Result := 21;
  end;

  if cmd = 'voice' then
  begin
    OpenVoiceTyping;
    Msg.Result := 21;
  end;

end;

procedure TAvroMainForm1.wwwOmicronLabcom1Click(Sender: TObject);
begin
  Execute_Something('https://www.omicronlab.com/go.php?id=2');
end;

{ =============================================================================== }

end.
