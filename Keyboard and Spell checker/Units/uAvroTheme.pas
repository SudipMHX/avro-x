{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uAvroTheme;

interface

uses
  Winapi.Windows,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  System.SysUtils,
  System.Classes,
  System.Generics.Collections,
  Vcl.Graphics,
  Vcl.Forms,
  Vcl.Controls,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Themes,
  Vcl.Styles,
  uDesignTokens,
  uGlassBackdrop;

type
  TAvroThemeChangedProc = procedure of object;

  TAvroThemeManager = class
    private
      FMode:                TAvroThemeMode;
      FWindowEffect:        TAvroWindowEffect;
      FCornerRadius:        TAvroCornerRadius;
      FAccentColor:         TColor;
      FGradientStart:       TColor;
      FGradientEnd:         TColor;
      FTransparencyEnabled: Boolean;
      FGlassOpacity:        Byte;
      FReducedMotionPref:   string;
      FDensity:             TAvroUIDensity;
      FFontScalePct:        Integer;
      FPalette:             TAvroThemePalette;
      FListeners:           TList<TAvroThemeChangedProc>;

      procedure RebuildPalette;
      procedure ApplyVCLStyle;
      procedure NotifyListeners;
    public
      constructor Create;
      destructor Destroy; override;

      procedure LoadFromSettings;
      procedure SyncToSettings;
      procedure NotifySystemThemeChanged;

      procedure SetThemeMode(const Value: TAvroThemeMode);
      procedure SetWindowEffect(const Value: TAvroWindowEffect);
      procedure SetCornerRadius(const Value: TAvroCornerRadius);
      procedure SetAccentColor(const Value: TColor);
      procedure SetGradientColors(const StartCol, EndCol: TColor);
      procedure SetTransparencyEnabled(const Value: Boolean);
      procedure SetGlassOpacity(const Value: Byte);
      procedure SetReducedMotionPref(const Value: string);
      procedure SetDensity(const Value: TAvroUIDensity);
      procedure SetFontScalePct(const Value: Integer);

      procedure RegisterListener(const Proc: TAvroThemeChangedProc);
      procedure UnregisterListener(const Proc: TAvroThemeChangedProc);

      function ApplyFormChrome(const AForm: TForm; const TransientAcrylic: Boolean = False): string;
      procedure ApplyThemeToControlTree(const Root: TWinControl);
      procedure Card2050Paint(Sender: TObject);
      procedure StyleCard(const APanel: TPanel; const UseAltBg: Boolean = False);
      procedure StyleLabel(const ALabel: TLabel; const Tone: Integer = 0);

      function EffectiveReducedMotion: Boolean;
      function ModeToSettingString(const M: TAvroThemeMode): string;
      function SettingStringToMode(const S: string): TAvroThemeMode;

      property Mode: TAvroThemeMode read FMode write SetThemeMode;
      property WindowEffect: TAvroWindowEffect read FWindowEffect write SetWindowEffect;
      property CornerRadius: TAvroCornerRadius read FCornerRadius write SetCornerRadius;
      property AccentColor: TColor read FAccentColor write SetAccentColor;
      property GradientStart: TColor read FGradientStart;
      property GradientEnd: TColor read FGradientEnd;
      property TransparencyEnabled: Boolean read FTransparencyEnabled write SetTransparencyEnabled;
      property GlassOpacity: Byte read FGlassOpacity write SetGlassOpacity;
      property ReducedMotionPref: string read FReducedMotionPref write SetReducedMotionPref;
      property Density: TAvroUIDensity read FDensity write SetDensity;
      property FontScalePct: Integer read FFontScalePct write SetFontScalePct;
      property Palette: TAvroThemePalette read FPalette;
  end;

function AvroTheme: TAvroThemeManager;

procedure DrawGradientSurface(const Canvas: TCanvas; const R: TRect;
  const StartCol, EndCol: TColor; const AlphaStart: Byte = 255; const AlphaEnd: Byte = 255);
procedure DrawGradientBorder(const Canvas: TCanvas; const R: TRect;
  const StartCol, EndCol: TColor; const Radius: Single = 8.0);
procedure DrawVectorMicIcon(const Canvas: TCanvas; const R: TRect;
  const IconColor: TColor; const IsActive: Boolean; const AccentDot: TColor);
procedure DrawVectorGearIcon(const Canvas: TCanvas; const R: TRect; const IconColor: TColor);
procedure DrawRoundedPill(const Canvas: TCanvas; const R: TRect;
  const FillCol, BorderCol: TColor; const Radius: Single = 7.0);
procedure Draw2050GlassCapsule(const Canvas: TCanvas; const R: TRect;
  const BaseCol, GradStart, GradEnd, BorderCol: TColor;
  const UseGradient, IsDark: Boolean; const Radius: Single = 10.0);

implementation

uses
  uRegistrySettings;

var
  GThemeManager: TAvroThemeManager = nil;

function ColorToGP(const C: TColor; const Alpha: Byte = 255): TGPColor;
var
  RGBVal: LongInt;
begin
  RGBVal := ColorToRGB(C);
  Result := MakeColor(Alpha, GetRValue(RGBVal), GetGValue(RGBVal), GetBValue(RGBVal));
end;

procedure DrawGradientSurface(const Canvas: TCanvas; const R: TRect;
  const StartCol, EndCol: TColor; const AlphaStart, AlphaEnd: Byte);
var
  G: TGPGraphics;
  Brush: TGPLinearGradientBrush;
  GPR: TGPRectF;
begin
  if (Canvas = nil) or (R.Width <= 0) or (R.Height <= 0) then
    Exit;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeHighQuality);
    GPR := MakeRect(Single(R.Left), Single(R.Top), Single(R.Width), Single(R.Height));
    Brush := TGPLinearGradientBrush.Create(
      MakePoint(GPR.X, GPR.Y),
      MakePoint(GPR.X + GPR.Width, GPR.Y + GPR.Height),
      ColorToGP(StartCol, AlphaStart),
      ColorToGP(EndCol, AlphaEnd));
    try
      G.FillRectangle(Brush, GPR);
    finally
      Brush.Free;
    end;
  finally
    G.Free;
  end;
end;

procedure DrawGradientBorder(const Canvas: TCanvas; const R: TRect;
  const StartCol, EndCol: TColor; const Radius: Single);
var
  G: TGPGraphics;
  Brush: TGPLinearGradientBrush;
  Pen: TGPPen;
  Path: TGPGraphicsPath;
  X, Y, W, H, D: Single;
begin
  if (Canvas = nil) or (R.Width <= 4) or (R.Height <= 4) then
    Exit;

  X := R.Left + 0.5;
  Y := R.Top + 0.5;
  W := R.Width - 1.5;
  H := R.Height - 1.5;
  D := Radius * 2;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeAntiAlias);
    Path := TGPGraphicsPath.Create;
    try
      Path.AddArc(X, Y, D, D, 180, 90);
      Path.AddArc(X + W - D, Y, D, D, 270, 90);
      Path.AddArc(X + W - D, Y + H - D, D, D, 0, 90);
      Path.AddArc(X, Y + H - D, D, D, 90, 90);
      Path.CloseFigure;

      Brush := TGPLinearGradientBrush.Create(
        MakePoint(X, Y),
        MakePoint(X + W, Y + H),
        ColorToGP(StartCol, 175),
        ColorToGP(EndCol, 175));
      try
        Pen := TGPPen.Create(Brush, 1.2);
        try
          G.DrawPath(Pen, Path);
        finally
          Pen.Free;
        end;
      finally
        Brush.Free;
      end;
    finally
      Path.Free;
    end;
  finally
    G.Free;
  end;
end;

procedure DrawVectorMicIcon(const Canvas: TCanvas; const R: TRect;
  const IconColor: TColor; const IsActive: Boolean; const AccentDot: TColor);
var
  G: TGPGraphics;
  Pen: TGPPen;
  Brush: TGPSolidBrush;
  CX, CY, Scale: Single;
  CapRect, ArcRect: TGPRectF;
begin
  if (Canvas = nil) or (R.Width <= 0) or (R.Height <= 0) then
    Exit;

  CX := R.Left + R.Width / 2.0;
  CY := R.Top + R.Height / 2.0;
  if R.Width < R.Height then
    Scale := R.Width / 20.0
  else
    Scale := R.Height / 20.0;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeAntiAlias);

    Brush := TGPSolidBrush.Create(ColorToGP(IconColor, 240));
    Pen := TGPPen.Create(ColorToGP(IconColor, 240), 1.6 * Scale);
    try
      // Capsule head
      CapRect := MakeRect(CX - 2.6 * Scale, CY - 6.2 * Scale, 5.2 * Scale, 8.4 * Scale);
      G.FillRectangle(Brush, MakeRect(CapRect.X + 0.4 * Scale, CapRect.Y + 1.5 * Scale,
        CapRect.Width - 0.8 * Scale, CapRect.Height - 3.0 * Scale));
      G.FillEllipse(Brush, CapRect.X + 0.4 * Scale, CapRect.Y,
        CapRect.Width - 0.8 * Scale, CapRect.Width - 0.8 * Scale);
      G.FillEllipse(Brush, CapRect.X + 0.4 * Scale, CapRect.Y + CapRect.Height - (CapRect.Width - 0.8 * Scale),
        CapRect.Width - 0.8 * Scale, CapRect.Width - 0.8 * Scale);

      // Cradle arc
      ArcRect := MakeRect(CX - 5.0 * Scale, CY - 3.6 * Scale, 10.0 * Scale, 8.4 * Scale);
      G.DrawArc(Pen, ArcRect, 0, 180);

      // Stem + base
      G.DrawLine(Pen, CX, CY + 4.8 * Scale, CX, CY + 7.2 * Scale);
      G.DrawLine(Pen, CX - 3.0 * Scale, CY + 7.2 * Scale, CX + 3.0 * Scale, CY + 7.2 * Scale);
    finally
      Pen.Free;
      Brush.Free;
    end;

    if IsActive then
    begin
      Brush := TGPSolidBrush.Create(ColorToGP(AccentDot, 255));
      try
        G.FillEllipse(Brush, MakeRect(R.Right - 6.5 * Scale, R.Top + 2.0 * Scale,
          4.5 * Scale, 4.5 * Scale));
      finally
        Brush.Free;
      end;
    end;
  finally
    G.Free;
  end;
end;

procedure DrawVectorGearIcon(const Canvas: TCanvas; const R: TRect; const IconColor: TColor);
var
  G: TGPGraphics;
  Pen: TGPPen;
  CX, CY, Scale, Rad, InnerR, OuterR, Ang: Single;
  I: Integer;
begin
  if (Canvas = nil) or (R.Width <= 0) or (R.Height <= 0) then
    Exit;

  CX := R.Left + R.Width / 2.0;
  CY := R.Top + R.Height / 2.0;
  if R.Width < R.Height then
    Scale := R.Width / 20.0
  else
    Scale := R.Height / 20.0;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeAntiAlias);
    Pen := TGPPen.Create(ColorToGP(IconColor, 240), 1.65 * Scale);
    try
      // Center hole and main gear ring
      Rad := 2.4 * Scale;
      G.DrawEllipse(Pen, CX - Rad, CY - Rad, Rad * 2.0, Rad * 2.0);

      InnerR := 4.8 * Scale;
      OuterR := 7.2 * Scale;
      G.DrawEllipse(Pen, CX - InnerR, CY - InnerR, InnerR * 2.0, InnerR * 2.0);

      for I := 0 to 7 do
      begin
        Ang := I * (Pi / 4.0);
        G.DrawLine(Pen,
          CX + Cos(Ang) * InnerR, CY + Sin(Ang) * InnerR,
          CX + Cos(Ang) * OuterR, CY + Sin(Ang) * OuterR);
      end;
    finally
      Pen.Free;
    end;
  finally
    G.Free;
  end;
end;

procedure DrawRoundedPill(const Canvas: TCanvas; const R: TRect;
  const FillCol, BorderCol: TColor; const Radius: Single);
var
  G: TGPGraphics;
  Path: TGPGraphicsPath;
  Brush: TGPSolidBrush;
  Pen: TGPPen;
  X, Y, W, H, D: Single;
begin
  if (Canvas = nil) or (R.Width <= 2) or (R.Height <= 2) then
    Exit;

  X := R.Left + 0.5;
  Y := R.Top + 0.5;
  W := R.Width - 1.5;
  H := R.Height - 1.5;
  D := Radius * 2.0;
  if D > H then D := H;
  if D > W then D := W;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeAntiAlias);
    Path := TGPGraphicsPath.Create;
    try
      Path.AddArc(X, Y, D, D, 180, 90);
      Path.AddArc(X + W - D, Y, D, D, 270, 90);
      Path.AddArc(X + W - D, Y + H - D, D, D, 0, 90);
      Path.AddArc(X, Y + H - D, D, D, 90, 90);
      Path.CloseFigure;

      Brush := TGPSolidBrush.Create(ColorToGP(FillCol, 248));
      try
        G.FillPath(Brush, Path);
      finally
        Brush.Free;
      end;

      if BorderCol <> clNone then
      begin
        Pen := TGPPen.Create(ColorToGP(BorderCol, 200), 1.0);
        try
          G.DrawPath(Pen, Path);
        finally
          Pen.Free;
        end;
      end;
    finally
      Path.Free;
    end;
  finally
    G.Free;
  end;
end;

procedure Draw2050GlassCapsule(const Canvas: TCanvas; const R: TRect;
  const BaseCol, GradStart, GradEnd, BorderCol: TColor;
  const UseGradient, IsDark: Boolean; const Radius: Single);
var
  G: TGPGraphics;
  Path, SheenPath: TGPGraphicsPath;
  DepthBrush, SheenBrush: TGPLinearGradientBrush;
  Pen: TGPPen;
  GradPenBrush: TGPLinearGradientBrush;
  X, Y, W, H, D, HalfH: Single;
  TopCol, BotCol: TColor;
  SheenAlpha: Byte;
begin
  if (Canvas = nil) or (R.Width <= 4) or (R.Height <= 4) then
    Exit;

  X := R.Left + 0.5;
  Y := R.Top + 0.5;
  W := R.Width - 1.5;
  H := R.Height - 1.5;
  D := Radius * 2.0;
  if D > H then D := H;
  if D > W then D := W;

  if UseGradient then
  begin
    TopCol := BlendColors(BaseCol, GradStart, 0.14);
    BotCol := BlendColors(BaseCol, GradEnd, 0.18);
  end
  else
  begin
    TopCol := BaseCol;
    if IsDark then
      BotCol := AdjustColorBrightness(BaseCol, -6)
    else
      BotCol := AdjustColorBrightness(BaseCol, -4);
  end;

  G := TGPGraphics.Create(Canvas.Handle);
  try
    G.SetSmoothingMode(SmoothingModeAntiAlias);
    Path := TGPGraphicsPath.Create;
    try
      Path.AddArc(X, Y, D, D, 180, 90);
      Path.AddArc(X + W - D, Y, D, D, 270, 90);
      Path.AddArc(X + W - D, Y + H - D, D, D, 0, 90);
      Path.AddArc(X, Y + H - D, D, D, 90, 90);
      Path.CloseFigure;

      DepthBrush := TGPLinearGradientBrush.Create(
        MakePoint(X, Y),
        MakePoint(X + W, Y + H),
        ColorToGP(TopCol, 248),
        ColorToGP(BotCol, 248));
      try
        G.FillPath(DepthBrush, Path);
      finally
        DepthBrush.Free;
      end;

      // Upper 42% specular glass sheen
      HalfH := H * 0.44;
      if HalfH > 6.0 then
      begin
        if IsDark then SheenAlpha := 18 else SheenAlpha := 72;
        SheenPath := TGPGraphicsPath.Create;
        try
          SheenPath.AddArc(X + 1.0, Y + 1.0, D, D, 180, 90);
          SheenPath.AddArc(X + W - D - 1.0, Y + 1.0, D, D, 270, 90);
          SheenPath.AddLine(X + W - 1.0, Y + HalfH, X + 1.0, Y + HalfH);
          SheenPath.CloseFigure;

          SheenBrush := TGPLinearGradientBrush.Create(
            MakePoint(X, Y),
            MakePoint(X, Y + HalfH),
            MakeColor(SheenAlpha, 255, 255, 255),
            MakeColor(0, 255, 255, 255));
          try
            G.FillPath(SheenBrush, SheenPath);
          finally
            SheenBrush.Free;
          end;
        finally
          SheenPath.Free;
        end;
      end;

      // 1px precision border (gradient on Glass/Aurora/Ocean/Custom, highlight otherwise)
      if UseGradient then
      begin
        GradPenBrush := TGPLinearGradientBrush.Create(
          MakePoint(X, Y),
          MakePoint(X + W, Y + H),
          ColorToGP(GradStart, 185),
          ColorToGP(GradEnd, 185));
        try
          Pen := TGPPen.Create(GradPenBrush, 1.15);
          try
            G.DrawPath(Pen, Path);
          finally
            Pen.Free;
          end;
        finally
          GradPenBrush.Free;
        end;
      end
      else
      begin
        Pen := TGPPen.Create(ColorToGP(BorderCol, 195), 1.0);
        try
          G.DrawPath(Pen, Path);
        finally
          Pen.Free;
        end;
      end;
    finally
      Path.Free;
    end;
  finally
    G.Free;
  end;
end;

function AvroTheme: TAvroThemeManager;
begin
  if GThemeManager = nil then
    GThemeManager := TAvroThemeManager.Create;
  Result := GThemeManager;
end;

{ TAvroThemeManager }

constructor TAvroThemeManager.Create;
begin
  inherited Create;
  FListeners := TList<TAvroThemeChangedProc>.Create;
  FMode := atmAdaptive;
  FWindowEffect := aweAuto;
  FCornerRadius := acrRound;
  FAccentColor := AVROX_DEFAULT_ACCENT;
  FGradientStart := AVROX_AURORA_START;
  FGradientEnd := AVROX_AURORA_END;
  FTransparencyEnabled := True;
  FGlassOpacity := 234;
  FReducedMotionPref := 'SYSTEM';
  FDensity := audComfortable;
  FFontScalePct := 100;
  RebuildPalette;
end;

destructor TAvroThemeManager.Destroy;
begin
  FreeAndNil(FListeners);
  inherited Destroy;
end;

procedure TAvroThemeManager.RebuildPalette;
begin
  FPalette := BuildAvroPalette(FMode, FWindowEffect, FCornerRadius,
    FAccentColor, FGradientStart, FGradientEnd, FTransparencyEnabled, FGlassOpacity);
end;

procedure TAvroThemeManager.ApplyVCLStyle;
var
  StyleName: string;
begin
  if FPalette.IsDark then
    StyleName := 'Windows10 Dark'
  else
    StyleName := 'Windows10';

  if (TStyleManager.ActiveStyle = nil) or (not SameText(TStyleManager.ActiveStyle.Name, StyleName)) then
    TStyleManager.TrySetStyle(StyleName, False);
end;

procedure TAvroThemeManager.NotifyListeners;
var
  I: Integer;
begin
  for I := FListeners.Count - 1 downto 0 do
  begin
    if Assigned(FListeners[I]) then
      FListeners[I]();
  end;
end;

function TAvroThemeManager.ModeToSettingString(const M: TAvroThemeMode): string;
begin
  case M of
    atmLight:   Result := 'LIGHT';
    atmDark:    Result := 'DARK';
    atmMica:    Result := 'MICA';
    atmAcrylic: Result := 'ACRYLIC';
    atmGlass:   Result := 'GLASS';
    atmAurora:  Result := 'AURORA';
    atmOcean:   Result := 'OCEAN';
    atmCustom:  Result := 'CUSTOM';
  else
    Result := 'ADAPTIVE';
  end;
end;

function TAvroThemeManager.SettingStringToMode(const S: string): TAvroThemeMode;
var
  U: string;
begin
  U := UpperCase(Trim(S));
  if U = 'LIGHT' then
    Result := atmLight
  else if U = 'DARK' then
    Result := atmDark
  else if U = 'MICA' then
    Result := atmMica
  else if (U = 'ACRYLIC') or (U = 'LIQUID_GLASS') then
    Result := atmAcrylic
  else if (U = 'GLASS') or (U = 'GLASSMORPHISM') then
    Result := atmGlass
  else if U = 'AURORA' then
    Result := atmAurora
  else if U = 'OCEAN' then
    Result := atmOcean
  else if U = 'CUSTOM' then
    Result := atmCustom
  else
    Result := atmAdaptive;
end;

procedure TAvroThemeManager.LoadFromSettings;
var
  Eff, Cor: string;
begin
  FMode := SettingStringToMode(AvroXThemeMode);
  FAccentColor := HexRGBToColor(AvroXAccentColor, AVROX_DEFAULT_ACCENT);
  FGradientStart := HexRGBToColor(AvroXGradientStart, AVROX_AURORA_START);
  FGradientEnd := HexRGBToColor(AvroXGradientEnd, AVROX_AURORA_END);

  Eff := UpperCase(Trim(AvroXWindowEffect));
  if Eff = 'MICA' then FWindowEffect := aweMica
  else if Eff = 'MICA_ALT' then FWindowEffect := aweMicaAlt
  else if Eff = 'ACRYLIC' then FWindowEffect := aweAcrylic
  else if Eff = 'NONE' then FWindowEffect := aweNone
  else FWindowEffect := aweAuto;

  Cor := UpperCase(Trim(AvroXCornerRadius));
  if Cor = 'ROUNDSMALL' then FCornerRadius := acrRoundSmall
  else if Cor = 'NONE' then FCornerRadius := acrNone
  else FCornerRadius := acrRound;

  FTransparencyEnabled := UpperCase(AvroXGlassTransparency) <> 'NO';
  FGlassOpacity := Byte(StrToIntDef(AvroXGlassOpacity, 234));
  if FGlassOpacity < 185 then
    FGlassOpacity := 185;
  FReducedMotionPref := UpperCase(Trim(AvroXReducedMotion));
  if (FReducedMotionPref <> 'YES') and (FReducedMotionPref <> 'NO') then
    FReducedMotionPref := 'SYSTEM';

  if UpperCase(AvroXUIDensity) = 'COMPACT' then
    FDensity := audCompact
  else
    FDensity := audComfortable;

  FFontScalePct := StrToIntDef(AvroXFontScale, 100);
  if FFontScalePct < 90 then FFontScalePct := 90
  else if FFontScalePct > 130 then FFontScalePct := 130;

  RebuildPalette;
  ApplyVCLStyle;
  NotifyListeners;
end;

procedure TAvroThemeManager.SyncToSettings;
begin
  AvroXThemeMode := ModeToSettingString(FMode);
  AvroXAccentColor := ColorToHexRGB(FAccentColor);
  AvroXGradientStart := ColorToHexRGB(FGradientStart);
  AvroXGradientEnd := ColorToHexRGB(FGradientEnd);

  case FWindowEffect of
    aweMica:    AvroXWindowEffect := 'MICA';
    aweMicaAlt: AvroXWindowEffect := 'MICA_ALT';
    aweAcrylic: AvroXWindowEffect := 'ACRYLIC';
    aweNone:    AvroXWindowEffect := 'NONE';
  else
    AvroXWindowEffect := 'AUTO';
  end;

  case FCornerRadius of
    acrRoundSmall: AvroXCornerRadius := 'ROUNDSMALL';
    acrNone:       AvroXCornerRadius := 'NONE';
  else
    AvroXCornerRadius := 'ROUND';
  end;

  if FTransparencyEnabled then
    AvroXGlassTransparency := 'YES'
  else
    AvroXGlassTransparency := 'NO';
  AvroXGlassOpacity := IntToStr(FGlassOpacity);
  AvroXReducedMotion := FReducedMotionPref;
  if FDensity = audCompact then
    AvroXUIDensity := 'COMPACT'
  else
    AvroXUIDensity := 'COMFORTABLE';
  AvroXFontScale := IntToStr(FFontScalePct);
end;

procedure TAvroThemeManager.NotifySystemThemeChanged;
begin
  RebuildPalette;
  ApplyVCLStyle;
  NotifyListeners;
end;

procedure TAvroThemeManager.SetThemeMode(const Value: TAvroThemeMode);
begin
  if FMode <> Value then
  begin
    FMode := Value;
    RebuildPalette;
    ApplyVCLStyle;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetWindowEffect(const Value: TAvroWindowEffect);
begin
  if FWindowEffect <> Value then
  begin
    FWindowEffect := Value;
    RebuildPalette;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetCornerRadius(const Value: TAvroCornerRadius);
begin
  if FCornerRadius <> Value then
  begin
    FCornerRadius := Value;
    RebuildPalette;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetAccentColor(const Value: TColor);
begin
  if FAccentColor <> Value then
  begin
    FAccentColor := Value;
    RebuildPalette;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetGradientColors(const StartCol, EndCol: TColor);
begin
  FGradientStart := StartCol;
  FGradientEnd := EndCol;
  RebuildPalette;
  SyncToSettings;
  NotifyListeners;
end;

procedure TAvroThemeManager.SetTransparencyEnabled(const Value: Boolean);
begin
  if FTransparencyEnabled <> Value then
  begin
    FTransparencyEnabled := Value;
    RebuildPalette;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetGlassOpacity(const Value: Byte);
var
  Clamped: Byte;
begin
  if Value < 185 then
    Clamped := 185
  else
    Clamped := Value;

  if FGlassOpacity <> Clamped then
  begin
    FGlassOpacity := Clamped;
    RebuildPalette;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetReducedMotionPref(const Value: string);
var
  U: string;
begin
  U := UpperCase(Trim(Value));
  if (U <> 'YES') and (U <> 'NO') then
    U := 'SYSTEM';
  if FReducedMotionPref <> U then
  begin
    FReducedMotionPref := U;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetDensity(const Value: TAvroUIDensity);
begin
  if FDensity <> Value then
  begin
    FDensity := Value;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.SetFontScalePct(const Value: Integer);
var
  Clamped: Integer;
begin
  Clamped := Value;
  if Clamped < 90 then Clamped := 90
  else if Clamped > 130 then Clamped := 130;

  if FFontScalePct <> Clamped then
  begin
    FFontScalePct := Clamped;
    SyncToSettings;
    NotifyListeners;
  end;
end;

procedure TAvroThemeManager.RegisterListener(const Proc: TAvroThemeChangedProc);
begin
  if FListeners.IndexOf(Proc) < 0 then
    FListeners.Add(Proc);
end;

procedure TAvroThemeManager.UnregisterListener(const Proc: TAvroThemeChangedProc);
begin
  if FListeners <> nil then
    FListeners.Remove(Proc);
end;

function TAvroThemeManager.ApplyFormChrome(const AForm: TForm; const TransientAcrylic: Boolean): string;
var
  Kind: TGlassBackdropKind;
begin
  if AForm = nil then
    Exit('');

  AForm.StyleElements := [];
  AForm.Color := FPalette.WindowBg;
  AForm.Font.Color := FPalette.TextPrimary;
  ApplyThemeToControlTree(AForm);

  if not FPalette.UseGlassBackdrop then
    Kind := gbkNone
  else if TransientAcrylic then
    Kind := gbkAcrylic
  else
  begin
    case FPalette.WindowEffect of
      aweAcrylic: Kind := gbkAcrylic;
      aweMicaAlt: Kind := gbkTabbedMica;
      aweNone:    Kind := gbkNone;
    else
      Kind := gbkMica;
    end;
  end;

  Result := ApplyWindowBackdrop(AForm, Kind, FPalette.CornerRadius, FPalette.IsDark,
    FPalette.BorderHighlight, FPalette.WindowBg, FPalette.GlassAlpha, FPalette.UseGlassBackdrop);
end;

procedure TAvroThemeManager.ApplyThemeToControlTree(const Root: TWinControl);
var
  I: Integer;
  C: TControl;
begin
  if Root = nil then
    Exit;

  for I := 0 to Root.ControlCount - 1 do
  begin
    C := Root.Controls[I];
    if (C is TPanel) or (C is TScrollBox) then
    begin
      C.StyleElements := [];
      if C is TPanel then
      begin
        TPanel(C).ParentBackground := False;
        TPanel(C).Font.Color := FPalette.TextPrimary;
      end;
    end
    else if C is TLabel then
    begin
      C.StyleElements := [];
      TLabel(C).ShowAccelChar := False;
      if TLabel(C).Font.Color = clGrayText then
        TLabel(C).Font.Color := FPalette.TextSecondary
      else
        TLabel(C).Font.Color := FPalette.TextPrimary;
    end;

    if C is TWinControl then
      ApplyThemeToControlTree(TWinControl(C));
  end;
end;

procedure TAvroThemeManager.Card2050Paint(Sender: TObject);
var
  PB: TPaintBox;
  C: TCanvas;
  R: TRect;
  BaseCol: TColor;
  BarTop, BarBot, BarW, BarX: Integer;
  G: TGPGraphics;
  AccentBrush: TGPSolidBrush;
begin
  if not (Sender is TPaintBox) then
    Exit;
  PB := TPaintBox(Sender);
  C := PB.Canvas;
  R := PB.ClientRect;
  if (R.Width <= 4) or (R.Height <= 4) then
    Exit;

  if PB.Tag = 1 then
    BaseCol := FPalette.CardAltBg
  else
    BaseCol := FPalette.CardBg;

  C.Brush.Color := FPalette.SurfaceBg;
  C.FillRect(R);

  Draw2050GlassCapsule(C, R, BaseCol, FPalette.GradientStart, FPalette.GradientEnd,
    FPalette.BorderHighlight, FPalette.UseGradient, FPalette.IsDark, 10.0);

  // Subtle glowing vertical indicator pill beside card header
  BarX := R.Left + MulDiv(8, PB.CurrentPPI, 96);
  BarW := MulDiv(3, PB.CurrentPPI, 96);
  BarTop := R.Top + MulDiv(14, PB.CurrentPPI, 96);
  BarBot := BarTop + MulDiv(16, PB.CurrentPPI, 96);
  if BarBot < R.Bottom - 6 then
  begin
    G := TGPGraphics.Create(C.Handle);
    try
      G.SetSmoothingMode(SmoothingModeAntiAlias);
      AccentBrush := TGPSolidBrush.Create(ColorToGP(FPalette.Accent, 235));
      try
        G.FillRectangle(AccentBrush, MakeRect(Single(BarX), Single(BarTop), Single(BarW), Single(BarBot - BarTop)));
      finally
        AccentBrush.Free;
      end;
    finally
      G.Free;
    end;
  end;
end;

procedure TAvroThemeManager.StyleCard(const APanel: TPanel; const UseAltBg: Boolean);
var
  PB: TPaintBox;
begin
  if APanel = nil then
    Exit;
  APanel.StyleElements := [];
  APanel.ParentBackground := False;
  APanel.BorderStyle := bsNone;
  APanel.BevelInner := bvNone;
  APanel.BevelOuter := bvNone;
  APanel.BevelKind := bkNone;
  if UseAltBg then
    APanel.Color := FPalette.CardAltBg
  else
    APanel.Color := FPalette.CardBg;
  APanel.Font.Color := FPalette.TextPrimary;

  PB := TPaintBox(APanel.FindComponent('pb2050CardBg'));
  if PB = nil then
  begin
    PB := TPaintBox.Create(APanel);
    PB.Name := 'pb2050CardBg';
    PB.Parent := APanel;
    PB.Align := alClient;
    PB.OnPaint := Card2050Paint;
  end;
  if UseAltBg then
    PB.Tag := 1
  else
    PB.Tag := 0;
  PB.SendToBack;
  PB.Invalidate;

  ApplyThemeToControlTree(APanel);
end;

procedure TAvroThemeManager.StyleLabel(const ALabel: TLabel; const Tone: Integer);
begin
  if ALabel = nil then
    Exit;
  ALabel.StyleElements := [];
  ALabel.ShowAccelChar := False;
  ALabel.Transparent := True;
  case Tone of
    1: ALabel.Font.Color := FPalette.TextSecondary;
    2: ALabel.Font.Color := FPalette.TextMuted;
  else
    ALabel.Font.Color := FPalette.TextPrimary;
  end;
end;

function TAvroThemeManager.EffectiveReducedMotion: Boolean;
begin
  Result := IsReducedMotionPreferred(FReducedMotionPref);
end;

initialization

finalization
  FreeAndNil(GThemeManager);

end.
