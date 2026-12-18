unit WindowsDarkMode;

//
// Originally written by Ian Barker
// https://github.com/checkdigits
// https://about.me/IanBarker
// ian.barker@gmail.com
//
// Free software - use for any purpose including commercial use.
//

interface

// Checks the Windows registry to see if Windows Dark Mode is enabled
function DarkModeIsEnabled: boolean;

// Automatically sets a Dark Mode theme is Windows is running in Dark Mode
// To use:
// 1. Got to project properties
// 2. Select appearance and choose two or more themes.  Note down the names!
// 3. In your FormCreate (or wherever) put the following line:
// SetAppropriateThemeMode(**name_of_the_dark_theme**, **namme_of_the_non_dark_theme**);
//
// For example:
// SetAppropriateThemeMode('Carbon', 'Windows10');
//
procedure SetAppropriateThemeMode(const DarkModeThemeName, LightModeThemeName: string);

// Sets either a Dark Mode or non Dark mode theme based in the "AsDarkMode" boolean
// For example:
// SetSpecificThemeMode(False, 'TheDarkModeThemeName', 'TheLightModeThemeName');
// Would change the application theme to the theme with the name 'TheLightModeThemeName'
// if it exists.
//
procedure SetSpecificThemeMode(const AsDarkMode: boolean; const DarkModeThemeName, LightModeThemeName: string);

implementation

uses
  {$IFDEF MSWINDOWS}
  Winapi.Windows,      // for the pre-defined registry key constants
  System.Win.Registry, // for the registry read access
  Vcl.Forms,
  {$ENDIF}
  VCL.themes; // Used for access to TStyleManager

{$IFDEF MSWINDOWS}
procedure ApplyNativeTitleBarTheme(const IsDark: Boolean);
type
  TDwmSetWindowAttributeFn = function(hwnd: HWND; dwAttribute: DWORD;
    pvAttribute: Pointer; cbAttribute: DWORD): HRESULT; stdcall;
const
  DWMWA_USE_IMMERSIVE_DARK_MODE  = 20;
  DWMWA_WINDOW_CORNER_PREFERENCE = 33;
  DWMWCP_ROUND                   = 2;
var
  HDwm: HMODULE;
  DwmSetAttr: TDwmSetWindowAttributeFn;
  DarkVal: BOOL;
  CornerVal: DWORD;
  I: Integer;
begin
  HDwm := GetModuleHandle('dwmapi.dll');
  if HDwm = 0 then
    HDwm := LoadLibrary('dwmapi.dll');
  if HDwm = 0 then
    Exit;

  @DwmSetAttr := GetProcAddress(HDwm, 'DwmSetWindowAttribute');
  if not Assigned(DwmSetAttr) then
    Exit;

  DarkVal := IsDark;
  CornerVal := DWMWCP_ROUND;
  for I := 0 to Screen.FormCount - 1 do
  begin
    if Screen.Forms[I].HandleAllocated then
    begin
      DwmSetAttr(Screen.Forms[I].Handle, DWMWA_USE_IMMERSIVE_DARK_MODE, @DarkVal, SizeOf(DarkVal));
      DwmSetAttr(Screen.Forms[I].Handle, DWMWA_WINDOW_CORNER_PREFERENCE, @CornerVal, SizeOf(CornerVal));
    end;
  end;
end;
{$ENDIF}

procedure SetAppropriateThemeMode(const DarkModeThemeName, LightModeThemeName: string);
begin
  SetSpecificThemeMode(DarkModeIsEnabled, DarkModeThemeName, LightModeThemeName);
end;

procedure SetSpecificThemeMode(const AsDarkMode: boolean; const DarkModeThemeName, LightModeThemeName: string);
var
  ChosenTheme: string;
begin
  if AsDarkMode then
    ChosenTheme := DarkModeThemeName
  else
    ChosenTheme := LightModeThemeName;
  TStyleManager.TrySetStyle(ChosenTheme, False);
  {$IFDEF MSWINDOWS}
  ApplyNativeTitleBarTheme(AsDarkMode);
  {$ENDIF}
end;

function DarkModeIsEnabled: boolean;
{$IFDEF MSWINDOWS}
const
  TheKey   = 'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize\';
  TheValue = 'AppsUseLightTheme';
var
  Reg: TRegistry;
  {$ENDIF}
begin

  Result := False; // There is no dark side - the Jedi are victorious!

  // This relies on a registry setting only available on MS Windows
  // If the developer has somehow managed to get to this point then tell
  // them not to do this!
  {$IFNDEF MSWINDOWS}
  {$MESSAGE WARN '"DarkModeIsEnabled" will only work on MS Windows targets'}
  {$ELSE}
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.KeyExists(TheKey) then
      if Reg.OpenKey(TheKey, False) then
        try
          if Reg.ValueExists(TheValue) then
            Result := Reg.ReadInteger(TheValue) = 0;
        finally
          Reg.CloseKey;
        end;
  finally
    Reg.Free;
  end;
  {$ENDIF}
end;

end.
