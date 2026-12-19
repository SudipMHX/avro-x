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
  Winapi.ActiveX,
  System.SysUtils,
  System.Classes,
  System.SyncObjs,
  System.Generics.Collections,
  Vcl.Clipbrd,
  Vcl.Forms;

type
  TVoiceInsertErrorProc = procedure(const ErrorMsg: string) of object;

function InsertTextIntoTarget(const TargetWnd: HWND; const Text: string;
  out ErrorMsg: string): Boolean;
procedure EnqueueTextInsertion(const TargetWnd: HWND; const Text: string;
  const OnError: TVoiceInsertErrorProc = nil);
procedure ClearInsertionQueue;
procedure ShutdownInsertionQueue;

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

function NeedsUnicodeClipboard(const Text: string): Boolean;
var
  I: Integer;
  C: Word;
begin
  if Length(Text) > 8 then
    Exit(True);
  for I := 1 to Length(Text) do
  begin
    C := Ord(Text[I]);
    if C >= $0100 then
      Exit(True);
  end;
  Result := False;
end;

procedure ClipboardPrepareCopy(const Text: string; out HadText, ClipboardOwned, PutOk: Boolean;
  out PrevText: string);
var
  Retry: Integer;
begin
  PutOk := False;
  ClipboardOwned := False;
  HadText := False;
  PrevText := '';

  for Retry := 1 to 3 do
  begin
    try
      if Clipboard.HasFormat(CF_UNICODETEXT) then
      begin
        PrevText := Clipboard.AsText;
        HadText := True;
        ClipboardOwned := True;
      end
      else if Clipboard.FormatCount = 0 then
      begin
        ClipboardOwned := True;
      end
      else
      begin
        // Non-text clipboard item (e.g. image/file): preserve it and fall back to SendInput
        Exit;
      end;

      Clipboard.AsText := Text;
      PutOk := True;
      Exit;
    except
      if Retry = 3 then
        Exit;
      Sleep(15);
    end;
  end;
end;

procedure ClipboardRestoreCopy(const HadText, ClipboardOwned: Boolean; const PrevText: string);
begin
  if not ClipboardOwned then
    Exit;
  try
    if HadText then
      Clipboard.AsText := PrevText
    else
      Clipboard.Clear;
  except
  end;
end;

procedure QueueInsertError(const CB: TVoiceInsertErrorProc; const ErrMsg: string);
begin
  if Assigned(CB) and (ErrMsg <> '') then
    TThread.Queue(nil,
      procedure
      begin
        CB(ErrMsg);
      end);
end;

function InsertTextViaClipboardDirect(const Text: string): Boolean;
var
  HadText, ClipboardOwned, PutOk: Boolean;
  PrevText: string;
begin
  Result := False;
  PutOk := False;
  ClipboardOwned := False;
  HadText := False;
  PrevText := '';

  try
    ClipboardPrepareCopy(Text, HadText, ClipboardOwned, PutOk, PrevText);
    if not PutOk then
      Exit(False);

    Sleep(25);
    Result := SendCtrlV;
    Sleep(140);

    ClipboardRestoreCopy(HadText, ClipboardOwned, PrevText);
  except
    Result := False;
  end;
end;

function InsertTextIntoTarget(const TargetWnd: HWND; const Text: string;
  out ErrorMsg: string): Boolean;
begin
  Result := False;
  ErrorMsg := '';

  if Text = '' then
    Exit(True);

  if (TargetWnd = 0) or (not IsWindow(TargetWnd)) then
  begin
    ErrorMsg := 'Target application window is no longer available. Click inside your target editor and try again, or copy the text.';
    Exit(False);
  end;

  if GetForegroundWindow <> TargetWnd then
  begin
    ForceForegroundWindow(TargetWnd);
    Sleep(65);
  end;

  if NeedsUnicodeClipboard(Text) then
  begin
    if InsertTextViaClipboardDirect(Text) then
      Exit(True);
    if SendUnicodeTextViaSendInput(Text) then
      Exit(True);
  end
  else
  begin
    if SendUnicodeTextViaSendInput(Text) then
      Exit(True);
    if InsertTextViaClipboardDirect(Text) then
      Exit(True);
  end;

  ErrorMsg := 'Windows blocked simulated text input into the target window (for example, an elevated/Administrator app). Copy the text manually or run Avro X with matching privileges.';
end;

type
  TVoiceInsertJob = record
    TargetWnd: HWND;
    Text: string;
    OnError: TVoiceInsertErrorProc;
  end;

  TInsertionWorker = class(TThread)
    private
      FLock: TCriticalSection;
      FSignal: TEvent;
      FJobs: TList<TVoiceInsertJob>;
      FLastInsertedWnd: HWND;
      FLastInsertedText: string;
      FLastInsertedTick: UInt64;
      FSyncWnd: HWND;
      FSyncText: string;
      FSyncPrevText: string;
      FSyncHadText: Boolean;
      FSyncClipOwned: Boolean;
      FSyncPutOk: Boolean;
      procedure DoForceForeground;
      procedure DoPrepareClipboard;
      procedure DoRestoreClipboard;
      function InsertViaClipboardSynced(const Text: string): Boolean;
    protected
      procedure Execute; override;
    public
      constructor Create;
      destructor Destroy; override;
      procedure Enqueue(const Job: TVoiceInsertJob);
      procedure Clear;
  end;

var
  GInsertWorker: TInsertionWorker = nil;
  GInsertInitLock: TCriticalSection = nil;

constructor TInsertionWorker.Create;
begin
  inherited Create(False);
  FreeOnTerminate := False;
  FLock := TCriticalSection.Create;
  FSignal := TEvent.Create(nil, False, False, '');
  FJobs := TList<TVoiceInsertJob>.Create;
  FLastInsertedWnd := 0;
  FLastInsertedText := '';
  FLastInsertedTick := 0;
end;

destructor TInsertionWorker.Destroy;
begin
  FreeAndNil(FJobs);
  FreeAndNil(FSignal);
  FreeAndNil(FLock);
  inherited Destroy;
end;

procedure TInsertionWorker.Enqueue(const Job: TVoiceInsertJob);
var
  NowTick: UInt64;
  IsDup: Boolean;
begin
  if Job.Text = '' then
    Exit;

  NowTick := GetTickCount64;
  FLock.Enter;
  try
    IsDup := False;
    if (FJobs.Count > 0) then
    begin
      if (FJobs[FJobs.Count - 1].TargetWnd = Job.TargetWnd) and
         SameStr(FJobs[FJobs.Count - 1].Text, Job.Text) then
        IsDup := True;
    end
    else if (FLastInsertedWnd = Job.TargetWnd) and
            SameStr(FLastInsertedText, Job.Text) and
            ((NowTick - FLastInsertedTick) < 350) then
      IsDup := True;

    if not IsDup then
    begin
      FJobs.Add(Job);
      FSignal.SetEvent;
    end;
  finally
    FLock.Leave;
  end;
end;

procedure TInsertionWorker.Clear;
begin
  FLock.Enter;
  try
    FJobs.Clear;
    FLastInsertedText := '';
    FLastInsertedWnd := 0;
  finally
    FLock.Leave;
  end;
end;

procedure TInsertionWorker.DoForceForeground;
begin
  ForceForegroundWindow(FSyncWnd);
end;

procedure TInsertionWorker.DoPrepareClipboard;
begin
  ClipboardPrepareCopy(FSyncText, FSyncHadText, FSyncClipOwned, FSyncPutOk, FSyncPrevText);
end;

procedure TInsertionWorker.DoRestoreClipboard;
begin
  ClipboardRestoreCopy(FSyncHadText, FSyncClipOwned, FSyncPrevText);
end;

function TInsertionWorker.InsertViaClipboardSynced(const Text: string): Boolean;
begin
  Result := False;
  FSyncText := Text;
  FSyncPrevText := '';
  FSyncHadText := False;
  FSyncClipOwned := False;
  FSyncPutOk := False;
  try
    Synchronize(DoPrepareClipboard);
    if not FSyncPutOk then
      Exit(False);

    Sleep(25);
    Result := SendCtrlV;
    Sleep(140);

    Synchronize(DoRestoreClipboard);
  except
    Result := False;
  end;
end;

procedure TInsertionWorker.Execute;
var
  Job: TVoiceInsertJob;
  HasJob, Ok: Boolean;
  ErrMsg: string;
  CurFg: HWND;
begin
  CoInitializeEx(nil, COINIT_APARTMENTTHREADED);
  try
    while not Terminated do
    begin
      HasJob := False;
      FLock.Enter;
      try
        if FJobs.Count > 0 then
        begin
          Job := FJobs[0];
          FJobs.Delete(0);
          HasJob := True;
        end;
      finally
        FLock.Leave;
      end;

      if not HasJob then
      begin
        FSignal.WaitFor(INFINITE);
        Continue;
      end;

      if Terminated then
        Break;

      ErrMsg := '';
      Ok := False;
      if (Job.TargetWnd <> 0) and IsWindow(Job.TargetWnd) then
      begin
        CurFg := GetForegroundWindow;
        if CurFg <> Job.TargetWnd then
        begin
          FSyncWnd := Job.TargetWnd;
          Synchronize(DoForceForeground);
          Sleep(55);
        end;

        if NeedsUnicodeClipboard(Job.Text) then
        begin
          Ok := InsertViaClipboardSynced(Job.Text);
          if not Ok then
            Ok := SendUnicodeTextViaSendInput(Job.Text);
        end
        else
        begin
          Ok := SendUnicodeTextViaSendInput(Job.Text);
          if not Ok then
            Ok := InsertViaClipboardSynced(Job.Text);
        end;
        if not Ok then
          ErrMsg := 'Windows blocked simulated text input into the target window.';
      end
      else
        ErrMsg := 'Target application window is no longer available.';

      if Ok then
      begin
        FLock.Enter;
        try
          FLastInsertedWnd := Job.TargetWnd;
          FLastInsertedText := Job.Text;
          FLastInsertedTick := GetTickCount64;
        finally
          FLock.Leave;
        end;
      end
      else if Assigned(Job.OnError) and (ErrMsg <> '') then
        QueueInsertError(Job.OnError, ErrMsg);
    end;
  finally
    CoUninitialize;
  end;
end;

function EnsureWorker: TInsertionWorker;
begin
  if GInsertWorker = nil then
  begin
    GInsertInitLock.Enter;
    try
      if GInsertWorker = nil then
        GInsertWorker := TInsertionWorker.Create;
    finally
      GInsertInitLock.Leave;
    end;
  end;
  Result := GInsertWorker;
end;

procedure EnqueueTextInsertion(const TargetWnd: HWND; const Text: string;
  const OnError: TVoiceInsertErrorProc);
var
  Job: TVoiceInsertJob;
begin
  if Text = '' then
    Exit;
  Job.TargetWnd := TargetWnd;
  Job.Text := Text;
  Job.OnError := OnError;
  EnsureWorker.Enqueue(Job);
end;

procedure ClearInsertionQueue;
begin
  if GInsertWorker <> nil then
    GInsertWorker.Clear;
end;

procedure ShutdownInsertionQueue;
var
  W: TInsertionWorker;
begin
  if GInsertWorker <> nil then
  begin
    W := GInsertWorker;
    GInsertWorker := nil;
    W.Clear;
    W.Terminate;
    W.FSignal.SetEvent;
    W.WaitFor;
    W.Free;
  end;
end;

initialization
  GInsertInitLock := TCriticalSection.Create;

finalization
  ShutdownInsertionQueue;
  FreeAndNil(GInsertInitLock);

end.
