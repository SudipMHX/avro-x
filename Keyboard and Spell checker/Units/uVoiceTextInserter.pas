{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceTextInserter;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  Vcl.Clipbrd,
  Vcl.Forms;

function InsertTextIntoTarget(const TargetWnd: HWND; const Text: string;
  out ErrorMsg: string): Boolean;

implementation

uses
  uWindowHandlers;

function SendUnicodeTextViaSendInput(const Text: string): Boolean;
var
  Inputs: array of TInput;
  I, Idx: Integer;
  Code: Word;
  Sent: UINT;
begin
  Result := False;
  if Text = '' then
    Exit(True);

  SetLength(Inputs, Length(Text) * 2);
  Idx := 0;

  for I := 1 to Length(Text) do
  begin
    Code := Ord(Text[I]);
    if Code = 10 then
      Continue;

    if Code = 13 then
    begin
      ZeroMemory(@Inputs[Idx], SizeOf(TInput));
      Inputs[Idx].Itype := INPUT_KEYBOARD;
      Inputs[Idx].ki.wVk := VK_RETURN;
      Inc(Idx);

      ZeroMemory(@Inputs[Idx], SizeOf(TInput));
      Inputs[Idx].Itype := INPUT_KEYBOARD;
      Inputs[Idx].ki.wVk := VK_RETURN;
      Inputs[Idx].ki.dwFlags := KEYEVENTF_KEYUP;
      Inc(Idx);
    end
    else
    begin
      ZeroMemory(@Inputs[Idx], SizeOf(TInput));
      Inputs[Idx].Itype := INPUT_KEYBOARD;
      Inputs[Idx].ki.wVk := 0;
      Inputs[Idx].ki.wScan := Code;
      Inputs[Idx].ki.dwFlags := KEYEVENTF_UNICODE;
      Inc(Idx);

      ZeroMemory(@Inputs[Idx], SizeOf(TInput));
      Inputs[Idx].Itype := INPUT_KEYBOARD;
      Inputs[Idx].ki.wVk := 0;
      Inputs[Idx].ki.wScan := Code;
      Inputs[Idx].ki.dwFlags := KEYEVENTF_UNICODE or KEYEVENTF_KEYUP;
      Inc(Idx);
    end;
  end;

  if Idx = 0 then
    Exit(True);

  Sent := SendInput(Idx, Inputs[0], SizeOf(TInput));
  Result := Sent = UINT(Idx);
end;

function SendCtrlV: Boolean;
var
  Inputs: array[0..3] of TInput;
  Sent: UINT;
begin
  ZeroMemory(@Inputs, SizeOf(Inputs));

  Inputs[0].Itype := INPUT_KEYBOARD;
  Inputs[0].ki.wVk := VK_CONTROL;

  Inputs[1].Itype := INPUT_KEYBOARD;
  Inputs[1].ki.wVk := Ord('V');

  Inputs[2].Itype := INPUT_KEYBOARD;
  Inputs[2].ki.wVk := Ord('V');
  Inputs[2].ki.dwFlags := KEYEVENTF_KEYUP;

  Inputs[3].Itype := INPUT_KEYBOARD;
  Inputs[3].ki.wVk := VK_CONTROL;
  Inputs[3].ki.dwFlags := KEYEVENTF_KEYUP;

  Sent := SendInput(4, Inputs[0], SizeOf(TInput));
  Result := Sent = 4;
end;

function InsertTextViaClipboardFallback(const Text: string): Boolean;
var
  HadText: Boolean;
  PrevText: string;
begin
  Result := False;
  HadText := False;
  PrevText := '';

  try
    if Clipboard.HasFormat(CF_UNICODETEXT) then
    begin
      PrevText := Clipboard.AsText;
      HadText := True;
    end;
    Clipboard.AsText := Text;
    Sleep(30);
    Result := SendCtrlV;
    Sleep(120);
    if HadText then
      Clipboard.AsText := PrevText
    else
      Clipboard.Clear;
  except
    Result := False;
  end;
end;

function InsertTextIntoTarget(const TargetWnd: HWND; const Text: string;
  out ErrorMsg: string): Boolean;
begin
  Result := False;
  ErrorMsg := '';

  if Trim(Text) = '' then
  begin
    ErrorMsg := 'No recognized text to insert.';
    Exit(False);
  end;

  if (TargetWnd = 0) or (not IsWindow(TargetWnd)) then
  begin
    ErrorMsg := 'Target application window is no longer available. Click inside your target editor and try again, or copy the text.';
    Exit(False);
  end;

  if GetForegroundWindow <> TargetWnd then
  begin
    ForceForegroundWindow(TargetWnd);
    Sleep(75);
  end;

  if SendUnicodeTextViaSendInput(Text) then
    Exit(True);

  // Fallback for apps rejecting raw KEYEVENTF_UNICODE streams
  if InsertTextViaClipboardFallback(Text) then
    Exit(True);

  ErrorMsg := 'Windows blocked simulated text input into the target window (for example, an elevated/Administrator app). Copy the text manually or run Avro X with matching privileges.';
end;

end.
