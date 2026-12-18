{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uAvroXConfig;

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.IOUtils;

procedure ResetAvroXSettingsToDefaults;
function ExportConfigBackupJSON(const FilePath: string; out ErrorMsg: string): Boolean;
function ImportConfigBackupJSON(const FilePath: string; out ErrorMsg: string): Boolean;

implementation

uses
  uRegistrySettings,
  uAvroTheme;

{ =============================================================================== }

procedure ResetAvroXSettingsToDefaults;
begin
  // General
  StartWithWindows := 'YES';
  ShowSplash := 'YES';
  DefaultUIMode := 'LASTUI';
  LastUIMode := 'TOP BAR';
  TopBarXButton := 'SHOW MENU';
  AvroUpdateCheck := 'YES';
  AvroXShowDashboardOnStart := 'YES';

  // Appearance
  TopBarTransparent := 'YES';
  TopBarTransparencyLevel := '80';
  InterfaceSkin := 'internalskin*';
  AvroXThemeMode := 'ADAPTIVE';
  AvroXAccentColor := '#0078D4';
  AvroXGradientStart := '#06B6D4';
  AvroXGradientEnd := '#8B5CF6';
  AvroXWindowEffect := 'AUTO';
  AvroXCornerRadius := 'ROUND';
  AvroXGlassTransparency := 'YES';
  AvroXGlassOpacity := '234';
  AvroXReducedMotion := 'SYSTEM';
  AvroXUIDensity := 'COMFORTABLE';
  AvroXFontScale := '100';
  TopBarVoiceIcon := 'YES';

  // Hotkeys
  ModeSwitchKey := 'F12';
  ToggleOutputModeKey := 'F12';
  SpellerLauncherKey := 'F7';
  VoiceLauncherKey := 'CTRL+SHIFT+V';

  // Phonetic
  PhoneticAutoCorrect := 'YES';
  ShowPrevWindow := 'YES';
  FollowCaretByDefault := 'YES';
  PhoneticMode := 'CHAR';
  SaveCandidate := 'YES';
  AddToPhoneticDict := 'YES';
  TabBrowsing := 'YES';
  PipeToDot := 'YES';
  EnableJoNukta := 'NO';

  // Fixed Layout
  DefaultLayout := 'avrophonetic*';
  OldStyleReph := 'YES';
  VowelFormating := 'YES';
  NumPadBangla := 'YES';
  FullOldStyleTyping := 'NO';
  AutomaticallyFixChandra := 'YES';

  // Output
  OutputIsBijoy := 'NO';
  ShowOutputwarning := 'YES';

  // Voice
  VoiceEnabled := 'YES';
  VoicePrimaryProvider := 'BROWSER';
  VoiceLanguage := 'bn-BD';
  VoiceAutoPunctuation := 'YES';
  VoiceBrowserChoice := 'AUTO';
  VoiceCloudNoticeAccepted := 'NO';
  VoiceWhisperExePath := '';
  VoiceWhisperModelPath := '';

  ValidateSettings;
  SaveSettings;
  AvroTheme.LoadFromSettings;
end;

{ =============================================================================== }

function ExportConfigBackupJSON(const FilePath: string; out ErrorMsg: string): Boolean;
var
  Root: TJSONObject;
begin
  Result := False;
  ErrorMsg := '';
  Root := TJSONObject.Create;
  try
    try
      Root.AddPair('schema', 'avro-x-config-v1');
      Root.AddPair('StartWithWindows', StartWithWindows);
      Root.AddPair('ShowSplash', ShowSplash);
      Root.AddPair('DefaultUIMode', DefaultUIMode);
      Root.AddPair('LastUIMode', LastUIMode);
      Root.AddPair('TopBarXButton', TopBarXButton);
      Root.AddPair('AvroUpdateCheck', AvroUpdateCheck);
      Root.AddPair('AvroXShowDashboardOnStart', AvroXShowDashboardOnStart);

      Root.AddPair('TopBarTransparent', TopBarTransparent);
      Root.AddPair('TopBarTransparencyLevel', TopBarTransparencyLevel);
      Root.AddPair('InterfaceSkin', InterfaceSkin);
      Root.AddPair('AvroXThemeMode', AvroXThemeMode);
      Root.AddPair('AvroXAccentColor', AvroXAccentColor);
      Root.AddPair('AvroXGradientStart', AvroXGradientStart);
      Root.AddPair('AvroXGradientEnd', AvroXGradientEnd);
      Root.AddPair('AvroXWindowEffect', AvroXWindowEffect);
      Root.AddPair('AvroXCornerRadius', AvroXCornerRadius);
      Root.AddPair('AvroXGlassTransparency', AvroXGlassTransparency);
      Root.AddPair('AvroXGlassOpacity', AvroXGlassOpacity);
      Root.AddPair('AvroXReducedMotion', AvroXReducedMotion);
      Root.AddPair('AvroXUIDensity', AvroXUIDensity);
      Root.AddPair('AvroXFontScale', AvroXFontScale);
      Root.AddPair('TopBarVoiceIcon', TopBarVoiceIcon);

      Root.AddPair('ModeSwitchKey', ModeSwitchKey);
      Root.AddPair('ToggleOutputModeKey', ToggleOutputModeKey);
      Root.AddPair('SpellerLauncherKey', SpellerLauncherKey);
      Root.AddPair('VoiceLauncherKey', VoiceLauncherKey);

      Root.AddPair('PhoneticAutoCorrect', PhoneticAutoCorrect);
      Root.AddPair('ShowPrevWindow', ShowPrevWindow);
      Root.AddPair('FollowCaretByDefault', FollowCaretByDefault);
      Root.AddPair('PhoneticMode', PhoneticMode);
      Root.AddPair('SaveCandidate', SaveCandidate);
      Root.AddPair('AddToPhoneticDict', AddToPhoneticDict);
      Root.AddPair('TabBrowsing', TabBrowsing);
      Root.AddPair('PipeToDot', PipeToDot);
      Root.AddPair('EnableJoNukta', EnableJoNukta);

      Root.AddPair('DefaultLayout', DefaultLayout);
      Root.AddPair('OldStyleReph', OldStyleReph);
      Root.AddPair('VowelFormating', VowelFormating);
      Root.AddPair('NumPadBangla', NumPadBangla);
      Root.AddPair('FullOldStyleTyping', FullOldStyleTyping);
      Root.AddPair('AutomaticallyFixChandra', AutomaticallyFixChandra);

      Root.AddPair('OutputIsBijoy', OutputIsBijoy);
      Root.AddPair('ShowOutputwarning', ShowOutputwarning);

      Root.AddPair('VoiceEnabled', VoiceEnabled);
      Root.AddPair('VoicePrimaryProvider', VoicePrimaryProvider);
      Root.AddPair('VoiceLanguage', VoiceLanguage);
      Root.AddPair('VoiceAutoPunctuation', VoiceAutoPunctuation);
      Root.AddPair('VoiceBrowserChoice', VoiceBrowserChoice);
      Root.AddPair('VoiceCloudNoticeAccepted', VoiceCloudNoticeAccepted);
      Root.AddPair('VoiceWhisperExePath', VoiceWhisperExePath);
      Root.AddPair('VoiceWhisperModelPath', VoiceWhisperModelPath);

      TFile.WriteAllText(FilePath, Root.Format(2), TEncoding.UTF8);
      Result := True;
    except
      on E: Exception do
        ErrorMsg := E.Message;
    end;
  finally
    Root.Free;
  end;
end;

{ =============================================================================== }

function ReadStrOrKeep(const Obj: TJSONObject; const Key, CurrentVal: string): string;
var
  Val: TJSONValue;
begin
  Val := Obj.GetValue(Key);
  if (Val <> nil) and (not (Val is TJSONNull)) then
    Result := Val.Value
  else
    Result := CurrentVal;
end;

function ImportConfigBackupJSON(const FilePath: string; out ErrorMsg: string): Boolean;
var
  Raw: string;
  Parsed: TJSONValue;
  Obj: TJSONObject;
begin
  Result := False;
  ErrorMsg := '';
  try
    Raw := TFile.ReadAllText(FilePath, TEncoding.UTF8);
    Parsed := TJSONObject.ParseJSONValue(Raw);
    if (Parsed = nil) or (not (Parsed is TJSONObject)) then
    begin
      Parsed.Free;
      ErrorMsg := 'Invalid configuration JSON file.';
      Exit(False);
    end;

    Obj := TJSONObject(Parsed);
    try
      StartWithWindows := UpperCase(ReadStrOrKeep(Obj, 'StartWithWindows', StartWithWindows));
      ShowSplash := UpperCase(ReadStrOrKeep(Obj, 'ShowSplash', ShowSplash));
      DefaultUIMode := UpperCase(ReadStrOrKeep(Obj, 'DefaultUIMode', DefaultUIMode));
      LastUIMode := UpperCase(ReadStrOrKeep(Obj, 'LastUIMode', LastUIMode));
      TopBarXButton := UpperCase(ReadStrOrKeep(Obj, 'TopBarXButton', TopBarXButton));
      AvroUpdateCheck := UpperCase(ReadStrOrKeep(Obj, 'AvroUpdateCheck', AvroUpdateCheck));
      AvroXShowDashboardOnStart := UpperCase(ReadStrOrKeep(Obj, 'AvroXShowDashboardOnStart', AvroXShowDashboardOnStart));

      TopBarTransparent := UpperCase(ReadStrOrKeep(Obj, 'TopBarTransparent', TopBarTransparent));
      TopBarTransparencyLevel := ReadStrOrKeep(Obj, 'TopBarTransparencyLevel', TopBarTransparencyLevel);
      InterfaceSkin := ReadStrOrKeep(Obj, 'InterfaceSkin', InterfaceSkin);
      AvroXThemeMode := UpperCase(ReadStrOrKeep(Obj, 'AvroXThemeMode', AvroXThemeMode));
      AvroXAccentColor := ReadStrOrKeep(Obj, 'AvroXAccentColor', AvroXAccentColor);
      AvroXGradientStart := ReadStrOrKeep(Obj, 'AvroXGradientStart', AvroXGradientStart);
      AvroXGradientEnd := ReadStrOrKeep(Obj, 'AvroXGradientEnd', AvroXGradientEnd);
      AvroXWindowEffect := UpperCase(ReadStrOrKeep(Obj, 'AvroXWindowEffect', AvroXWindowEffect));
      AvroXCornerRadius := UpperCase(ReadStrOrKeep(Obj, 'AvroXCornerRadius', AvroXCornerRadius));
      AvroXGlassTransparency := UpperCase(ReadStrOrKeep(Obj, 'AvroXGlassTransparency', AvroXGlassTransparency));
      AvroXGlassOpacity := ReadStrOrKeep(Obj, 'AvroXGlassOpacity', AvroXGlassOpacity);
      AvroXReducedMotion := UpperCase(ReadStrOrKeep(Obj, 'AvroXReducedMotion', AvroXReducedMotion));
      AvroXUIDensity := UpperCase(ReadStrOrKeep(Obj, 'AvroXUIDensity', AvroXUIDensity));
      AvroXFontScale := ReadStrOrKeep(Obj, 'AvroXFontScale', AvroXFontScale);
      TopBarVoiceIcon := UpperCase(ReadStrOrKeep(Obj, 'TopBarVoiceIcon', TopBarVoiceIcon));

      ModeSwitchKey := UpperCase(ReadStrOrKeep(Obj, 'ModeSwitchKey', ModeSwitchKey));
      ToggleOutputModeKey := UpperCase(ReadStrOrKeep(Obj, 'ToggleOutputModeKey', ToggleOutputModeKey));
      SpellerLauncherKey := UpperCase(ReadStrOrKeep(Obj, 'SpellerLauncherKey', SpellerLauncherKey));
      VoiceLauncherKey := UpperCase(ReadStrOrKeep(Obj, 'VoiceLauncherKey', VoiceLauncherKey));

      PhoneticAutoCorrect := UpperCase(ReadStrOrKeep(Obj, 'PhoneticAutoCorrect', PhoneticAutoCorrect));
      ShowPrevWindow := UpperCase(ReadStrOrKeep(Obj, 'ShowPrevWindow', ShowPrevWindow));
      FollowCaretByDefault := UpperCase(ReadStrOrKeep(Obj, 'FollowCaretByDefault', FollowCaretByDefault));
      PhoneticMode := UpperCase(ReadStrOrKeep(Obj, 'PhoneticMode', PhoneticMode));
      SaveCandidate := UpperCase(ReadStrOrKeep(Obj, 'SaveCandidate', SaveCandidate));
      AddToPhoneticDict := UpperCase(ReadStrOrKeep(Obj, 'AddToPhoneticDict', AddToPhoneticDict));
      TabBrowsing := UpperCase(ReadStrOrKeep(Obj, 'TabBrowsing', TabBrowsing));
      PipeToDot := UpperCase(ReadStrOrKeep(Obj, 'PipeToDot', PipeToDot));
      EnableJoNukta := UpperCase(ReadStrOrKeep(Obj, 'EnableJoNukta', EnableJoNukta));

      DefaultLayout := ReadStrOrKeep(Obj, 'DefaultLayout', DefaultLayout);
      OldStyleReph := UpperCase(ReadStrOrKeep(Obj, 'OldStyleReph', OldStyleReph));
      VowelFormating := UpperCase(ReadStrOrKeep(Obj, 'VowelFormating', VowelFormating));
      NumPadBangla := UpperCase(ReadStrOrKeep(Obj, 'NumPadBangla', NumPadBangla));
      FullOldStyleTyping := UpperCase(ReadStrOrKeep(Obj, 'FullOldStyleTyping', FullOldStyleTyping));
      AutomaticallyFixChandra := UpperCase(ReadStrOrKeep(Obj, 'AutomaticallyFixChandra', AutomaticallyFixChandra));

      OutputIsBijoy := UpperCase(ReadStrOrKeep(Obj, 'OutputIsBijoy', OutputIsBijoy));
      ShowOutputwarning := UpperCase(ReadStrOrKeep(Obj, 'ShowOutputwarning', ShowOutputwarning));

      VoiceEnabled := UpperCase(ReadStrOrKeep(Obj, 'VoiceEnabled', VoiceEnabled));
      VoicePrimaryProvider := UpperCase(ReadStrOrKeep(Obj, 'VoicePrimaryProvider', VoicePrimaryProvider));
      VoiceLanguage := ReadStrOrKeep(Obj, 'VoiceLanguage', VoiceLanguage);
      VoiceAutoPunctuation := UpperCase(ReadStrOrKeep(Obj, 'VoiceAutoPunctuation', VoiceAutoPunctuation));
      VoiceBrowserChoice := UpperCase(ReadStrOrKeep(Obj, 'VoiceBrowserChoice', VoiceBrowserChoice));
      VoiceCloudNoticeAccepted := UpperCase(ReadStrOrKeep(Obj, 'VoiceCloudNoticeAccepted', VoiceCloudNoticeAccepted));
      VoiceWhisperExePath := ReadStrOrKeep(Obj, 'VoiceWhisperExePath', VoiceWhisperExePath);
      VoiceWhisperModelPath := ReadStrOrKeep(Obj, 'VoiceWhisperModelPath', VoiceWhisperModelPath);

      ValidateSettings;
      SaveSettings;
      AvroTheme.LoadFromSettings;
      Result := True;
    finally
      Obj.Free;
    end;
  except
    on E: Exception do
      ErrorMsg := E.Message;
  end;
end;

end.
