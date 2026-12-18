{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceNormalizer;

interface

uses
  System.SysUtils,
  System.StrUtils,
  uVoiceInterfaces;

function NormalizeVoiceText(const RawText: string; const Lang: TVoiceLanguage;
  const AutoPunctuation: Boolean): string;

implementation

function CollapseSpaces(const S: string): string;
var
  I: Integer;
  PrevSpace: Boolean;
  Ch: Char;
begin
  Result := '';
  PrevSpace := False;
  for I := 1 to Length(S) do
  begin
    Ch := S[I];
    if (Ch = ' ') or (Ch = #9) then
    begin
      if not PrevSpace then
      begin
        Result := Result + ' ';
        PrevSpace := True;
      end;
    end
    else
    begin
      Result := Result + Ch;
      PrevSpace := False;
    end;
  end;
  Result := Trim(Result);
end;

function NormalizeVoiceText(const RawText: string; const Lang: TVoiceLanguage;
  const AutoPunctuation: Boolean): string;
var
  S: string;
  LastCh: Char;
begin
  S := CollapseSpaces(RawText);
  if S = '' then
    Exit('');

  // Clean accidental spaces before punctuation
  S := ReplaceStr(S, ' ,', ',');
  S := ReplaceStr(S, ' .', '.');
  S := ReplaceStr(S, ' ' + #$0964, #$0964);
  S := ReplaceStr(S, ' ?', '?');
  S := ReplaceStr(S, ' !', '!');

  if AutoPunctuation and (Length(S) > 0) then
  begin
    LastCh := S[Length(S)];
    if not CharInSet(LastCh, ['.', ',', '?', '!', ':', ';', '-', #$0964]) then
    begin
      // If text ends with Bangla Unicode block character, use Bangla Dari (U+0964)
      if (Lang = vlBanglaBD) and (Ord(LastCh) >= $0980) and (Ord(LastCh) <= $09FF) then
        S := S + #$0964
      else if Lang = vlEnglishUS then
        S := S + '.';
    end;
  end;

  Result := S;
end;

end.
