{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uDesignTokens;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Win.Registry,
  Vcl.Graphics;

type
  TAvroThemeMode = (atmAdaptive, atmLight, atmDark, atmLiquidGlass);
  TAvroUIDensity = (audComfortable, audCompact);

  TAvroThemePalette = record
    Mode: TAvroThemeMode;
    IsDark: Boolean;
    UseGlassBackdrop: Boolean;
    GlassAlpha: Byte;

    // Surfaces
    WindowBg: TColor;
    TitleBarBg: TColor;
    SidebarBg: TColor;
    SidebarActiveBg: TColor;
    SurfaceBg: TColor;
    CardBg: TColor;
    CardAltBg: TColor;
    CardHoverBg: TColor;
    InputBg: TColor;

    // Borders
    BorderSubtle: TColor;
    BorderHighlight: TColor;

    // Typography
    TextPrimary: TColor;
    TextSecondary: TColor;
    TextMuted: TColor;

    // Brand & Accent
    Accent: TColor;
    AccentHover: TColor;
    AccentSoftBg: TColor;
    AccentText: TColor;

    // Semantic Status
    StatusSuccess: TColor;
    StatusSuccessBg: TColor;
    StatusWarning: TColor;
    StatusWarningBg: TColor;
    StatusError: TColor;
    StatusErrorBg: TColor;
  end;

const
  AVROX_DEFAULT_ACCENT: TColor = $00D47800; // #0078D4 (Fluent Blue in BGR)

  // Typography
  FONT_UI_PRIMARY   = 'Segoe UI Variable Text';
  FONT_UI_FALLBACK  = 'Segoe UI';
  FONT_BANGLA       = 'Siyam Rupali';

  // Spacing Grid (4px base unit)
  SPACE_XS = 4;
  SPACE_SM = 8;
  SPACE_MD = 12;
  SPACE_LG = 16;
  SPACE_XL = 20;
  SPACE_2XL = 24;

  // Border Radii
  RADIUS_CONTROL = 6;
  RADIUS_CARD    = 8;
  RADIUS_PILL    = 12;

function BuildAvroPalette(const Mode: TAvroThemeMode; const AccentColor: TColor;
  const TransparencyEnabled: Boolean; const OpacityByte: Byte): TAvroThemePalette;

function ResolveFontFamily: string;
function IsSystemDarkMode: Boolean;
function IsWindowsTransparencyEnabled: Boolean;
function IsHighContrastEnabled: Boolean;
function IsReducedMotionPreferred(const UserPref: string): Boolean;
function GetWindowsAccentColor(const DefaultColor: TColor = $00D47800): TColor;

function ColorToHexRGB(const C: TColor): string;
function HexRGBToColor(const Hex: string; const Fallback: TColor): TColor;
function BlendColors(const BaseColor, OverlayColor: TColor; const Alpha01: Single): TColor;
function AdjustColorBrightness(const C: TColor; const Delta: Integer): TColor;
function ContrastTextColor(const Bg: TColor): TColor;

implementation

uses
  Vcl.Forms;

{ =============================================================================== }

function ResolveFontFamily: string;
begin
  if Screen.Fonts.IndexOf(FONT_UI_PRIMARY) >= 0 then
    Result := FONT_UI_PRIMARY
  else
    Result := FONT_UI_FALLBACK;
end;

{ =============================================================================== }

function IsSystemDarkMode: Boolean;
const
  THE_KEY   = 'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize\';
  THE_VALUE = 'AppsUseLightTheme';
var
  Reg: TRegistry;
begin
  Result := False;
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly(THE_KEY) then
    begin
      try
        if Reg.ValueExists(THE_VALUE) then
          Result := Reg.ReadInteger(THE_VALUE) = 0;
      finally
        Reg.CloseKey;
      end;
    end;
  finally
    Reg.Free;
  end;
end;

{ =============================================================================== }

function IsWindowsTransparencyEnabled: Boolean;
const
  THE_KEY   = 'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize\';
  THE_VALUE = 'EnableTransparency';
var
  Reg: TRegistry;
begin
  Result := True;
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly(THE_KEY) then
    begin
      try
        if Reg.ValueExists(THE_VALUE) then
          Result := Reg.ReadInteger(THE_VALUE) <> 0;
      finally
        Reg.CloseKey;
      end;
    end;
  finally
    Reg.Free;
  end;
end;

{ =============================================================================== }

function IsHighContrastEnabled: Boolean;
var
  HC: THighContrast;
begin
  Result := False;
  FillChar(HC, SizeOf(HC), 0);
  HC.cbSize := SizeOf(HC);
  if SystemParametersInfo(SPI_GETHIGHCONTRAST, SizeOf(HC), @HC, 0) then
    Result := (HC.dwFlags and HCF_HIGHCONTRASTON) <> 0;
end;

{ =============================================================================== }

function IsReducedMotionPreferred(const UserPref: string): Boolean;
const
  LOCAL_SPI_GETCLIENTAREAANIMATION = $1042;
var
  Pref: string;
  AnimationsEnabled: BOOL;
begin
  Pref := UpperCase(Trim(UserPref));
  if Pref = 'YES' then
    Exit(True);
  if Pref = 'NO' then
    Exit(False);

  AnimationsEnabled := True;
  if SystemParametersInfo(LOCAL_SPI_GETCLIENTAREAANIMATION, 0, @AnimationsEnabled, 0) then
    Result := not AnimationsEnabled
  else
    Result := False;
end;

{ =============================================================================== }

function GetWindowsAccentColor(const DefaultColor: TColor): TColor;
const
  DWM_KEY = 'Software\Microsoft\Windows\DWM\';
var
  Reg: TRegistry;
  RawVal: DWORD;
  R, G, B: Byte;
begin
  Result := DefaultColor;
  Reg := TRegistry.Create(KEY_READ);
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    if Reg.OpenKeyReadOnly(DWM_KEY) then
    begin
      try
        if Reg.ValueExists('ColorizationColor') then
        begin
          RawVal := DWORD(Reg.ReadInteger('ColorizationColor'));
          R := (RawVal shr 16) and $FF;
          G := (RawVal shr 8) and $FF;
          B := RawVal and $FF;
          Result := RGB(R, G, B);
        end;
      finally
        Reg.CloseKey;
      end;
    end;
  finally
    Reg.Free;
  end;
end;

{ =============================================================================== }

function ColorToHexRGB(const C: TColor): string;
var
  RGBVal: LongInt;
begin
  RGBVal := ColorToRGB(C);
  Result := Format('#%.2x%.2x%.2x', [GetRValue(RGBVal), GetGValue(RGBVal), GetBValue(RGBVal)]);
end;

{ =============================================================================== }

function HexRGBToColor(const Hex: string; const Fallback: TColor): TColor;
var
  S: string;
  R, G, B: Integer;
begin
  S := Trim(Hex);
  if S.StartsWith('#') then
    Delete(S, 1, 1);
  if Length(S) <> 6 then
    Exit(Fallback);
  try
    R := StrToInt('$' + Copy(S, 1, 2));
    G := StrToInt('$' + Copy(S, 3, 2));
    B := StrToInt('$' + Copy(S, 5, 2));
    Result := RGB(R, G, B);
  except
    Result := Fallback;
  end;
end;

{ =============================================================================== }

function BlendColors(const BaseColor, OverlayColor: TColor; const Alpha01: Single): TColor;
var
  C1, C2: LongInt;
  A: Single;
  R, G, B: Byte;
begin
  if Alpha01 <= 0 then
    Exit(BaseColor);
  if Alpha01 >= 1 then
    Exit(OverlayColor);

  C1 := ColorToRGB(BaseColor);
  C2 := ColorToRGB(OverlayColor);
  A := Alpha01;

  R := Round(GetRValue(C1) * (1 - A) + GetRValue(C2) * A);
  G := Round(GetGValue(C1) * (1 - A) + GetGValue(C2) * A);
  B := Round(GetBValue(C1) * (1 - A) + GetBValue(C2) * A);
  Result := RGB(R, G, B);
end;

{ =============================================================================== }

function AdjustColorBrightness(const C: TColor; const Delta: Integer): TColor;
var
  RGBVal: LongInt;
  R, G, B: Integer;
begin
  RGBVal := ColorToRGB(C);
  R := GetRValue(RGBVal) + Delta;
  G := GetGValue(RGBVal) + Delta;
  B := GetBValue(RGBVal) + Delta;
  if R < 0 then R := 0 else if R > 255 then R := 255;
  if G < 0 then G := 0 else if G > 255 then G := 255;
  if B < 0 then B := 0 else if B > 255 then B := 255;
  Result := RGB(Byte(R), Byte(G), Byte(B));
end;

{ =============================================================================== }

function ContrastTextColor(const Bg: TColor): TColor;
var
  RGBVal: LongInt;
  Lum: Double;
begin
  RGBVal := ColorToRGB(Bg);
  Lum := (0.299 * GetRValue(RGBVal) + 0.587 * GetGValue(RGBVal) + 0.114 * GetBValue(RGBVal)) / 255.0;
  if Lum > 0.55 then
    Result := RGB(24, 24, 27)
  else
    Result := RGB(255, 255, 255);
end;

{ =============================================================================== }

function BuildAvroPalette(const Mode: TAvroThemeMode; const AccentColor: TColor;
  const TransparencyEnabled: Boolean; const OpacityByte: Byte): TAvroThemePalette;
var
  EffectiveDark: Boolean;
  SysDark: Boolean;
  CanGlass: Boolean;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.Mode := Mode;
  SysDark := IsSystemDarkMode;
  CanGlass := TransparencyEnabled and IsWindowsTransparencyEnabled and (not IsHighContrastEnabled);

  case Mode of
    atmLight:
      begin
        EffectiveDark := False;
        Result.UseGlassBackdrop := CanGlass;
      end;
    atmDark:
      begin
        EffectiveDark := True;
        Result.UseGlassBackdrop := CanGlass;
      end;
    atmLiquidGlass:
      begin
        EffectiveDark := SysDark;
        Result.UseGlassBackdrop := CanGlass;
      end;
  else
    // atmAdaptive
    EffectiveDark := SysDark;
    Result.UseGlassBackdrop := CanGlass;
  end;

  Result.IsDark := EffectiveDark;
  if OpacityByte < 185 then
    Result.GlassAlpha := 185
  else
    Result.GlassAlpha := OpacityByte;

  Result.Accent := AccentColor;
  if EffectiveDark then
    Result.AccentHover := AdjustColorBrightness(AccentColor, 18)
  else
    Result.AccentHover := AdjustColorBrightness(AccentColor, -18);
  Result.AccentText := ContrastTextColor(AccentColor);

  if EffectiveDark then
  begin
    Result.WindowBg        := RGB(28, 29, 33);
    Result.TitleBarBg      := RGB(24, 25, 29);
    Result.SidebarBg       := RGB(33, 35, 40);
    Result.SidebarActiveBg := BlendColors(Result.SidebarBg, AccentColor, 0.22);
    Result.SurfaceBg       := RGB(36, 38, 44);
    Result.CardBg          := RGB(44, 46, 53);
    Result.CardAltBg       := RGB(50, 52, 60);
    Result.CardHoverBg     := RGB(55, 58, 67);
    Result.InputBg         := RGB(32, 34, 39);

    Result.BorderSubtle    := RGB(64, 67, 76);
    Result.BorderHighlight := RGB(92, 96, 108);

    Result.TextPrimary     := RGB(244, 245, 247);
    Result.TextSecondary   := RGB(186, 190, 198);
    Result.TextMuted       := RGB(140, 145, 155);

    Result.AccentSoftBg    := BlendColors(Result.CardBg, AccentColor, 0.20);

    Result.StatusSuccess   := RGB(86, 206, 134);
    Result.StatusSuccessBg := RGB(31, 64, 46);
    Result.StatusWarning   := RGB(251, 191, 36);
    Result.StatusWarningBg := RGB(68, 53, 24);
    Result.StatusError     := RGB(248, 113, 113);
    Result.StatusErrorBg   := RGB(74, 33, 37);

    if Mode = atmLiquidGlass then
    begin
      Result.WindowBg   := RGB(23, 25, 31);
      Result.SidebarBg  := RGB(28, 31, 39);
      Result.SurfaceBg  := RGB(31, 34, 42);
      Result.CardBg     := RGB(40, 44, 54);
      Result.BorderHighlight := RGB(115, 125, 145);
    end;
  end
  else
  begin
    Result.WindowBg        := RGB(243, 244, 246);
    Result.TitleBarBg      := RGB(236, 238, 242);
    Result.SidebarBg       := RGB(238, 240, 244);
    Result.SidebarActiveBg := BlendColors(Result.SidebarBg, AccentColor, 0.14);
    Result.SurfaceBg       := RGB(248, 249, 251);
    Result.CardBg          := RGB(255, 255, 255);
    Result.CardAltBg       := RGB(246, 247, 250);
    Result.CardHoverBg     := RGB(242, 245, 250);
    Result.InputBg         := RGB(255, 255, 255);

    Result.BorderSubtle    := RGB(223, 226, 232);
    Result.BorderHighlight := RGB(200, 205, 214);

    Result.TextPrimary     := RGB(24, 26, 31);
    Result.TextSecondary   := RGB(78, 84, 95);
    Result.TextMuted       := RGB(116, 122, 134);

    Result.AccentSoftBg    := BlendColors(Result.CardBg, AccentColor, 0.12);

    Result.StatusSuccess   := RGB(16, 124, 65);
    Result.StatusSuccessBg := RGB(225, 245, 233);
    Result.StatusWarning   := RGB(154, 103, 0);
    Result.StatusWarningBg := RGB(254, 243, 199);
    Result.StatusError     := RGB(196, 43, 28);
    Result.StatusErrorBg   := RGB(254, 226, 226);

    if Mode = atmLiquidGlass then
    begin
      Result.WindowBg   := RGB(239, 242, 248);
      Result.SidebarBg  := RGB(233, 238, 246);
      Result.SurfaceBg  := RGB(245, 247, 252);
      Result.CardBg     := RGB(252, 253, 255);
      Result.BorderHighlight := RGB(188, 198, 216);
    end;
  end;
end;

end.
