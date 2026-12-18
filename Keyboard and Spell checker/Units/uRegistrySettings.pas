{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
{ COMPLETE TRANSFERING! }

unit uRegistrySettings;

interface

uses
  Classes,
  Sysutils,
  clsRegistry_XMLSetting,
  uWindowHandlers,
  Windows,
  Forms,
  StrUtils;

const
  NumberOfVisibleHints: Integer = 2;

var
  DontShowComplexLNotification: string;
  DontShowStartupWizard:        string;

  // General settings
  StartWithWindows: string;
  ShowSplash:       string;
  DefaultUIMode:    string;
  LastUIMode:       string;
  TopBarPosX:       string;
  TopBarXButton:    string;

  // Inteface Settings
  TopBarTransparent:       string;
  TopBarTransparencyLevel: string;
  InterfaceSkin:           string;
  TrayHintShowTimes:       string;
  TopHintShowTimes:        string;

  // Webbuddy Options
  AvroUpdateCheck:     string;
  AvroUpdateLastCheck: TDateTime;

  // Hotkey settings
  ModeSwitchKey:       string;
  ToggleOutputModeKey: string;
  SpellerLauncherKey:  string;

  // Avro Mouse Settings
  AvroMousePosX:             string;
  AvroMousePosY:             string;

  // Avro Phonetic Settings
  PhoneticAutoCorrect:  string;
  ShowPrevWindow:       string;
  FollowCaretByDefault: string;
  PhoneticMode:         string;
  SaveCandidate:        string;
  AddToPhoneticDict:    string;
  TabBrowsing:          string;
  PipeToDot:            string;
  EnableJoNukta:        string;

  // Fixed Layout Settings
  DefaultLayout:           string; // NOT A Fixed Layout SETTING!
  OldStyleReph:            string;
  VowelFormating:          string;
  NumPadBangla:            string;
  FullOldStyleTyping:      string;
  AutomaticallyFixChandra: string;

  // Keyboard Layout Viewer Settings
  ShowLayoutOnTop:     string;
  SavePosLayoutViewer: string;
  LayoutViewerPosX:    string;
  LayoutViewerPosY:    string;
  LayoutViewerSize:    string;

  // Global Output settings
  OutputIsBijoy:     string;
  ShowOutputwarning: string;

  // Avro X Appearance & Shell Settings
  AvroXThemeMode:            string;
  AvroXAccentColor:          string;
  AvroXGradientStart:        string;
  AvroXGradientEnd:          string;
  AvroXWindowEffect:         string;
  AvroXCornerRadius:         string;
  AvroXGlassTransparency:    string;
  AvroXGlassOpacity:         string;
  AvroXReducedMotion:        string;
  AvroXUIDensity:            string;
  AvroXFontScale:            string;
  AvroXShowDashboardOnStart: string;
  TopBarVoiceIcon:           string;

  // Avro X Voice Typing Settings
  VoiceEnabled:             string;
  VoicePrimaryProvider:     string; // BROWSER | WINDOWS_SAPI | WHISPER_CPP
  VoiceLanguage:            string; // bn-BD | en-US
  VoiceAutoPunctuation:     string;
  VoiceBrowserChoice:       string; // AUTO | CHROME | EDGE
  VoiceCloudNoticeAccepted: string;
  VoiceLauncherKey:         string; // CTRL+SHIFT+V | CTRL+F8 | CTRL+F9 | CTRL+F10 | NONE
  VoiceWhisperExePath:      string;
  VoiceWhisperModelPath:    string;

procedure SaveUISettings;
procedure LoadSettings;
procedure ValidateSettings;
procedure SaveSettings;

procedure LoadSettingsFromFile;
procedure SaveSettingsInXML;

procedure LoadSettingsFromRegistry;
procedure SaveSettingsInRegistry;

implementation

uses
  uForm1,
  uTopBar,
  WindowsVersion;

{ =============================================================================== }

procedure LoadSettingsFromFile;
var
  Reg: TMyRegistry;
  XML: TXMLSetting;
begin
  Reg := TMyRegistry.create;
  Reg.RootKey := HKEY_CURRENT_USER;

  if Reg.OpenKey('Control Panel\Desktop', True) = True then
  begin
    Reg.WriteInteger('LowLevelHooksTimeout', 5000);
  end;

  Reg.Free;

  XML := TXMLSetting.create;
  XML.LoadXMLData;

  DontShowComplexLNotification := UpperCase(XML.GetValue('DontShowComplexLNotification', 'NO'));
  DontShowStartupWizard := UpperCase(XML.GetValue('DontShowStartupWizard', 'NO'));

  // General settings
  StartWithWindows := UpperCase(XML.GetValue('StartWithWindows', 'Yes'));
  DefaultUIMode := UpperCase(XML.GetValue('DefaultUIMode', 'LastUI'));
  ShowSplash := UpperCase(XML.GetValue('ShowSplash', 'YES'));
  LastUIMode := UpperCase(XML.GetValue('LastUIMode', 'Top Bar'));
  TopBarPosX := UpperCase(XML.GetValue('TopBarPosX', '1000000'));
  TopBarXButton := UpperCase(XML.GetValue('TopBarXButton', 'Show Menu'));
  TopBarTransparent := UpperCase(XML.GetValue('TopBarTransparent', 'Yes'));

  // Inteface Settings
  InterfaceSkin := XML.GetValue('InterfaceSkin', 'internalskin*');
  TopBarTransparencyLevel := XML.GetValue('TopBarTransparencyLevel', '80');
  TopBarTransparent := XML.GetValue('TopBarTransparent', 'YES');
  TrayHintShowTimes := XML.GetValue('TrayHintShowTimes', '0');
  TopHintShowTimes := XML.GetValue('TopHintShowTimes', '0');

  // Webbuddy Options
  AvroUpdateCheck := UpperCase(XML.GetValue('AvroUpdateCheck', 'Yes'));
  AvroUpdateLastCheck := XML.GetValue('AvroUpdateLastCheck', Now);

  // Hotkey settings
  ModeSwitchKey := UpperCase(XML.GetValue('ModeSwitchKey', 'F12'));
  ToggleOutputModeKey := UpperCase(XML.GetValue('ToggleOutputModeKey', 'F12'));
  SpellerLauncherKey := UpperCase(XML.GetValue('SpellerLauncherKey', 'F7'));

  // Avro Mouse Settings
  AvroMousePosX := UpperCase(XML.GetValue('AvroMousePosX', '0'));
  AvroMousePosY := UpperCase(XML.GetValue('AvroMousePosY', '0'));

  // Avro Phonetic Settings
  PhoneticAutoCorrect := UpperCase(XML.GetValue('PhoneticAutoCorrect', 'Yes'));
  ShowPrevWindow := UpperCase(XML.GetValue('ShowPrevWindow', 'Yes'));
  FollowCaretByDefault := UpperCase(XML.GetValue('FollowCaretByDefault', 'Yes'));
  PhoneticMode := UpperCase(XML.GetValue('PhoneticMode', 'CHAR'));
  SaveCandidate := UpperCase(XML.GetValue('SaveCandidate', 'YES'));
  AddToPhoneticDict := UpperCase(XML.GetValue('AddToPhoneticDict', 'YES'));
  TabBrowsing := UpperCase(XML.GetValue('TabBrowsing', 'YES'));
  PipeToDot := UpperCase(XML.GetValue('PipeToDot', 'YES'));
  EnableJoNukta := UpperCase(XML.GetValue('EnableJoNukta', 'NO'));

  // Tools Settings
  OldStyleReph := UpperCase(XML.GetValue('OldStyleReph', 'Yes'));
  VowelFormating := UpperCase(XML.GetValue('VowelFormating', 'Yes'));
  NumPadBangla := UpperCase(XML.GetValue('NumPadBangla', 'Yes'));
  FullOldStyleTyping := UpperCase(XML.GetValue('FullOldStyleTyping', 'No'));
  AutomaticallyFixChandra := UpperCase(XML.GetValue('AutomaticallyFixChandra', 'Yes'));

  // Keyboard Layout Viewer Settings
  DefaultLayout := XML.GetValue('DefaultLayout', 'avrophonetic*');
  ShowLayoutOnTop := UpperCase(XML.GetValue('ShowLayoutOnTop', 'Yes'));
  SavePosLayoutViewer := UpperCase(XML.GetValue('SavePosLayoutViewer', 'Yes'));
  LayoutViewerPosX := UpperCase(XML.GetValue('LayoutViewerPosX', '0'));
  LayoutViewerPosY := UpperCase(XML.GetValue('LayoutViewerPosY', '0'));
  LayoutViewerSize := UpperCase(XML.GetValue('LayoutViewerSize', '60%'));

  // Global Output settings
  OutputIsBijoy := UpperCase(XML.GetValue('OutputIsBijoy', 'No'));
  ShowOutputwarning := UpperCase(XML.GetValue('ShowOutputwarning', 'Yes'));

  // Avro X Appearance & Shell Settings
  AvroXThemeMode := UpperCase(XML.GetValue('AvroXThemeMode', 'ADAPTIVE'));
  AvroXAccentColor := XML.GetValue('AvroXAccentColor', '#0078D4');
  AvroXGradientStart := XML.GetValue('AvroXGradientStart', '#06B6D4');
  AvroXGradientEnd := XML.GetValue('AvroXGradientEnd', '#8B5CF6');
  AvroXWindowEffect := UpperCase(XML.GetValue('AvroXWindowEffect', 'AUTO'));
  AvroXCornerRadius := UpperCase(XML.GetValue('AvroXCornerRadius', 'ROUND'));
  AvroXGlassTransparency := UpperCase(XML.GetValue('AvroXGlassTransparency', 'YES'));
  AvroXGlassOpacity := XML.GetValue('AvroXGlassOpacity', '234');
  AvroXReducedMotion := UpperCase(XML.GetValue('AvroXReducedMotion', 'SYSTEM'));
  AvroXUIDensity := UpperCase(XML.GetValue('AvroXUIDensity', 'COMFORTABLE'));
  AvroXFontScale := XML.GetValue('AvroXFontScale', '100');
  AvroXShowDashboardOnStart := UpperCase(XML.GetValue('AvroXShowDashboardOnStart', 'YES'));
  TopBarVoiceIcon := UpperCase(XML.GetValue('TopBarVoiceIcon', 'YES'));

  // Avro X Voice Typing Settings
  VoiceEnabled := UpperCase(XML.GetValue('VoiceEnabled', 'YES'));
  VoicePrimaryProvider := UpperCase(XML.GetValue('VoicePrimaryProvider', 'BROWSER'));
  VoiceLanguage := XML.GetValue('VoiceLanguage', 'bn-BD');
  VoiceAutoPunctuation := UpperCase(XML.GetValue('VoiceAutoPunctuation', 'YES'));
  VoiceBrowserChoice := UpperCase(XML.GetValue('VoiceBrowserChoice', 'AUTO'));
  VoiceCloudNoticeAccepted := UpperCase(XML.GetValue('VoiceCloudNoticeAccepted', 'NO'));
  VoiceLauncherKey := UpperCase(XML.GetValue('VoiceLauncherKey', 'CTRL+SHIFT+V'));
  VoiceWhisperExePath := XML.GetValue('VoiceWhisperExePath', '');
  VoiceWhisperModelPath := XML.GetValue('VoiceWhisperModelPath', '');

  XML.Free;

end;

{ =============================================================================== }

procedure SaveSettingsInXML;
var
  XML: TXMLSetting;
begin
  XML := TXMLSetting.create;
  XML.CreateNewXMLData;

  XML.SetValue('DontShowComplexLNotification', DontShowComplexLNotification);
  XML.SetValue('DontShowStartupWizard', DontShowStartupWizard);

  // General settings
  XML.SetValue('StartWithWindows', StartWithWindows);
  XML.SetValue('ShowSplash', ShowSplash);
  XML.SetValue('DefaultUIMode', DefaultUIMode);
  XML.SetValue('LastUIMode', LastUIMode);
  XML.SetValue('TopBarPosX', TopBarPosX);
  XML.SetValue('TopBarXButton', TopBarXButton);
  XML.SetValue('TopBarTransparent', TopBarTransparent);

  // Inteface Settings
  XML.SetValue('InterfaceSkin', InterfaceSkin);
  XML.SetValue('TopBarTransparencyLevel', TopBarTransparencyLevel);
  XML.SetValue('TopBarTransparent', TopBarTransparent);
  XML.SetValue('TrayHintShowTimes', TrayHintShowTimes);
  XML.SetValue('TopHintShowTimes', TopHintShowTimes);

  // Webbuddy Options
  XML.SetValue('AvroUpdateCheck', AvroUpdateCheck);
  XML.SetValue('AvroUpdateLastCheck', AvroUpdateLastCheck);

  // Hotkey settings
  XML.SetValue('ModeSwitchKey', ModeSwitchKey);
  XML.SetValue('ToggleOutputModeKey', ToggleOutputModeKey);
  XML.SetValue('SpellerLauncherKey', SpellerLauncherKey);

  // Avro Mouse Settings
  XML.SetValue('AvroMousePosX', AvroMousePosX);
  XML.SetValue('AvroMousePosY', AvroMousePosY);
  // XML.SetValue('AvroMouseSavePos', AvroMouseSavePos);

  // Avro Phonetic Settings
  XML.SetValue('PhoneticAutoCorrect', PhoneticAutoCorrect);
  XML.SetValue('ShowPrevWindow', ShowPrevWindow);
  XML.SetValue('FollowCaretByDefault', FollowCaretByDefault);
  XML.SetValue('PhoneticMode', PhoneticMode);
  XML.SetValue('SaveCandidate', SaveCandidate);
  XML.SetValue('AddToPhoneticDict', AddToPhoneticDict);
  XML.SetValue('TabBrowsing', TabBrowsing);
  XML.SetValue('PipeToDot', PipeToDot);
  XML.SetValue('EnableJoNukta', EnableJoNukta);

  // Tools Settings
  XML.SetValue('OldStyleReph', OldStyleReph);
  XML.SetValue('VowelFormating', VowelFormating);
  XML.SetValue('NumPadBangla', NumPadBangla);
  XML.SetValue('AutomaticallyFixChandra', AutomaticallyFixChandra);
  XML.SetValue('FullOldStyleTyping', FullOldStyleTyping);

  // Keyboard Layout Viewer Settings
  XML.SetValue('DefaultLayout', DefaultLayout);
  XML.SetValue('ShowLayoutOnTop', ShowLayoutOnTop);
  XML.SetValue('SavePosLayoutViewer', SavePosLayoutViewer);
  XML.SetValue('LayoutViewerPosX', LayoutViewerPosX);
  XML.SetValue('LayoutViewerPosY', LayoutViewerPosY);
  XML.SetValue('LayoutViewerSize', LayoutViewerSize);

  // Global Output settings
  XML.SetValue('OutputIsBijoy', OutputIsBijoy);
  XML.SetValue('ShowOutputwarning', ShowOutputwarning);

  // Avro X Appearance & Shell Settings
  XML.SetValue('AvroXThemeMode', AvroXThemeMode);
  XML.SetValue('AvroXAccentColor', AvroXAccentColor);
  XML.SetValue('AvroXGradientStart', AvroXGradientStart);
  XML.SetValue('AvroXGradientEnd', AvroXGradientEnd);
  XML.SetValue('AvroXWindowEffect', AvroXWindowEffect);
  XML.SetValue('AvroXCornerRadius', AvroXCornerRadius);
  XML.SetValue('AvroXGlassTransparency', AvroXGlassTransparency);
  XML.SetValue('AvroXGlassOpacity', AvroXGlassOpacity);
  XML.SetValue('AvroXReducedMotion', AvroXReducedMotion);
  XML.SetValue('AvroXUIDensity', AvroXUIDensity);
  XML.SetValue('AvroXFontScale', AvroXFontScale);
  XML.SetValue('AvroXShowDashboardOnStart', AvroXShowDashboardOnStart);
  XML.SetValue('TopBarVoiceIcon', TopBarVoiceIcon);

  // Avro X Voice Typing Settings
  XML.SetValue('VoiceEnabled', VoiceEnabled);
  XML.SetValue('VoicePrimaryProvider', VoicePrimaryProvider);
  XML.SetValue('VoiceLanguage', VoiceLanguage);
  XML.SetValue('VoiceAutoPunctuation', VoiceAutoPunctuation);
  XML.SetValue('VoiceBrowserChoice', VoiceBrowserChoice);
  XML.SetValue('VoiceCloudNoticeAccepted', VoiceCloudNoticeAccepted);
  XML.SetValue('VoiceLauncherKey', VoiceLauncherKey);
  XML.SetValue('VoiceWhisperExePath', VoiceWhisperExePath);
  XML.SetValue('VoiceWhisperModelPath', VoiceWhisperModelPath);

  XML.SaveXMLData;
  XML.Free;

end;

{ =============================================================================== }

procedure LoadSettingsFromRegistry;
var
  Reg: TMyRegistry;
begin
  Reg := TMyRegistry.create;
  Reg.RootKey := HKEY_CURRENT_USER;

  if Reg.OpenKey('Control Panel\Desktop', True) = True then
  begin
    Reg.WriteInteger('LowLevelHooksTimeout', 5000);
  end;
  Reg.CloseKey;

  Reg.RootKey := HKEY_CURRENT_USER;
  if Reg.OpenKey('Software\OmicronLab\Avro Keyboard', True) = True then
  begin
    DontShowComplexLNotification := UpperCase(Reg.ReadStringDef('DontShowComplexLNotification', 'NO'));
    DontShowStartupWizard := UpperCase(Reg.ReadStringDef('DontShowStartupWizard', 'NO'));

    // General settings
    StartWithWindows := UpperCase(Reg.ReadStringDef('StartWithWindows', 'Yes'));
    ShowSplash := UpperCase(Reg.ReadStringDef('ShowSplash', 'Yes'));
    DefaultUIMode := UpperCase(Reg.ReadStringDef('DefaultUIMode', 'LastUI'));
    LastUIMode := UpperCase(Reg.ReadStringDef('LastUIMode', 'Top Bar'));
    TopBarPosX := UpperCase(Reg.ReadStringDef('TopBarPosX', '1000000'));
    TopBarXButton := UpperCase(Reg.ReadStringDef('TopBarXButton', 'Show Menu'));
    TopBarTransparent := UpperCase(Reg.ReadStringDef('TopBarTransparent', 'Yes'));
    AvroUpdateCheck := UpperCase(Reg.ReadStringDef('AvroUpdateCheck', 'Yes'));
    AvroUpdateLastCheck := Reg.ReadDateDef('AvroUpdateLastCheck', Now);

    // Inteface Settings
    InterfaceSkin := Reg.ReadStringDef('InterfaceSkin', 'internalskin*');
    TopBarTransparencyLevel := Reg.ReadStringDef('TopBarTransparencyLevel', '80');
    TopBarTransparent := Reg.ReadStringDef('TopBarTransparent', 'YES');
    TrayHintShowTimes := Reg.ReadStringDef('TrayHintShowTimes', '0');
    TopHintShowTimes := Reg.ReadStringDef('TopHintShowTimes', '0');

    // Hotkey settings
    ModeSwitchKey := UpperCase(Reg.ReadStringDef('ModeSwitchKey', 'F12'));
    ToggleOutputModeKey := UpperCase(Reg.ReadStringDef('ToggleOutputModeKey', 'F12'));
    SpellerLauncherKey := UpperCase(Reg.ReadStringDef('SpellerLauncherKey', 'F7'));

    // Avro Mouse Settings
    AvroMousePosX := UpperCase(Reg.ReadStringDef('AvroMousePosX', '0'));
    AvroMousePosY := UpperCase(Reg.ReadStringDef('AvroMousePosY', '0'));

    // Avro Phonetic Settings
    PhoneticAutoCorrect := UpperCase(Reg.ReadStringDef('PhoneticAutoCorrect', 'Yes'));
    ShowPrevWindow := UpperCase(Reg.ReadStringDef('ShowPrevWindow', 'Yes'));
    FollowCaretByDefault := UpperCase(Reg.ReadStringDef('FollowCaretByDefault', 'Yes'));
    PhoneticMode := UpperCase(Reg.ReadStringDef('PhoneticMode', 'CHAR'));
    SaveCandidate := UpperCase(Reg.ReadStringDef('SaveCandidate', 'YES'));
    AddToPhoneticDict := UpperCase(Reg.ReadStringDef('AddToPhoneticDict', 'YES'));
    TabBrowsing := UpperCase(Reg.ReadStringDef('TabBrowsing', 'YES'));
    PipeToDot := UpperCase(Reg.ReadStringDef('PipeToDot', 'YES'));
    EnableJoNukta := UpperCase(Reg.ReadStringDef('EnableJoNukta', 'NO'));

    // Tools Settings
    OldStyleReph := UpperCase(Reg.ReadStringDef('OldStyleReph', 'Yes'));
    VowelFormating := UpperCase(Reg.ReadStringDef('VowelFormating', 'Yes'));
    NumPadBangla := UpperCase(Reg.ReadStringDef('NumPadBangla', 'Yes'));
    FullOldStyleTyping := UpperCase(Reg.ReadStringDef('FullOldStyleTyping', 'No'));
    AutomaticallyFixChandra := UpperCase(Reg.ReadStringDef('AutomaticallyFixChandra', 'Yes'));

    // Keyboard Layout Viewer Settings
    DefaultLayout := Reg.ReadStringDef('DefaultLayout', 'avrophonetic*');
    ShowLayoutOnTop := UpperCase(Reg.ReadStringDef('ShowLayoutOnTop', 'Yes'));
    SavePosLayoutViewer := UpperCase(Reg.ReadStringDef('SavePosLayoutViewer', 'Yes'));
    LayoutViewerPosX := UpperCase(Reg.ReadStringDef('LayoutViewerPosX', '0'));
    LayoutViewerPosY := UpperCase(Reg.ReadStringDef('LayoutViewerPosY', '0'));
    LayoutViewerSize := UpperCase(Reg.ReadStringDef('LayoutViewerSize', '60%'));

    // Global Output settings
    OutputIsBijoy := UpperCase(Reg.ReadStringDef('OutputIsBijoy', 'No'));
    ShowOutputwarning := UpperCase(Reg.ReadStringDef('ShowOutputwarning', 'Yes'));

    // Avro X Appearance & Shell Settings
    AvroXThemeMode := UpperCase(Reg.ReadStringDef('AvroXThemeMode', 'ADAPTIVE'));
    AvroXAccentColor := Reg.ReadStringDef('AvroXAccentColor', '#0078D4');
    AvroXGradientStart := Reg.ReadStringDef('AvroXGradientStart', '#06B6D4');
    AvroXGradientEnd := Reg.ReadStringDef('AvroXGradientEnd', '#8B5CF6');
    AvroXWindowEffect := UpperCase(Reg.ReadStringDef('AvroXWindowEffect', 'AUTO'));
    AvroXCornerRadius := UpperCase(Reg.ReadStringDef('AvroXCornerRadius', 'ROUND'));
    AvroXGlassTransparency := UpperCase(Reg.ReadStringDef('AvroXGlassTransparency', 'YES'));
    AvroXGlassOpacity := Reg.ReadStringDef('AvroXGlassOpacity', '234');
    AvroXReducedMotion := UpperCase(Reg.ReadStringDef('AvroXReducedMotion', 'SYSTEM'));
    AvroXUIDensity := UpperCase(Reg.ReadStringDef('AvroXUIDensity', 'COMFORTABLE'));
    AvroXFontScale := Reg.ReadStringDef('AvroXFontScale', '100');
    AvroXShowDashboardOnStart := UpperCase(Reg.ReadStringDef('AvroXShowDashboardOnStart', 'YES'));
    TopBarVoiceIcon := UpperCase(Reg.ReadStringDef('TopBarVoiceIcon', 'YES'));

    // Avro X Voice Typing Settings
    VoiceEnabled := UpperCase(Reg.ReadStringDef('VoiceEnabled', 'YES'));
    VoicePrimaryProvider := UpperCase(Reg.ReadStringDef('VoicePrimaryProvider', 'BROWSER'));
    VoiceLanguage := Reg.ReadStringDef('VoiceLanguage', 'bn-BD');
    VoiceAutoPunctuation := UpperCase(Reg.ReadStringDef('VoiceAutoPunctuation', 'YES'));
    VoiceBrowserChoice := UpperCase(Reg.ReadStringDef('VoiceBrowserChoice', 'AUTO'));
    VoiceCloudNoticeAccepted := UpperCase(Reg.ReadStringDef('VoiceCloudNoticeAccepted', 'NO'));
    VoiceLauncherKey := UpperCase(Reg.ReadStringDef('VoiceLauncherKey', 'CTRL+SHIFT+V'));
    VoiceWhisperExePath := Reg.ReadStringDef('VoiceWhisperExePath', '');
    VoiceWhisperModelPath := Reg.ReadStringDef('VoiceWhisperModelPath', '');

  end;

  Reg.Free;

end;

{ =============================================================================== }

procedure SaveSettingsInRegistry;
var
  Reg: TMyRegistry;
begin
  Reg := TMyRegistry.create;
  Reg.RootKey := HKEY_CURRENT_USER;

  if Reg.OpenKey('Software\OmicronLab\Avro Keyboard', True) = True then
  begin
    Reg.WriteString('AppPath', ExtractFileDir(Application.ExeName));
    Reg.WriteString('AppExeName', ExtractFileName(Application.ExeName));

    Reg.WriteString('DontShowComplexLNotification', DontShowComplexLNotification);
    Reg.WriteString('DontShowStartupWizard', DontShowStartupWizard);

    // General settings
    Reg.WriteString('StartWithWindows', StartWithWindows);
    Reg.WriteString('ShowSplash', ShowSplash);
    Reg.WriteString('DefaultUIMode', DefaultUIMode);
    Reg.WriteString('LastUIMode', LastUIMode);
    Reg.WriteString('TopBarPosX', TopBarPosX);
    Reg.WriteString('TopBarXButton', TopBarXButton);
    Reg.WriteString('TopBarTransparent', TopBarTransparent);

    // Inteface Settings
    Reg.WriteString('InterfaceSkin', InterfaceSkin);
    Reg.WriteString('TopBarTransparencyLevel', TopBarTransparencyLevel);
    Reg.WriteString('TopBarTransparent', TopBarTransparent);
    Reg.WriteString('TrayHintShowTimes', TrayHintShowTimes);
    Reg.WriteString('TopHintShowTimes', TopHintShowTimes);

    // Webbuddy Options
    Reg.WriteString('AvroUpdateCheck', AvroUpdateCheck);
    Reg.WriteDateTime('AvroUpdateLastCheck', AvroUpdateLastCheck);

    // Hotkeys settings
    Reg.WriteString('ModeSwitchKey', ModeSwitchKey);
    Reg.WriteString('ToggleOutputModeKey', ToggleOutputModeKey);
    Reg.WriteString('SpellerLauncherKey', SpellerLauncherKey);

    // Avro Mouse Settings
    Reg.WriteString('AvroMousePosX', AvroMousePosX);
    Reg.WriteString('AvroMousePosY', AvroMousePosY);

    // Avro Phonetic Settings
    Reg.WriteString('PhoneticAutoCorrect', PhoneticAutoCorrect);
    Reg.WriteString('ShowPrevWindow', ShowPrevWindow);
    Reg.WriteString('FollowCaretByDefault', FollowCaretByDefault);
    Reg.WriteString('PhoneticMode', PhoneticMode);
    Reg.WriteString('SaveCandidate', SaveCandidate);
    Reg.WriteString('AddToPhoneticDict', AddToPhoneticDict);
    Reg.WriteString('TabBrowsing', TabBrowsing);
    Reg.WriteString('PipeToDot', PipeToDot);
    Reg.WriteString('EnableJoNukta', EnableJoNukta);

    // Tools Settings
    Reg.WriteString('OldStyleReph', OldStyleReph);
    Reg.WriteString('VowelFormating', VowelFormating);
    Reg.WriteString('NumPadBangla', NumPadBangla);
    Reg.WriteString('AutomaticallyFixChandra', AutomaticallyFixChandra);
    Reg.WriteString('FullOldStyleTyping', FullOldStyleTyping);

    // Keyboard Layout Viewer Settings
    Reg.WriteString('DefaultLayout', DefaultLayout);
    Reg.WriteString('ShowLayoutOnTop', ShowLayoutOnTop);
    Reg.WriteString('SavePosLayoutViewer', SavePosLayoutViewer);
    Reg.WriteString('LayoutViewerPosX', LayoutViewerPosX);
    Reg.WriteString('LayoutViewerPosY', LayoutViewerPosY);
    Reg.WriteString('LayoutViewerSize', LayoutViewerSize);

    // Global Output settings
    Reg.WriteString('OutputIsBijoy', OutputIsBijoy);
    Reg.WriteString('ShowOutputwarning', ShowOutputwarning);

    // Avro X Appearance & Shell Settings
    Reg.WriteString('AvroXThemeMode', AvroXThemeMode);
    Reg.WriteString('AvroXAccentColor', AvroXAccentColor);
    Reg.WriteString('AvroXGradientStart', AvroXGradientStart);
    Reg.WriteString('AvroXGradientEnd', AvroXGradientEnd);
    Reg.WriteString('AvroXWindowEffect', AvroXWindowEffect);
    Reg.WriteString('AvroXCornerRadius', AvroXCornerRadius);
    Reg.WriteString('AvroXGlassTransparency', AvroXGlassTransparency);
    Reg.WriteString('AvroXGlassOpacity', AvroXGlassOpacity);
    Reg.WriteString('AvroXReducedMotion', AvroXReducedMotion);
    Reg.WriteString('AvroXUIDensity', AvroXUIDensity);
    Reg.WriteString('AvroXFontScale', AvroXFontScale);
    Reg.WriteString('AvroXShowDashboardOnStart', AvroXShowDashboardOnStart);
    Reg.WriteString('TopBarVoiceIcon', TopBarVoiceIcon);

    // Avro X Voice Typing Settings
    Reg.WriteString('VoiceEnabled', VoiceEnabled);
    Reg.WriteString('VoicePrimaryProvider', VoicePrimaryProvider);
    Reg.WriteString('VoiceLanguage', VoiceLanguage);
    Reg.WriteString('VoiceAutoPunctuation', VoiceAutoPunctuation);
    Reg.WriteString('VoiceBrowserChoice', VoiceBrowserChoice);
    Reg.WriteString('VoiceCloudNoticeAccepted', VoiceCloudNoticeAccepted);
    Reg.WriteString('VoiceLauncherKey', VoiceLauncherKey);
    Reg.WriteString('VoiceWhisperExePath', VoiceWhisperExePath);
    Reg.WriteString('VoiceWhisperModelPath', VoiceWhisperModelPath);

  end;

  Reg.CloseKey;
  Reg.RootKey := HKEY_CURRENT_USER;

  if Reg.OpenKey('Software\Microsoft\Windows\CurrentVersion\Run', True) = True then
  begin
    if StartWithWindows = 'NO' then
      Reg.DeleteValue('Avro Keyboard')
    else
      Reg.WriteString('Avro Keyboard', Application.ExeName);
  end;

  Reg.Free;

end;

{ =============================================================================== }

procedure SaveUISettings;
begin
  if IsFormVisible('TopBar') = True then
  begin
    LastUIMode := 'TOP BAR';
    TopBarPosX := IntToStr(TopBar.Left);
  end
  else
  begin
    LastUIMode := 'ICON';
  end;

  DefaultLayout := AvroMainForm1.GetMyCurrentLayout;

  SaveSettings;
end;

procedure LoadSettings;
begin

  {$IFDEF PortableOn}
  LoadSettingsFromFile;

  {$ELSE}
  LoadSettingsFromRegistry;

  {$ENDIF}
  ValidateSettings;
end;

{ =============================================================================== }

procedure ValidateSettings;
begin
  // General settings
  if not((StartWithWindows = 'YES') or (StartWithWindows = 'NO')) then
    StartWithWindows := 'YES';
  if not((DefaultUIMode = 'TOP BAR') or (DefaultUIMode = 'ICON') or (DefaultUIMode = 'LASTUI')) then
    DefaultUIMode := 'LASTUI';
  if not((LastUIMode = 'ICON') or (LastUIMode = 'TOP BAR')) then
    LastUIMode := 'TOP BAR';
  if not(StrToInt(TopBarPosX) > 0) then
    TopBarPosX := '1000000';
  if not((TopBarXButton = 'MINIMIZE') or (TopBarXButton = 'EXIT') or (TopBarXButton = 'SHOW MENU')) then
    TopBarXButton := 'SHOW MENU';
  if not((TopBarTransparent = 'YES') or (TopBarTransparent = 'NO')) then
    TopBarTransparent := 'YES';

  // Keyboard Mode settings
  if not((ModeSwitchKey = 'F1') or (ModeSwitchKey = 'F2') or (ModeSwitchKey = 'F3') or (ModeSwitchKey = 'F4') or (ModeSwitchKey = 'F5') or
      (ModeSwitchKey = 'F6') or (ModeSwitchKey = 'F7') or (ModeSwitchKey = 'F8') or (ModeSwitchKey = 'F9') or (ModeSwitchKey = 'F10') or (ModeSwitchKey = 'F11')
      or (ModeSwitchKey = 'F12') or (ModeSwitchKey = 'CTRL+SPACE')) then
    ModeSwitchKey := 'F12';
  if not((ToggleOutputModeKey = 'F1') or (ToggleOutputModeKey = 'F2') or (ToggleOutputModeKey = 'F3') or (ToggleOutputModeKey = 'F4') or
      (ToggleOutputModeKey = 'F5') or (ToggleOutputModeKey = 'F6') or (ToggleOutputModeKey = 'F7') or (ToggleOutputModeKey = 'F8') or
      (ToggleOutputModeKey = 'F9') or (ToggleOutputModeKey = 'F10') or (ToggleOutputModeKey = 'F11') or (ToggleOutputModeKey = 'F12')) then
    ToggleOutputModeKey := 'F12';
  if not((SpellerLauncherKey = 'F1') or (SpellerLauncherKey = 'F2') or (SpellerLauncherKey = 'F3') or (SpellerLauncherKey = 'F4') or (SpellerLauncherKey = 'F5')
      or (SpellerLauncherKey = 'F6') or (SpellerLauncherKey = 'F7') or (SpellerLauncherKey = 'F8') or (SpellerLauncherKey = 'F9') or
      (SpellerLauncherKey = 'F10') or (SpellerLauncherKey = 'F11') or (SpellerLauncherKey = 'F12')) then
    SpellerLauncherKey := 'F12';

  // Avro Mouse Settings
  if not(StrToInt(AvroMousePosX) > 0) then
    AvroMousePosX := '0';
  if not(StrToInt(AvroMousePosY) > 0) then
    AvroMousePosY := '0';

  // Avro Phonetic Settings
  if not((PhoneticAutoCorrect = 'YES') or (PhoneticAutoCorrect = 'NO')) then
    PhoneticAutoCorrect := 'YES';
  if not((ShowPrevWindow = 'YES') or (ShowPrevWindow = 'NO')) then
    ShowPrevWindow := 'YES';
  if not((FollowCaretByDefault = 'YES') or (FollowCaretByDefault = 'NO')) then
    FollowCaretByDefault := 'YES';
  if not((TabBrowsing = 'YES') or (TabBrowsing = 'NO')) then
    TabBrowsing := 'YES';
  if not((PipeToDot = 'YES') or (PipeToDot = 'NO')) then
    PipeToDot := 'YES';
  if not((EnableJoNukta = 'YES') or (EnableJoNukta = 'NO')) then
    EnableJoNukta := 'NO';

  // Tools Settings
  if not((OldStyleReph = 'YES') or (OldStyleReph = 'NO')) then
    OldStyleReph := 'YES';
  if not((VowelFormating = 'YES') or (VowelFormating = 'NO')) then
    VowelFormating := 'YES';
  if not((NumPadBangla = 'YES') or (NumPadBangla = 'NO')) then
    NumPadBangla := 'YES';
  if not((FullOldStyleTyping = 'YES') or (FullOldStyleTyping = 'NO')) then
    FullOldStyleTyping := 'No';
  if not((AutomaticallyFixChandra = 'YES') or (AutomaticallyFixChandra = 'NO')) then
    AutomaticallyFixChandra := 'YES';

  // Keyboard Layout Viewer Settings
  if not((ShowLayoutOnTop = 'YES') or (ShowLayoutOnTop = 'NO')) then
    ShowLayoutOnTop := 'YES';
  if not((SavePosLayoutViewer = 'YES') or (SavePosLayoutViewer = 'NO')) then
    SavePosLayoutViewer := 'YES';
  if not(StrToInt(LayoutViewerPosX) > 0) then
    LayoutViewerPosX := '0';
  if not(StrToInt(LayoutViewerPosY) > 0) then
    LayoutViewerPosX := '0';
  // If Not ((StrToInt(LayoutViewerSize) > 50) And (RightStr(LayoutViewerSize, 1) = '%')) Then LayoutViewerSize := '60%';

  // Global Output settings
  if not((OutputIsBijoy = 'YES') or (OutputIsBijoy = 'NO')) then
    OutputIsBijoy := 'NO';
  if not((ShowOutputwarning = 'YES') or (ShowOutputwarning = 'NO')) then
    ShowOutputwarning := 'YES';

  // Avro X Appearance & Shell Settings
  if not((AvroXThemeMode = 'ADAPTIVE') or (AvroXThemeMode = 'LIGHT') or (AvroXThemeMode = 'DARK') or
         (AvroXThemeMode = 'MICA') or (AvroXThemeMode = 'ACRYLIC') or (AvroXThemeMode = 'LIQUID_GLASS') or
         (AvroXThemeMode = 'GLASS') or (AvroXThemeMode = 'GLASSMORPHISM') or
         (AvroXThemeMode = 'AURORA') or (AvroXThemeMode = 'OCEAN') or (AvroXThemeMode = 'CUSTOM')) then
    AvroXThemeMode := 'ADAPTIVE';
  if Trim(AvroXAccentColor) = '' then
    AvroXAccentColor := '#0078D4';
  if Trim(AvroXGradientStart) = '' then
    AvroXGradientStart := '#06B6D4';
  if Trim(AvroXGradientEnd) = '' then
    AvroXGradientEnd := '#8B5CF6';
  if not((AvroXWindowEffect = 'AUTO') or (AvroXWindowEffect = 'MICA') or
         (AvroXWindowEffect = 'MICA_ALT') or (AvroXWindowEffect = 'ACRYLIC') or (AvroXWindowEffect = 'NONE')) then
    AvroXWindowEffect := 'AUTO';
  if not((AvroXCornerRadius = 'ROUND') or (AvroXCornerRadius = 'ROUNDSMALL') or (AvroXCornerRadius = 'NONE')) then
    AvroXCornerRadius := 'ROUND';
  if not((AvroXGlassTransparency = 'YES') or (AvroXGlassTransparency = 'NO')) then
    AvroXGlassTransparency := 'YES';
  if (StrToIntDef(AvroXGlassOpacity, 0) < 185) or (StrToIntDef(AvroXGlassOpacity, 0) > 255) then
    AvroXGlassOpacity := '234';
  if not((AvroXReducedMotion = 'SYSTEM') or (AvroXReducedMotion = 'YES') or (AvroXReducedMotion = 'NO')) then
    AvroXReducedMotion := 'SYSTEM';
  if not((AvroXUIDensity = 'COMFORTABLE') or (AvroXUIDensity = 'COMPACT')) then
    AvroXUIDensity := 'COMFORTABLE';
  if (StrToIntDef(AvroXFontScale, 0) < 90) or (StrToIntDef(AvroXFontScale, 0) > 130) then
    AvroXFontScale := '100';
  if not((AvroXShowDashboardOnStart = 'YES') or (AvroXShowDashboardOnStart = 'NO')) then
    AvroXShowDashboardOnStart := 'YES';
  if not((TopBarVoiceIcon = 'YES') or (TopBarVoiceIcon = 'NO')) then
    TopBarVoiceIcon := 'YES';

  // Avro X Voice Typing Settings
  if not((VoiceEnabled = 'YES') or (VoiceEnabled = 'NO')) then
    VoiceEnabled := 'YES';
  if not((VoicePrimaryProvider = 'BROWSER') or (VoicePrimaryProvider = 'WINDOWS_SAPI') or (VoicePrimaryProvider = 'WHISPER_CPP')) then
    VoicePrimaryProvider := 'BROWSER';
  if not((VoiceLanguage = 'bn-BD') or (VoiceLanguage = 'en-US')) then
    VoiceLanguage := 'bn-BD';
  if not((VoiceAutoPunctuation = 'YES') or (VoiceAutoPunctuation = 'NO')) then
    VoiceAutoPunctuation := 'YES';
  if not((VoiceBrowserChoice = 'AUTO') or (VoiceBrowserChoice = 'CHROME') or (VoiceBrowserChoice = 'EDGE')) then
    VoiceBrowserChoice := 'AUTO';
  if not((VoiceCloudNoticeAccepted = 'YES') or (VoiceCloudNoticeAccepted = 'NO')) then
    VoiceCloudNoticeAccepted := 'NO';
  if not((VoiceLauncherKey = 'CTRL+SHIFT+V') or (VoiceLauncherKey = 'CTRL+F8') or
         (VoiceLauncherKey = 'CTRL+F9') or (VoiceLauncherKey = 'CTRL+F10') or (VoiceLauncherKey = 'NONE')) then
    VoiceLauncherKey := 'CTRL+SHIFT+V';
end;

{ =============================================================================== }

procedure SaveSettings;
begin

  {$IFDEF PortableOn}
  SaveSettingsInXML;

  {$ELSE}
  SaveSettingsInRegistry;

  {$ENDIF}
end;

{ =============================================================================== }

end.
