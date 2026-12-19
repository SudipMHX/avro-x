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

function CleanLiveVoiceSegment(const RawText: string): string;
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

function CleanLiveVoiceSegment(const RawText: string): string;
var
  S: string;
begin
  S := CollapseSpaces(RawText);
  if S = '' then
    Exit('');

  // Clean accidental spaces before punctuation while preserving Bangla combining sequences & ZWJ/ZWNJ
  S := ReplaceStr(S, ' ,', ',');
  S := ReplaceStr(S, ' .', '.');
  S := ReplaceStr(S, ' ' + #$0964, #$0964);
  S := ReplaceStr(S, ' ?', '?');
  S := ReplaceStr(S, ' !', '!');
  Result := Trim(S);
end;

function NormalizeVoiceText(const RawText: string; const Lang: TVoiceLanguage;
  const AutoPunctuation: Boolean): string;
var
  S: string;
  LastCh: WideChar;
begin
  S := CleanLiveVoiceSegment(RawText);
  if S = '' then
    Exit('');

  if AutoPunctuation and (Length(S) > 0) then
  begin
    LastCh := S[Length(S)];
    // Never treat low surrogate or already-punctuated text as needing trailing punctuation;
    // avoid WideChar(#$0964) AnsiChar narrowing bug in CharInSet
    if (Ord(LastCh) < $DC00) or (Ord(LastCh) > $DFFF) then
    begin
      if (not CharInSet(LastCh, ['.', ',', '?', '!', ':', ';', '-'])) and
         (LastCh <> WideChar(#$0964)) then
      begin
        if (Lang = vlBanglaBD) and (Ord(LastCh) >= $0980) and (Ord(LastCh) <= $09FF) then
          S := S + #$0964
        else if Lang = vlEnglishUS then
          S := S + '.';
      end;
    end;
  end;

  Result := S;
end;

end.
