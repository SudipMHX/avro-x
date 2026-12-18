{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit u_VirtualFontInstall;

interface

uses
  Windows,
  SysUtils,
  classes,
  Messages;

procedure InstallVirtualFont(FontFilePath: string);
procedure RemoveVirtualFont(FontFilePath: string);

// Privately used
function GetTempDirectory: string;
function GetFontName(TTF_Path: string): string;
procedure CheckDeleteTempFile(fname: string);

implementation

uses
  clsRegistry_XMLSetting;

{ =============================================================================== }

function GetTempDirectory: string;
var
  tempFolder: array [0 .. MAX_PATH] of Char;
begin
  GetTempPath(MAX_PATH, @tempFolder);
  result := StrPas(tempFolder);
end;

{ =============================================================================== }

procedure CheckDeleteTempFile(fname: string);
begin
  if fileexists(fname) then
    DeleteFile(fname);

end;

{ =============================================================================== }

function GetFontName(TTF_Path: string): string;
var
  TempName, FontName: string;
  RawBytes:           TBytes;
  AInfo:              RawByteString;
  S:                  TFileStream;
  APos, EndPos:       Integer;
begin
  TempName := GetTempDirectory + 'tmpfntavro.tmp';
  CheckDeleteTempFile(TempName);

  CreateScalableFontResource(0, // Hidden
    PChar(TempName),            // FON file
    PChar(TTF_Path),            // TTF file
    nil);

  FontName := '';
  if FileExists(TempName) then
  begin
    S := TFileStream.Create(TempName, fmOpenRead or fmShareDenyWrite);
    try
      try
        if S.Size > 0 then
        begin
          SetLength(RawBytes, S.Size);
          S.ReadBuffer(RawBytes[0], S.Size);
          SetString(AInfo, PAnsiChar(@RawBytes[0]), Length(RawBytes));
          APos := Pos(RawByteString('FONTRES:'), AInfo);
          if APos > 0 then
          begin
            EndPos := APos + 8;
            while (EndPos <= Length(AInfo)) and (AInfo[EndPos] <> #0) do
              Inc(EndPos);
            FontName := string(Copy(AInfo, APos + 8, EndPos - (APos + 8)));
          end;
        end;
      except
        on E: Exception do
          FontName := '';
      end;
    finally
      S.Free;
      CheckDeleteTempFile(TempName);
    end;
  end;
  Result := FontName;
end;

{ =============================================================================== }

procedure InstallVirtualFont(FontFilePath: string);
var
  PrevDefaultFixedFont, PrevDefaultPropFont, VirtualFontName: string;
  Reg:                                                        TMyRegistry;
begin
  Reg := TMyRegistry.Create;
  AddFontResource(pchar(FontFilePath));
  VirtualFontName := GetFontName(FontFilePath);

  Reg.RootKey := HKEY_CURRENT_USER;
  if Reg.OpenKey('Software\Microsoft\Internet Explorer\International\Scripts\11', True) = True then
  begin
    PrevDefaultFixedFont := trim(Reg.ReadString('IEFixedFontName'));
    PrevDefaultPropFont := trim(Reg.ReadString('IEPropFontName'));

    if PrevDefaultFixedFont = '' then
      PrevDefaultFixedFont := 'none';
    if PrevDefaultPropFont = '' then
      PrevDefaultPropFont := 'none';

    if trim(Reg.ReadString('IEFixedFontName_Prev')) = '' then
      Reg.WriteString('IEFixedFontName_Prev', PrevDefaultFixedFont);

    if trim(Reg.ReadString('IEPropFontName_Prev')) = '' then
      Reg.WriteString('IEPropFontName_Prev', PrevDefaultPropFont);

    Reg.WriteString('IEFixedFontName', VirtualFontName);
    Reg.WriteString('IEPropFontName', VirtualFontName);

  end;

  SendMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
  FreeAndNil(Reg);
end;

{ =============================================================================== }

procedure RemoveVirtualFont(FontFilePath: string);
var
  PrevDefaultFixedFont, PrevDefaultPropFont: string;
  Reg:                                       TMyRegistry;
begin
  Reg := TMyRegistry.Create;
  RemoveFontResource(pchar(FontFilePath));

  if Reg.OpenKey('Software\Microsoft\Internet Explorer\International\Scripts\11', True) = True then
  begin
    PrevDefaultFixedFont := trim(Reg.ReadString('IEFixedFontName_Prev'));
    PrevDefaultPropFont := trim(Reg.ReadString('IEPropFontName_Prev'));

    if PrevDefaultFixedFont = 'none' then
      PrevDefaultFixedFont := '';
    if PrevDefaultPropFont = 'none' then
      PrevDefaultPropFont := '';

    Reg.DeleteValue('IEFixedFontName_Prev');
    Reg.DeleteValue('IEPropFontName_Prev');

    Reg.WriteString('IEFixedFontName', PrevDefaultFixedFont);
    Reg.WriteString('IEPropFontName', PrevDefaultPropFont);

  end;

  SendMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
  FreeAndNil(Reg);
end;

end.
