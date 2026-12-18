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
  TAvroThemeMode = (
    atmLight,
    atmDark,
    atmAdaptive,
    atmMica,
    atmAcrylic,
    atmGlass,
    atmAurora,
    atmOcean,
    atmCustom
  );

  TAvroWindowEffect = (aweAuto, aweMica, aweMicaAlt, aweAcrylic, aweNone);
  TAvroCornerRadius = (acrRound, acrRoundSmall, acrNone);
  TAvroUIDensity    = (audComfortable, audCompact);

  TAvroThemePalette = record
    Mode: TAvroThemeMode;
    WindowEffect: TAvroWindowEffect;
    CornerRadius: TAvroCornerRadius;
    IsDark: Boolean;
    UseGlassBackdrop: Boolean;
    UseGradient: Boolean;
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

    // Gradient Accents
    GradientStart: TColor;
    GradientMid: TColor;
    GradientEnd: TColor;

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
  AVROX_DEFAULT_ACCENT: TColor     = $00D47800; // #0078D4 (Fluent Blue in BGR)
  AVROX_AURORA_START: TColor       = $00D4B606; // #06B6D4 Cyan
  AVROX_AURORA_MID: TColor         = $00F6823B; // #3B82F6 Blue
  AVROX_AURORA_END: TColor         = $00F65C8B; // #8B5CF6 Violet
  AVROX_OCEAN_START: TColor        = $00C78402; // #0284C7 Ocean Blue
  AVROX_OCEAN_END: TColor          = $0088940D; // #0D9488 Teal
  AVROX_SUNSET_START: TColor       = $001673F9; // #F97316 Orange
  AVROX_SUNSET_END: TColor         = $009948EC; // #EC4899 Pink
  AVROX_EMERALD_START: TColor      = $0081B910; // #10B981 Emerald
  AVROX_EMERALD_END: TColor        = $00D4B606; // #06B6D4 Cyan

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

function BuildAvroPalette(const Mode: TAvroThemeMode; const Effect: TAvroWindowEffect;
  const Corner: TAvroCornerRadius; const AccentColor, GradStart, GradEnd: TColor;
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

function ResolveFontFamily: string;
begin
  if Screen.Fonts.IndexOf(FONT_UI_PRIMARY) >= 0 then
    Result := FONT_UI_PRIMARY
  else
    Result := FONT_UI_FALLBACK;
end;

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

function ColorToHexRGB(const C: TColor): string;
var
  RGBVal: LongInt;
begin
  RGBVal := ColorToRGB(C);
  Result := Format('#%.2x%.2x%.2x', [GetRValue(RGBVal), GetGValue(RGBVal), GetBValue(RGBVal)]);
end;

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

function BuildAvroPalette(const Mode: TAvroThemeMode; const Effect: TAvroWindowEffect;
  const Corner: TAvroCornerRadius; const AccentColor, GradStart, GradEnd: TColor;
  const TransparencyEnabled: Boolean; const OpacityByte: Byte): TAvroThemePalette;
var
  EffectiveDark, SysDark, CanGlass: Boolean;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.Mode := Mode;
  Result.CornerRadius := Corner;
  SysDark := IsSystemDarkMode;
  CanGlass := TransparencyEnabled and IsWindowsTransparencyEnabled and (not IsHighContrastEnabled) and (Effect <> aweNone);

  Result.UseGlassBackdrop := CanGlass;
  Result.UseGradient := Mode in [atmGlass, atmAurora, atmOcean, atmCustom];

  // Resolve Light vs Dark
  case Mode of
    atmLight:   EffectiveDark := False;
    atmDark:    EffectiveDark := True;
    atmAurora,
    atmOcean:   EffectiveDark := True;
  else
    // Adaptive, Mica, Acrylic, Glassmorphism, Custom follow Windows Light/Dark preference
    EffectiveDark := SysDark;
  end;

  // Resolve effective WindowEffect
  if Effect <> aweAuto then
    Result.WindowEffect := Effect
  else
  begin
    case Mode of
      atmMica:    Result.WindowEffect := aweMica;
      atmAcrylic,
      atmGlass:   Result.WindowEffect := aweAcrylic;
      atmAurora,
      atmOcean:   Result.WindowEffect := aweMicaAlt;
    else
      Result.WindowEffect := aweMica;
    end;
  end;

  Result.IsDark := EffectiveDark;
  if OpacityByte < 185 then
    Result.GlassAlpha := 185
  else
    Result.GlassAlpha := OpacityByte;
  if (Mode = atmGlass) and (Result.GlassAlpha > 224) then
    Result.GlassAlpha := 224;

  // Resolve Gradient & Accent
  case Mode of
    atmGlass:
      begin
        Result.GradientStart := RGB(96, 196, 248);  // Frosted Ice Cyan
        Result.GradientMid   := RGB(99, 148, 246);  // Frosted Azure
        Result.GradientEnd   := RGB(139, 120, 246); // Frosted Lavender
        Result.Accent        := RGB(56, 152, 234);
      end;
    atmAurora:
      begin
        Result.GradientStart := AVROX_AURORA_START;
        Result.GradientMid   := AVROX_AURORA_MID;
        Result.GradientEnd   := AVROX_AURORA_END;
        Result.Accent        := AVROX_AURORA_MID;
      end;
    atmOcean:
      begin
        Result.GradientStart := AVROX_OCEAN_START;
        Result.GradientMid   := BlendColors(AVROX_OCEAN_START, AVROX_OCEAN_END, 0.5);
        Result.GradientEnd   := AVROX_OCEAN_END;
        Result.Accent        := AVROX_OCEAN_START;
      end;
    atmCustom:
      begin
        Result.GradientStart := GradStart;
        Result.GradientMid   := BlendColors(GradStart, GradEnd, 0.5);
        Result.GradientEnd   := GradEnd;
        Result.Accent        := AccentColor;
      end;
  else
    begin
      Result.Accent        := AccentColor;
      Result.GradientStart := AccentColor;
      Result.GradientMid   := AdjustColorBrightness(AccentColor, 12);
      Result.GradientEnd   := AdjustColorBrightness(AccentColor, -24);
    end;
  end;

  if EffectiveDark then
    Result.AccentHover := AdjustColorBrightness(Result.Accent, 18)
  else
    Result.AccentHover := AdjustColorBrightness(Result.Accent, -18);
  Result.AccentText := ContrastTextColor(Result.Accent);

  if EffectiveDark then
  begin
    Result.WindowBg        := RGB(20, 22, 27);
    Result.TitleBarBg      := RGB(16, 18, 23);
    Result.SidebarBg       := RGB(26, 29, 36);
    Result.SidebarActiveBg := BlendColors(Result.SidebarBg, Result.Accent, 0.30);
    Result.SurfaceBg       := RGB(23, 26, 33);
    Result.CardBg          := RGB(35, 39, 48);
    Result.CardAltBg       := RGB(42, 47, 58);
    Result.CardHoverBg     := RGB(50, 56, 70);
    Result.InputBg         := RGB(25, 28, 34);

    Result.BorderSubtle    := RGB(62, 68, 82);
    Result.BorderHighlight := BlendColors(RGB(92, 102, 124), Result.Accent, 0.45);

    Result.TextPrimary     := RGB(244, 246, 250);
    Result.TextSecondary   := RGB(192, 199, 212);
    Result.TextMuted       := RGB(144, 152, 168);

    Result.AccentSoftBg    := BlendColors(Result.CardBg, Result.Accent, 0.28);

    Result.StatusSuccess   := RGB(86, 206, 134);
    Result.StatusSuccessBg := RGB(31, 64, 46);
    Result.StatusWarning   := RGB(251, 191, 36);
    Result.StatusWarningBg := RGB(68, 53, 24);
    Result.StatusError     := RGB(248, 113, 113);
    Result.StatusErrorBg   := RGB(74, 33, 37);

    if Mode = atmGlass then
    begin
      Result.WindowBg        := RGB(19, 25, 42);
      Result.TitleBarBg      := RGB(22, 30, 50);
      Result.SidebarBg       := RGB(24, 33, 56);
      Result.SurfaceBg       := RGB(21, 28, 46);
      Result.CardBg          := RGB(32, 43, 70);
      Result.CardAltBg       := RGB(38, 52, 84);
      Result.CardHoverBg     := RGB(44, 60, 96);
      Result.InputBg         := RGB(22, 30, 50);
      Result.BorderSubtle    := RGB(74, 98, 148);
      Result.BorderHighlight := RGB(130, 198, 255);
      Result.SidebarActiveBg := RGB(46, 76, 128);
    end
    else if Mode = atmAurora then
    begin
      Result.WindowBg        := RGB(15, 19, 36);
      Result.TitleBarBg      := RGB(18, 24, 46);
      Result.SidebarBg       := RGB(21, 27, 50);
      Result.SurfaceBg       := RGB(17, 22, 40);
      Result.CardBg          := RGB(28, 36, 66);
      Result.CardAltBg       := RGB(34, 44, 78);
      Result.InputBg         := RGB(20, 26, 48);
      Result.BorderSubtle    := RGB(56, 72, 118);
      Result.BorderHighlight := AVROX_AURORA_START;
      Result.SidebarActiveBg := BlendColors(Result.SidebarBg, AVROX_AURORA_MID, 0.42);
    end
    else if Mode = atmOcean then
    begin
      Result.WindowBg        := RGB(12, 26, 38);
      Result.TitleBarBg      := RGB(15, 34, 49);
      Result.SidebarBg       := RGB(17, 37, 53);
      Result.SurfaceBg       := RGB(14, 30, 44);
      Result.CardBg          := RGB(22, 48, 68);
      Result.CardAltBg       := RGB(27, 58, 82);
      Result.InputBg         := RGB(16, 36, 52);
      Result.BorderSubtle    := RGB(44, 88, 116);
      Result.BorderHighlight := AVROX_OCEAN_END;
      Result.SidebarActiveBg := BlendColors(Result.SidebarBg, AVROX_OCEAN_START, 0.42);
    end
    else if Mode = atmCustom then
    begin
      Result.WindowBg        := BlendColors(RGB(20, 22, 29), Result.GradientEnd, 0.14);
      Result.TitleBarBg      := BlendColors(RGB(18, 20, 28), Result.GradientStart, 0.18);
      Result.SidebarBg       := BlendColors(RGB(25, 28, 37), Result.GradientStart, 0.12);
      Result.SurfaceBg       := BlendColors(RGB(22, 25, 34), Result.GradientMid, 0.10);
      Result.CardBg          := BlendColors(RGB(34, 38, 50), Result.GradientMid, 0.14);
      Result.BorderHighlight := Result.GradientStart;
      Result.SidebarActiveBg := BlendColors(Result.SidebarBg, Result.Accent, 0.40);
    end;
  end
  else
  begin
    Result.WindowBg        := RGB(240, 244, 250);
    Result.TitleBarBg      := RGB(228, 234, 244);
    Result.SidebarBg       := RGB(232, 237, 246);
    Result.SidebarActiveBg := BlendColors(Result.SidebarBg, Result.Accent, 0.18);
    Result.SurfaceBg       := RGB(244, 247, 252);
    Result.CardBg          := RGB(255, 255, 255);
    Result.CardAltBg       := RGB(242, 246, 252);
    Result.CardHoverBg     := RGB(236, 242, 250);
    Result.InputBg         := RGB(255, 255, 255);

    Result.BorderSubtle    := RGB(210, 218, 230);
    Result.BorderHighlight := BlendColors(RGB(180, 192, 212), Result.Accent, 0.35);

    Result.TextPrimary     := RGB(20, 24, 32);
    Result.TextSecondary   := RGB(70, 78, 94);
    Result.TextMuted       := RGB(110, 118, 134);

    Result.AccentSoftBg    := BlendColors(Result.CardBg, Result.Accent, 0.14);

    Result.StatusSuccess   := RGB(16, 124, 65);
    Result.StatusSuccessBg := RGB(225, 245, 233);
    Result.StatusWarning   := RGB(154, 103, 0);
    Result.StatusWarningBg := RGB(254, 243, 199);
    Result.StatusError     := RGB(196, 43, 28);
    Result.StatusErrorBg   := RGB(254, 226, 226);

    if Mode = atmGlass then
    begin
      Result.WindowBg        := RGB(228, 237, 252);
      Result.TitleBarBg      := RGB(210, 224, 247);
      Result.SidebarBg       := RGB(216, 229, 250);
      Result.SurfaceBg       := RGB(234, 242, 254);
      Result.CardBg          := RGB(246, 250, 255);
      Result.CardAltBg       := RGB(236, 244, 255);
      Result.CardHoverBg     := RGB(204, 222, 249);
      Result.InputBg         := RGB(255, 255, 255);
      Result.BorderSubtle    := RGB(178, 202, 236);
      Result.BorderHighlight := RGB(96, 165, 250);
      Result.SidebarActiveBg := RGB(188, 214, 252);
    end
    else if Mode = atmCustom then
    begin
      Result.TitleBarBg      := BlendColors(Result.TitleBarBg, Result.GradientStart, 0.18);
      Result.SidebarBg       := BlendColors(Result.SidebarBg, Result.GradientStart, 0.10);
      Result.BorderHighlight := Result.GradientStart;
    end;
  end;
end;

end.
