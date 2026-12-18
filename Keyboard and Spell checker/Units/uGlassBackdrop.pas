{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uGlassBackdrop;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  Vcl.Forms,
  Vcl.Graphics,
  uDesignTokens;

type
  TGlassBackdropKind = (gbkNone, gbkMica, gbkAcrylic, gbkTabbedMica);

function ApplyWindowBackdrop(const AForm: TForm; const Kind: TGlassBackdropKind;
  const IsDark: Boolean; const TintColor: TColor; const AlphaByte: Byte;
  const EnableTransparency: Boolean): string;

function GetGlassCapabilitySummary: string;

implementation

const
  DWMWA_USE_IMMERSIVE_DARK_MODE_PRE20H1 = 19;
  DWMWA_USE_IMMERSIVE_DARK_MODE         = 20;
  DWMWA_WINDOW_CORNER_PREFERENCE        = 33;
  DWMWA_BORDER_COLOR                    = 34;
  DWMWA_SYSTEMBACKDROP_TYPE             = 38;

  DWMWCP_DEFAULT    = 0;
  DWMWCP_DONOTROUND = 1;
  DWMWCP_ROUND      = 2;
  DWMWCP_ROUNDSMALL = 3;

  DWMSBT_AUTO            = 0;
  DWMSBT_NONE            = 1;
  DWMSBT_MAINWINDOW      = 2; // Mica
  DWMSBT_TRANSIENTWINDOW = 3; // Acrylic
  DWMSBT_TABBEDWINDOW    = 4; // Tabbed Mica

  WCA_ACCENT_POLICY = 19;

  ACCENT_DISABLED                   = 0;
  ACCENT_ENABLE_GRADIENT            = 1;
  ACCENT_ENABLE_TRANSPARENTGRADIENT = 2;
  ACCENT_ENABLE_BLURBEHIND          = 3;
  ACCENT_ENABLE_ACRYLICBLURBEHIND   = 4;

type
  TDwmMargins = record
    cxLeftWidth: Integer;
    cxRightWidth: Integer;
    cyTopHeight: Integer;
    cyBottomHeight: Integer;
  end;

  TAccentPolicy = record
    AccentState: DWORD;
    AccentFlags: DWORD;
    GradientColor: DWORD;
    AnimationId: DWORD;
  end;

  TWindowCompositionAttribData = record
    Attrib: DWORD;
    pvData: Pointer;
    cbData: SIZE_T;
  end;

  TDwmSetWindowAttributeFn = function(hwnd: HWND; dwAttribute: DWORD;
    pvAttribute: Pointer; cbAttribute: DWORD): HRESULT; stdcall;
  TDwmExtendFrameIntoClientAreaFn = function(hwnd: HWND;
    const pMarInset: TDwmMargins): HRESULT; stdcall;
  TSetWindowCompositionAttributeFn = function(hwnd: HWND;
    var data: TWindowCompositionAttribData): BOOL; stdcall;

var
  GDwmChecked: Boolean = False;
  GDwmSetAttr: TDwmSetWindowAttributeFn = nil;
  GDwmExtend: TDwmExtendFrameIntoClientAreaFn = nil;
  GSetWinCompAttr: TSetWindowCompositionAttributeFn = nil;

procedure EnsureDwmProcs;
var
  HDwm, HUser: HMODULE;
begin
  if GDwmChecked then
    Exit;
  GDwmChecked := True;

  HDwm := GetModuleHandle('dwmapi.dll');
  if HDwm = 0 then
    HDwm := LoadLibrary('dwmapi.dll');
  if HDwm <> 0 then
  begin
    @GDwmSetAttr := GetProcAddress(HDwm, 'DwmSetWindowAttribute');
    @GDwmExtend := GetProcAddress(HDwm, 'DwmExtendFrameIntoClientArea');
  end;

  HUser := GetModuleHandle('user32.dll');
  if HUser <> 0 then
    @GSetWinCompAttr := GetProcAddress(HUser, 'SetWindowCompositionAttribute');
end;

function GetWindowsBuildNumber: DWORD;
type
  TRtlGetVersionFn = function(var lpVersionInformation: TOSVersionInfoExW): LongInt; stdcall;
var
  HNtdll: HMODULE;
  RtlGetVer: TRtlGetVersionFn;
  Info: TOSVersionInfoExW;
begin
  Result := 0;
  HNtdll := GetModuleHandle('ntdll.dll');
  if HNtdll <> 0 then
  begin
    @RtlGetVer := GetProcAddress(HNtdll, 'RtlGetVersion');
    if Assigned(RtlGetVer) then
    begin
      FillChar(Info, SizeOf(Info), 0);
      Info.dwOSVersionInfoSize := SizeOf(Info);
      if RtlGetVer(Info) = 0 then
        Result := Info.dwBuildNumber;
    end;
  end;
  if Result = 0 then
    Result := TOSVersion.Build;
end;

function ColorToABGR(const C: TColor; const AlphaByte: Byte): DWORD;
var
  RGBVal: LongInt;
begin
  RGBVal := ColorToRGB(C);
  Result := (DWORD(AlphaByte) shl 24) or
            (DWORD(GetBValue(RGBVal)) shl 16) or
            (DWORD(GetGValue(RGBVal)) shl 8) or
            DWORD(GetRValue(RGBVal));
end;

function GetGlassCapabilitySummary: string;
var
  Build: DWORD;
begin
  if IsHighContrastEnabled then
    Exit('High Contrast active (Opaque fallback)');
  if not IsWindowsTransparencyEnabled then
    Exit('Windows transparency disabled (Opaque fallback)');

  Build := GetWindowsBuildNumber;
  if Build >= 22621 then
    Result := Format('Windows 11 DWM Mica/Acrylic (Build %d)', [Build])
  else if Build >= 22000 then
    Result := Format('Windows 11 Rounded + DWM Composition (Build %d)', [Build])
  else if Build >= 17134 then
    Result := Format('Windows 10 Acrylic Composition (Build %d)', [Build])
  else
    Result := Format('Legacy Opaque Fallback (Build %d)', [Build]);
end;

function ApplyWindowBackdrop(const AForm: TForm; const Kind: TGlassBackdropKind;
  const IsDark: Boolean; const TintColor: TColor; const AlphaByte: Byte;
  const EnableTransparency: Boolean): string;
var
  Build: DWORD;
  DarkVal: BOOL;
  CornerPref: DWORD;
  BackdropVal: DWORD;
  AllowGlass: Boolean;
  Accent: TAccentPolicy;
  CompData: TWindowCompositionAttribData;
begin
  if (AForm = nil) or (not AForm.HandleAllocated) then
    Exit('Window handle not ready');

  EnsureDwmProcs;
  Build := GetWindowsBuildNumber;

  // Apply Dark Mode titlebar / frame regardless of transparency
  if Assigned(GDwmSetAttr) then
  begin
    DarkVal := IsDark;
    if Build >= 19041 then
      GDwmSetAttr(AForm.Handle, DWMWA_USE_IMMERSIVE_DARK_MODE, @DarkVal, SizeOf(DarkVal))
    else if Build >= 18362 then
      GDwmSetAttr(AForm.Handle, DWMWA_USE_IMMERSIVE_DARK_MODE_PRE20H1, @DarkVal, SizeOf(DarkVal));

    // Rounded corners on Windows 11
    if Build >= 22000 then
    begin
      CornerPref := DWMWCP_ROUND;
      GDwmSetAttr(AForm.Handle, DWMWA_WINDOW_CORNER_PREFERENCE, @CornerPref, SizeOf(CornerPref));
    end;
  end;

  AllowGlass := EnableTransparency and (Kind <> gbkNone) and
                IsWindowsTransparencyEnabled and (not IsHighContrastEnabled);

  // Subtle AlphaBlend softening only when requested and safe; keep text crisp
  if not AllowGlass then
  begin
    if Assigned(GDwmSetAttr) and (Build >= 22621) then
    begin
      BackdropVal := DWMSBT_NONE;
      GDwmSetAttr(AForm.Handle, DWMWA_SYSTEMBACKDROP_TYPE, @BackdropVal, SizeOf(BackdropVal));
    end;
    if Assigned(GSetWinCompAttr) then
    begin
      FillChar(Accent, SizeOf(Accent), 0);
      Accent.AccentState := ACCENT_DISABLED;
      CompData.Attrib := WCA_ACCENT_POLICY;
      CompData.pvData := @Accent;
      CompData.cbData := SizeOf(Accent);
      GSetWinCompAttr(AForm.Handle, CompData);
    end;
    AForm.AlphaBlend := False;
    AForm.AlphaBlendValue := 255;
    Exit('Opaque Fluent surface');
  end;

  // Windows 11 22H2+ native Mica / Acrylic
  if (Build >= 22621) and Assigned(GDwmSetAttr) then
  begin
    case Kind of
      gbkMica:       BackdropVal := DWMSBT_MAINWINDOW;
      gbkAcrylic:    BackdropVal := DWMSBT_TRANSIENTWINDOW;
      gbkTabbedMica: BackdropVal := DWMSBT_TABBEDWINDOW;
    else
      BackdropVal := DWMSBT_NONE;
    end;
    if Succeeded(GDwmSetAttr(AForm.Handle, DWMWA_SYSTEMBACKDROP_TYPE, @BackdropVal, SizeOf(BackdropVal))) then
    begin
      // Keep window readable with mild translucent veil when Liquid Glass is active
      if Kind = gbkAcrylic then
      begin
        AForm.AlphaBlend := True;
        AForm.AlphaBlendValue := AlphaByte;
      end
      else
      begin
        AForm.AlphaBlend := False;
        AForm.AlphaBlendValue := 255;
      end;
      Exit(GetGlassCapabilitySummary);
    end;
  end;

  // Windows 10 Acrylic / Blur fallback
  if (Build >= 17134) and Assigned(GSetWinCompAttr) then
  begin
    FillChar(Accent, SizeOf(Accent), 0);
    if Kind = gbkAcrylic then
      Accent.AccentState := ACCENT_ENABLE_ACRYLICBLURBEHIND
    else
      Accent.AccentState := ACCENT_ENABLE_BLURBEHIND;
    Accent.AccentFlags := 2;
    Accent.GradientColor := ColorToABGR(TintColor, AlphaByte);
    CompData.Attrib := WCA_ACCENT_POLICY;
    CompData.pvData := @Accent;
    CompData.cbData := SizeOf(Accent);
    if GSetWinCompAttr(AForm.Handle, CompData) then
    begin
      AForm.AlphaBlend := False;
      AForm.AlphaBlendValue := 255;
      Exit(GetGlassCapabilitySummary);
    end;
  end;

  // Final safe fallback: clean translucent window with high-contrast card surface
  AForm.AlphaBlend := True;
  AForm.AlphaBlendValue := AlphaByte;
  Result := 'Translucent fallback surface';
end;

end.
