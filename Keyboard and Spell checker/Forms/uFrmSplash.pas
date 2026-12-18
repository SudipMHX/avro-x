{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit uFrmSplash;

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
  jpeg,
  ExtCtrls;

type
  TfrmSplash = class(TForm)
    Image1: TImage;
    SplashTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure SplashTimerTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Image1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    private
      { Private declarations }
    public
      { Public declarations }
      procedure PaintSplash;
    protected
      procedure CreateParams(var Params: TCreateParams); override;
      procedure Paint; override;
  end;

var
  frmSplash: TfrmSplash;

implementation

uses
  DebugLog,
  uAvroTheme,
  uAvroXLogo,
  uDesignTokens,
  clsFileVersion;

{$R *.dfm}

const
  Show_Window_in_Taskbar = False;

procedure TfrmSplash.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;

  frmSplash := nil;
end;

procedure TfrmSplash.FormCreate(Sender: TObject);
begin
  ClientWidth := MulDiv(460, CurrentPPI, 96);
  ClientHeight := MulDiv(240, CurrentPPI, 96);
  Position := poScreenCenter;
  Image1.Visible := False;
  AvroTheme.ApplyFormChrome(Self, True);
  AnimateWindowReveal(Self, 180);
  Log('Splash created');
end;

procedure TfrmSplash.Paint;
begin
  inherited Paint;
  PaintSplash;
end;

procedure TfrmSplash.PaintSplash;
var
  P: TAvroThemePalette;
  LogoSize, Pad, TextX: Integer;
  LogoRect: TRect;
  Ver: TFileVersion;
  VerText: string;
begin
  P := AvroTheme.Palette;
  if P.UseGradient then
    DrawGradientSurface(Canvas, ClientRect, P.WindowBg, BlendColors(P.WindowBg, P.GradientEnd, 0.25))
  else
  begin
    Canvas.Brush.Color := P.WindowBg;
    Canvas.FillRect(ClientRect);
  end;

  DrawGradientBorder(Canvas, ClientRect, P.GradientStart, P.GradientEnd, 10.0);

  Pad := MulDiv(28, CurrentPPI, 96);
  LogoSize := MulDiv(112, CurrentPPI, 96);
  LogoRect := Rect(Pad, (ClientHeight - LogoSize) div 2, Pad + LogoSize, (ClientHeight + LogoSize) div 2);
  DrawAvroXLogo(Canvas, LogoRect);

  TextX := LogoRect.Right + MulDiv(22, CurrentPPI, 96);
  Canvas.Brush.Style := bsClear;

  Canvas.Font.Name := ResolveFontFamily;
  Canvas.Font.Style := [fsBold];
  Canvas.Font.Height := -MulDiv(26, CurrentPPI, 96);
  Canvas.Font.Color := P.TextPrimary;
  Canvas.TextOut(TextX, LogoRect.Top + MulDiv(12, CurrentPPI, 96), 'AVRO X');

  Canvas.Font.Style := [];
  Canvas.Font.Height := -MulDiv(14, CurrentPPI, 96);
  Canvas.Font.Color := P.TextSecondary;
  Canvas.TextOut(TextX, LogoRect.Top + MulDiv(50, CurrentPPI, 96), 'Bangla Typing, Reimagined.');

  Ver := TFileVersion.Create;
  try
    VerText := Format('Version %d.%d.%d.%d', [Ver.VerMajor, Ver.VerMinor, Ver.VerRelease, Ver.VerBuild]);
  finally
    Ver.Free;
  end;
  Canvas.Font.Height := -MulDiv(12, CurrentPPI, 96);
  Canvas.Font.Color := P.TextMuted;
  Canvas.TextOut(TextX, LogoRect.Top + MulDiv(78, CurrentPPI, 96), VerText);
end;

procedure TfrmSplash.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  Close;
end;

procedure TfrmSplash.Image1MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Close;
end;

procedure TfrmSplash.SplashTimerTimer(Sender: TObject);
begin
  Close;
end;

procedure TfrmSplash.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    if Show_Window_in_Taskbar then
    begin
      ExStyle := ExStyle or WS_EX_APPWINDOW and not WS_EX_TOOLWINDOW;
      WndParent := GetDesktopwindow;
    end
    else if not Show_Window_in_Taskbar then
    begin
      ExStyle := ExStyle and not WS_EX_APPWINDOW;
    end;
  end;
end;

end.
