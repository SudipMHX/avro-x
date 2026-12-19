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
  Inputs: array[0..3] of TInput;
  I, EvCount: Integer;
  Code, Code2: Word;
  Sent: UINT;
  DelayMs: Cardinal;
begin
  Result := True;
  if Text = '' then
    Exit(True);

  I := 1;
  while I <= Length(Text) do
  begin
    Code := Ord(Text[I]);
    if Code = 10 then
    begin
      Inc(I);
      Continue;
    end;

    ZeroMemory(@Inputs, SizeOf(Inputs));
    if Code = 13 then
    begin
      Inputs[0].Itype := INPUT_KEYBOARD;
      Inputs[0].ki.wVk := VK_RETURN;
      Inputs[1].Itype := INPUT_KEYBOARD;
      Inputs[1].ki.wVk := VK_RETURN;
      Inputs[1].ki.dwFlags := KEYEVENTF_KEYUP;
      EvCount := 2;
      DelayMs := 4;
      Inc(I);
    end
    else if (Code >= $D800) and (Code <= $DBFF) and (I < Length(Text)) then
    begin
      // Surrogate pair sent together cleanly
      Code2 := Ord(Text[I + 1]);
      Inputs[0].Itype := INPUT_KEYBOARD;
      Inputs[0].ki.wScan := Code;
      Inputs[0].ki.dwFlags := KEYEVENTF_UNICODE;
      Inputs[1].Itype := INPUT_KEYBOARD;
      Inputs[1].ki.wScan := Code2;
      Inputs[1].ki.dwFlags := KEYEVENTF_UNICODE;
      Inputs[2].Itype := INPUT_KEYBOARD;
      Inputs[2].ki.wScan := Code;
      Inputs[2].ki.dwFlags := KEYEVENTF_UNICODE or KEYEVENTF_KEYUP;
      Inputs[3].Itype := INPUT_KEYBOARD;
      Inputs[3].ki.wScan := Code2;
      Inputs[3].ki.dwFlags := KEYEVENTF_UNICODE or KEYEVENTF_KEYUP;
      EvCount := 4;
      DelayMs := 4;
      Inc(I, 2);
    end
    else
    begin
      Inputs[0].Itype := INPUT_KEYBOARD;
      Inputs[0].ki.wScan := Code;
      Inputs[0].ki.dwFlags := KEYEVENTF_UNICODE;
      Inputs[1].Itype := INPUT_KEYBOARD;
      Inputs[1].ki.wScan := Code;
      Inputs[1].ki.dwFlags := KEYEVENTF_UNICODE or KEYEVENTF_KEYUP;
      EvCount := 2;
      // Give target TSF/RichEdit/Chrome input queues breathing room on Bangla conjuncts
      if Code >= $0900 then
        DelayMs := 4
      else
        DelayMs := 2;
      Inc(I);
    end;

    Sent := SendInput(EvCount, Inputs[0], SizeOf(TInput));
    if Sent <> UINT(EvCount) then
      Exit(False);
    Sleep(DelayMs);
  end;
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
    Sleep(40);
    Result := SendCtrlV;
    Sleep(180);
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
