{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uAvroXLogo;

interface

uses
  Winapi.Windows,
  Winapi.ActiveX,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  System.SysUtils,
  System.Classes,
  Vcl.Graphics,
  Vcl.ExtCtrls,
  Vcl.Imaging.pngimage;

{$R ../AvroXBranding.res}

function GetAvroXLogoPng: TPngImage;
procedure DrawAvroXLogo(const Canvas: TCanvas; const TargetRect: TRect);
procedure AssignAvroXLogoToImage(const Img: TImage; const SizePx: Integer = 0);

implementation

var
  GCachedLogoPng: TPngImage = nil;
  GCachedLogoBytes: TBytes;

procedure EnsureLogoLoaded;
var
  RS: TResourceStream;
begin
  if GCachedLogoPng <> nil then
    Exit;

  RS := TResourceStream.Create(HInstance, 'AVROX_LOGO', RT_RCDATA);
  try
    SetLength(GCachedLogoBytes, RS.Size);
    if RS.Size > 0 then
      RS.ReadBuffer(GCachedLogoBytes[0], RS.Size);
    RS.Position := 0;

    GCachedLogoPng := TPngImage.Create;
    GCachedLogoPng.LoadFromStream(RS);
  finally
    RS.Free;
  end;
end;

function GetAvroXLogoPng: TPngImage;
begin
  EnsureLogoLoaded;
  Result := GCachedLogoPng;
end;

procedure DrawAvroXLogo(const Canvas: TCanvas; const TargetRect: TRect);
var
  MS: TMemoryStream;
  SA: IStream;
  GPImg: TGPImage;
  G: TGPGraphics;
  W, H, Side, X, Y: Integer;
begin
  if (Canvas = nil) or (TargetRect.Width <= 0) or (TargetRect.Height <= 0) then
    Exit;

  EnsureLogoLoaded;
  if Length(GCachedLogoBytes) = 0 then
    Exit;

  W := TargetRect.Width;
  H := TargetRect.Height;
  if W < H then
    Side := W
  else
    Side := H;
  if Side <= 0 then
    Exit;

  X := TargetRect.Left + (W - Side) div 2;
  Y := TargetRect.Top + (H - Side) div 2;

  MS := TMemoryStream.Create;
  try
    MS.WriteBuffer(GCachedLogoBytes[0], Length(GCachedLogoBytes));
    MS.Position := 0;
    SA := TStreamAdapter.Create(MS, soReference);
    GPImg := TGPImage.Create(SA);
    try
      G := TGPGraphics.Create(Canvas.Handle);
      try
        G.SetInterpolationMode(InterpolationModeHighQualityBicubic);
        G.SetSmoothingMode(SmoothingModeHighQuality);
        G.SetPixelOffsetMode(PixelOffsetModeHighQuality);
        G.SetCompositingMode(CompositingModeSourceOver);
        G.DrawImage(GPImg, MakeRect(X, Y, Side, Side));
      finally
        G.Free;
      end;
    finally
      GPImg.Free;
    end;
  finally
    MS.Free;
  end;
end;

procedure AssignAvroXLogoToImage(const Img: TImage; const SizePx: Integer);
var
  Png: TPngImage;
begin
  if Img = nil then
    Exit;

  EnsureLogoLoaded;
  Png := TPngImage.Create;
  try
    Png.Assign(GetAvroXLogoPng);
    Img.Picture.Assign(Png);
  finally
    Png.Free;
  end;
  Img.Transparent := True;
  Img.Proportional := True;
  Img.Stretch := True;
  Img.Center := True;
end;

initialization

finalization
  FreeAndNil(GCachedLogoPng);

end.
