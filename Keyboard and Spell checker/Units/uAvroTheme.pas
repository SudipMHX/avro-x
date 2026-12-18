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
      FAccentColor:         TColor;
      FTransparencyEnabled: Boolean;
      FGlassOpacity:        Byte;
      FReducedMotionPref:   string;
      FDensity:             TAvroUIDensity;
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
      procedure SetAccentColor(const Value: TColor);
      procedure SetTransparencyEnabled(const Value: Boolean);
      procedure SetGlassOpacity(const Value: Byte);
      procedure SetReducedMotionPref(const Value: string);
      procedure SetDensity(const Value: TAvroUIDensity);

      procedure RegisterListener(const Proc: TAvroThemeChangedProc);
      procedure UnregisterListener(const Proc: TAvroThemeChangedProc);

      function ApplyFormChrome(const AForm: TForm; const TransientAcrylic: Boolean = False): string;
      procedure StyleCard(const APanel: TPanel; const UseAltBg: Boolean = False);
      procedure StyleLabel(const ALabel: TLabel; const Tone: Integer = 0); // 0=Primary, 1=Secondary, 2=Muted

      function EffectiveReducedMotion: Boolean;
      function ModeToSettingString(const M: TAvroThemeMode): string;
      function SettingStringToMode(const S: string): TAvroThemeMode;

      property Mode: TAvroThemeMode read FMode write SetThemeMode;
      property AccentColor: TColor read FAccentColor write SetAccentColor;
      property TransparencyEnabled: Boolean read FTransparencyEnabled write SetTransparencyEnabled;
      property GlassOpacity: Byte read FGlassOpacity write SetGlassOpacity;
      property ReducedMotionPref: string read FReducedMotionPref write SetReducedMotionPref;
      property Density: TAvroUIDensity read FDensity write SetDensity;
      property Palette: TAvroThemePalette read FPalette;
  end;

function AvroTheme: TAvroThemeManager;

implementation

uses
  uRegistrySettings;

var
  GThemeManager: TAvroThemeManager = nil;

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
  FAccentColor := AVROX_DEFAULT_ACCENT;
  FTransparencyEnabled := True;
  FGlassOpacity := 234;
  FReducedMotionPref := 'SYSTEM';
  FDensity := audComfortable;
  RebuildPalette;
end;

destructor TAvroThemeManager.Destroy;
begin
  FreeAndNil(FListeners);
  inherited Destroy;
end;

procedure TAvroThemeManager.RebuildPalette;
begin
  FPalette := BuildAvroPalette(FMode, FAccentColor, FTransparencyEnabled, FGlassOpacity);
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
    atmLight:       Result := 'LIGHT';
    atmDark:        Result := 'DARK';
    atmLiquidGlass: Result := 'LIQUID_GLASS';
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
  else if U = 'LIQUID_GLASS' then
    Result := atmLiquidGlass
  else
    Result := atmAdaptive;
end;

procedure TAvroThemeManager.LoadFromSettings;
begin
  FMode := SettingStringToMode(AvroXThemeMode);
  FAccentColor := HexRGBToColor(AvroXAccentColor, AVROX_DEFAULT_ACCENT);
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

  RebuildPalette;
  ApplyVCLStyle;
  NotifyListeners;
end;

procedure TAvroThemeManager.SyncToSettings;
begin
  AvroXThemeMode := ModeToSettingString(FMode);
  AvroXAccentColor := ColorToHexRGB(FAccentColor);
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

  AForm.Color := FPalette.WindowBg;
  AForm.Font.Color := FPalette.TextPrimary;

  if not FPalette.UseGlassBackdrop then
    Kind := gbkNone
  else if TransientAcrylic or (FMode = atmLiquidGlass) then
    Kind := gbkAcrylic
  else
    Kind := gbkMica;

  Result := ApplyWindowBackdrop(AForm, Kind, FPalette.IsDark, FPalette.WindowBg,
    FPalette.GlassAlpha, FPalette.UseGlassBackdrop);
end;

procedure TAvroThemeManager.StyleCard(const APanel: TPanel; const UseAltBg: Boolean);
begin
  if APanel = nil then
    Exit;
  APanel.ParentBackground := False;
  APanel.BevelOuter := bvNone;
  APanel.BevelInner := bvNone;
  if UseAltBg then
    APanel.Color := FPalette.CardAltBg
  else
    APanel.Color := FPalette.CardBg;
  APanel.Font.Color := FPalette.TextPrimary;
end;

procedure TAvroThemeManager.StyleLabel(const ALabel: TLabel; const Tone: Integer);
begin
  if ALabel = nil then
    Exit;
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
