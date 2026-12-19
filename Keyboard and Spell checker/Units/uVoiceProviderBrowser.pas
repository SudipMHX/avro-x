{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceProviderBrowser;

interface

uses
  Winapi.Windows,
  Winapi.WinSock2,
  Winapi.ShellAPI,
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.SyncObjs,
  System.Win.Registry,
  IdCustomHTTPServer,
  IdContext,
  IdHTTPServer,
  IdGlobal,
  uVoiceInterfaces;

type
  TBrowserVoiceProvider = class(TInterfacedObject, ISpeechRecognitionProvider)
    private
      FServer:       TIdHTTPServer;
      FLock:         TCriticalSection;
      FToken:        string;
      FLang:         TVoiceLanguage;
      FActive:       Boolean;
      FPendingCmd:   string; // 'run' | 'stop' | 'cancel'
      FProcessInfo:  TProcessInformation;
      FHasProcess:   Boolean;
      FDeltaQueue:   TStringList;

      FOnTranscript: TVoiceTranscriptCallback;
      FOnState:      TVoiceStateCallback;
      FOnError:      TVoiceErrorCallback;
      FOnLevel:      TVoiceLevelCallback;

      function FindBrowserExecutable(out BrowserName: string): string;
      function GenerateNonce: string;
      function BuildBridgeHtml(const LangCode, Token: string): string;
      procedure HandleCommandGet(AContext: TIdContext; ARequestInfo: TIdHTTPRequestInfo;
        AResponseInfo: TIdHTTPResponseInfo);
      procedure StopServerAndProcess(const TerminateBrowser: Boolean);
      procedure QueueState(const State: TVoiceSessionState; const Msg: string);
      procedure QueueTranscript(const Text: string; const IsFinal: Boolean);
      procedure QueueError(const Code, Msg, Guidance: string);
      procedure QueueLevel(const Level01: Single);
    public
      constructor Create;
      destructor Destroy; override;

      function GetKind: TVoiceProviderKind;
      function GetDisplayName: string;
      function SupportsLanguage(const Lang: TVoiceLanguage): Boolean;
      function CheckAvailability(const Lang: TVoiceLanguage; out Detail: string): Boolean;
      function StartSession(const Lang: TVoiceLanguage;
        const OnTranscript: TVoiceTranscriptCallback;
        const OnState: TVoiceStateCallback;
        const OnError: TVoiceErrorCallback;
        const OnLevel: TVoiceLevelCallback): Boolean;
      procedure StopSession;
      procedure CancelSession;
      procedure Dispose;
      function TryPopDelta(out DeltaText: string): Boolean;
  end;

implementation

uses
  uRegistrySettings;

{ TBrowserVoiceProvider }

constructor TBrowserVoiceProvider.Create;
begin
  inherited Create;
  FLock := TCriticalSection.Create;
  FActive := False;
  FPendingCmd := 'run';
  FHasProcess := False;
  FDeltaQueue := TStringList.Create;
  ZeroMemory(@FProcessInfo, SizeOf(FProcessInfo));
end;

destructor TBrowserVoiceProvider.Destroy;
begin
  Dispose;
  FreeAndNil(FDeltaQueue);
  FreeAndNil(FLock);
  inherited Destroy;
end;

function TBrowserVoiceProvider.TryPopDelta(out DeltaText: string): Boolean;
begin
  Result := False;
  DeltaText := '';
  if FLock = nil then
    Exit;
  FLock.Enter;
  try
    if (FDeltaQueue <> nil) and (FDeltaQueue.Count > 0) then
    begin
      DeltaText := FDeltaQueue[0];
      FDeltaQueue.Delete(0);
      Result := True;
    end;
  finally
    FLock.Leave;
  end;
end;

function TBrowserVoiceProvider.GetKind: TVoiceProviderKind;
begin
  Result := vpkBrowser;
end;

function TBrowserVoiceProvider.GetDisplayName: string;
begin
  Result := 'Browser Speech Recognition (Chrome / Edge)';
end;

function TBrowserVoiceProvider.SupportsLanguage(const Lang: TVoiceLanguage): Boolean;
begin
  Result := Lang in [vlBanglaBD, vlEnglishUS];
end;

function LookupAppPathInRegistry(const ExeName: string): string;
const
  SUBKEYS: array[0..1] of string = (
    'Software\Microsoft\Windows\CurrentVersion\App Paths\',
    'Software\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths\'
  );
var
  Reg: TRegistry;
  Root: HKEY;
  I: Integer;
begin
  Result := '';
  for Root in [HKEY_LOCAL_MACHINE, HKEY_CURRENT_USER] do
  begin
    for I := Low(SUBKEYS) to High(SUBKEYS) do
    begin
      Reg := TRegistry.Create(KEY_READ);
      try
        Reg.RootKey := Root;
        if Reg.OpenKeyReadOnly(SUBKEYS[I] + ExeName) then
        begin
          Result := Trim(Reg.ReadString(''));
          Result := StringReplace(Result, '"', '', [rfReplaceAll]);
          if (Result <> '') and FileExists(Result) then
            Exit(Result);
        end;
      finally
        Reg.Free;
      end;
    end;
  end;
  Result := '';
end;

function TBrowserVoiceProvider.FindBrowserExecutable(out BrowserName: string): string;
var
  ChromePath, EdgePath, Choice: string;
begin
  Result := '';
  BrowserName := '';

  ChromePath := LookupAppPathInRegistry('chrome.exe');
  if ChromePath = '' then
  begin
    if FileExists('C:\Program Files\Google\Chrome\Application\chrome.exe') then
      ChromePath := 'C:\Program Files\Google\Chrome\Application\chrome.exe'
    else if FileExists('C:\Program Files (x86)\Google\Chrome\Application\chrome.exe') then
      ChromePath := 'C:\Program Files (x86)\Google\Chrome\Application\chrome.exe';
  end;

  EdgePath := LookupAppPathInRegistry('msedge.exe');
  if EdgePath = '' then
  begin
    if FileExists('C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe') then
      EdgePath := 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'
    else if FileExists('C:\Program Files\Microsoft\Edge\Application\msedge.exe') then
      EdgePath := 'C:\Program Files\Microsoft\Edge\Application\msedge.exe';
  end;

  Choice := UpperCase(Trim(VoiceBrowserChoice));
  if Choice = 'CHROME' then
  begin
    if ChromePath <> '' then
    begin
      BrowserName := 'Google Chrome';
      Exit(ChromePath);
    end;
  end
  else if Choice = 'EDGE' then
  begin
    if EdgePath <> '' then
    begin
      BrowserName := 'Microsoft Edge';
      Exit(EdgePath);
    end;
  end;

  // AUTO: prefer Chrome for bn-BD Web Speech stability, fallback to Edge
  if ChromePath <> '' then
  begin
    BrowserName := 'Google Chrome';
    Result := ChromePath;
  end
  else if EdgePath <> '' then
  begin
    BrowserName := 'Microsoft Edge';
    Result := EdgePath;
  end;
end;

function TBrowserVoiceProvider.CheckAvailability(const Lang: TVoiceLanguage; out Detail: string): Boolean;
var
  Exe, BName: string;
begin
  Exe := FindBrowserExecutable(BName);
  if Exe = '' then
  begin
    Detail := 'Neither Google Chrome nor Microsoft Edge was found. Install Chrome or Edge, or choose another voice provider.';
    Exit(False);
  end;

  Result := True;
  Detail := Format('%s ready (%s). Sends audio to browser cloud speech service during active listening.',
    [BName, VoiceLanguageDisplayName(Lang)]);
end;

function TBrowserVoiceProvider.GenerateNonce: string;
var
  G: TGUID;
begin
  CreateGUID(G);
  Result := LowerCase(StringReplace(GUIDToString(G), '-', '', [rfReplaceAll]));
  Result := StringReplace(Result, '{', '', [rfReplaceAll]);
  Result := StringReplace(Result, '}', '', [rfReplaceAll]);
end;

procedure TBrowserVoiceProvider.QueueState(const State: TVoiceSessionState; const Msg: string);
var
  CB: TVoiceStateCallback;
begin
  FLock.Enter;
  try
    CB := FOnState;
  finally
    FLock.Leave;
  end;
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(State, Msg);
      end);
end;

procedure TBrowserVoiceProvider.QueueTranscript(const Text: string; const IsFinal: Boolean);
var
  CB: TVoiceTranscriptCallback;
begin
  FLock.Enter;
  try
    CB := FOnTranscript;
  finally
    FLock.Leave;
  end;
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(Text, IsFinal);
      end);
end;

procedure TBrowserVoiceProvider.QueueError(const Code, Msg, Guidance: string);
var
  CB: TVoiceErrorCallback;
begin
  FLock.Enter;
  try
    CB := FOnError;
  finally
    FLock.Leave;
  end;
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(Code, Msg, Guidance);
      end);
end;

procedure TBrowserVoiceProvider.QueueLevel(const Level01: Single);
var
  CB: TVoiceLevelCallback;
begin
  FLock.Enter;
  try
    CB := FOnLevel;
  finally
    FLock.Leave;
  end;
  if Assigned(CB) then
    TThread.Queue(nil,
      procedure
      begin
        CB(Level01);
      end);
end;

function TBrowserVoiceProvider.BuildBridgeHtml(const LangCode, Token: string): string;
begin
  Result :=
    '<!DOCTYPE html>' +
    '<html lang="en"><head><meta charset="utf-8">' +
    '<title>Avro X Voice Bridge</title>' +
    '<style>' +
    'body{font-family:"Segoe UI",system-ui,sans-serif;margin:0;padding:16px;background:#16181d;color:#f3f4f6;}' +
    '.card{background:#20232b;border:1px solid #303542;border-radius:10px;padding:14px;}' +
    '.title{font-size:15px;font-weight:600;margin-bottom:4px;}' +
    '.sub{font-size:12px;color:#9ca3af;margin-bottom:10px;}' +
    '.pill{display:inline-block;padding:3px 9px;border-radius:999px;font-size:12px;background:#1f3a5f;color:#93c5fd;margin-bottom:10px;}' +
    '.bar{height:6px;background:#2b303b;border-radius:4px;overflow:hidden;margin:8px 0 12px;}' +
    '.fill{height:100%;width:0%;background:#3b82f6;transition:width 80ms linear;}' +
    '.txt{font-size:14px;min-height:48px;background:#14161b;border:1px solid #2b303b;border-radius:6px;padding:8px;white-space:pre-wrap;}' +
    '.note{font-size:11px;color:#9ca3af;margin-top:10px;}' +
    'button{background:#ef4444;color:#fff;border:none;border-radius:6px;padding:6px 12px;font-size:12px;cursor:pointer;margin-top:10px;}' +
    '</style></head><body>' +
    '<div class="card">' +
    '<div class="title">Avro X Voice Recognition Bridge</div>' +
    '<div class="sub" id="status">Starting microphone and browser speech engine...</div>' +
    '<div class="pill">Language: ' + LangCode + '</div>' +
    '<div class="bar"><div class="fill" id="lvl"></div></div>' +
    '<div class="txt" id="preview">Listening... speak naturally.</div>' +
    '<div class="note">Audio is processed by your browser''s speech service only while active. Use Avro X panel or Stop below to end.</div>' +
    '<button id="btnStop">Stop &amp; Return to Avro X</button>' +
    '</div>' +
    '<script>' +
    'const TOKEN = "' + Token + '";' +
    'const LANG = "' + LangCode + '";' +
    'const SR = window.SpeechRecognition || window.webkitSpeechRecognition;' +
    'const statusEl = document.getElementById("status");' +
    'const previewEl = document.getElementById("preview");' +
    'const lvlEl = document.getElementById("lvl");' +
    'let rec = null, stream = null, audioCtx = null, rafId = 0, keepRunning = true, closedByHost = false;' +
    'let finalChunks = [], lastSentFinal = "";' +
    'async function sendEv(obj){ try { await fetch("/event?token="+encodeURIComponent(TOKEN), {method:"POST", headers:{"Content-Type":"application/json"}, body:JSON.stringify(obj)}); } catch(e){} }' +
    'function stopMedia(){ keepRunning = false; if(rafId) cancelAnimationFrame(rafId); if(stream){ stream.getTracks().forEach(t=>t.stop()); stream=null; } if(audioCtx){ try{audioCtx.close();}catch(e){} audioCtx=null; } }' +
    'async function startMicMeter(){' +
    '  try {' +
    '    stream = await navigator.mediaDevices.getUserMedia({audio:true});' +
    '    audioCtx = new (window.AudioContext || window.webkitAudioContext)();' +
    '    const src = audioCtx.createMediaStreamSource(stream);' +
    '    const an = audioCtx.createAnalyser(); an.fftSize = 256; src.connect(an);' +
    '    const data = new Uint8Array(an.frequencyBinCount);' +
    '    let lastPost = 0;' +
    '    const tick = (now) => {' +
    '      if(!keepRunning) return;' +
    '      an.getByteTimeDomainData(data);' +
    '      let sum = 0; for(let i=0;i<data.length;i++){ const v=(data[i]-128)/128; sum += v*v; }' +
    '      const rms = Math.min(1, Math.sqrt(sum/data.length)*3.2);' +
    '      lvlEl.style.width = Math.round(rms*100) + "%";' +
    '      if(now - lastPost > 120){ lastPost = now; sendEv({type:"level", value:Number(rms.toFixed(3))}); }' +
    '      rafId = requestAnimationFrame(tick);' +
    '    };' +
    '    rafId = requestAnimationFrame(tick);' +
    '  } catch(e){}' +
    '}' +
    'function finish(closeWin){' +
    '  stopMedia();' +
    '  if(rec){ try{rec.stop();}catch(e){} }' +
    '  if(closeWin) setTimeout(()=>{ try{window.close();}catch(e){} }, 180);' +
    '}' +
    'document.getElementById("btnStop").onclick = async () => {' +
    '  const latestFinal = finalChunks.join(" ").trim();' +
    '  await sendEv({type:"state", state:"stopped_by_user", finalText:latestFinal});' +
    '  finish(true);' +
    '};' +
    'window.addEventListener("beforeunload", () => { stopMedia(); if(rec){ try{rec.abort();}catch(e){} } if(!closedByHost) navigator.sendBeacon("/event?token="+encodeURIComponent(TOKEN), JSON.stringify({type:"state", state:"window_closed"})); });' +
    'async function pollCmd(){' +
    '  while(keepRunning){' +
    '    try {' +
    '      const r = await fetch("/cmd?token="+encodeURIComponent(TOKEN));' +
    '      const j = await r.json();' +
    '      if(j.cmd === "stop"){ closedByHost = true; const lf = finalChunks.join(" ").trim(); await sendEv({type:"state", state:"stopped_by_host", finalText:lf}); finish(true); break; }' +
    '      if(j.cmd === "cancel"){ closedByHost = true; stopMedia(); if(rec){try{rec.abort();}catch(e){}} setTimeout(()=>{try{window.close();}catch(e){}}, 120); break; }' +
    '    } catch(e){ break; }' +
    '    await new Promise(res=>setTimeout(res, 220));' +
    '  }' +
    '}' +
    'if(!SR){' +
    '  statusEl.textContent = "Web Speech API not supported in this browser.";' +
    '  sendEv({type:"error", code:"unsupported", message:"SpeechRecognition API is unavailable in this browser."});' +
    '} else {' +
    '  startMicMeter(); pollCmd();' +
    '  const launchRec = () => {' +
    '    if(!keepRunning) return;' +
    '    rec = new SR(); rec.lang = LANG; rec.continuous = true; rec.interimResults = true;' +
    '    let sessionFinal = "", sentFinalIdx = 0;' +
    '    rec.onstart = () => { statusEl.textContent = "Listening (" + LANG + ")..."; sendEv({type:"state", state:"listening"}); };' +
    '    rec.onresult = (ev) => {' +
    '      let interim = "", finalized = "", newlyFinal = "";' +
    '      for(let i=0; i<ev.results.length; i++){' +
    '        const t = ev.results[i][0].transcript;' +
    '        if(ev.results[i].isFinal){' +
    '          finalized += t + " ";' +
    '          if(i >= sentFinalIdx){ newlyFinal += t + " "; sentFinalIdx = i + 1; }' +
    '        } else { interim += t; }' +
    '      }' +
    '      const combinedFinal = (finalChunks.join(" ") + " " + finalized).trim();' +
    '      const fullDisplay = (combinedFinal + " " + interim).trim();' +
    '      const delta = newlyFinal.trim();' +
    '      previewEl.textContent = fullDisplay || "Listening...";' +
    '      sessionFinal = finalized.trim();' +
    '      const hasNewFinal = (delta !== "") || (combinedFinal !== "" && combinedFinal !== lastSentFinal);' +
    '      if(hasNewFinal) lastSentFinal = combinedFinal;' +
    '      sendEv({type:"transcript", text:fullDisplay, finalText:combinedFinal, deltaText:delta, isFinal:hasNewFinal});' +
    '    };' +
    '    rec.onerror = (ev) => {' +
    '      if(ev.error === "no-speech" && keepRunning) return;' +
    '      statusEl.textContent = "Error: " + ev.error;' +
    '      sendEv({type:"error", code:ev.error, message:ev.message || ev.error});' +
    '      if(ev.error === "not-allowed" || ev.error === "service-not-allowed" || ev.error === "network" || ev.error === "audio-capture"){ finish(false); }' +
    '    };' +
    '    rec.onend = () => {' +
    '      if(sessionFinal){ finalChunks.push(sessionFinal); sessionFinal = ""; }' +
    '      const lf = finalChunks.join(" ").trim();' +
    '      if(lf && lf !== lastSentFinal){' +
    '        const d = lf.startsWith(lastSentFinal) ? lf.slice(lastSentFinal.length).trim() : lf;' +
    '        lastSentFinal = lf;' +
    '        sendEv({type:"transcript", text:lf, finalText:lf, deltaText:d, isFinal:true});' +
    '      }' +
    '      if(keepRunning){ setTimeout(launchRec, 120); }' +
    '      else { sendEv({type:"state", state:"ended", finalText:lf}); }' +
    '    };' +
    '    try { rec.start(); } catch(e){ sendEv({type:"error", code:"start_failed", message:e.message}); }' +
    '  };' +
    '  launchRec();' +
    '}' +
    '</script></body></html>';
end;

procedure TBrowserVoiceProvider.HandleCommandGet(AContext: TIdContext;
  ARequestInfo: TIdHTTPRequestInfo; AResponseInfo: TIdHTTPResponseInfo);
var
  ReqToken, Doc, BodyStr, EvType, ErrCode, ErrMsg, TextVal, FinalVal, DeltaVal, StateVal: string;
  Stream: TStringStream;
  Parsed: TJSONValue;
  Obj: TJSONObject;
  IsFinalVal: Boolean;
  LevelVal: Double;
begin
  ReqToken := ARequestInfo.Params.Values['token'];
  if (FToken = '') or (ReqToken <> FToken) then
  begin
    AResponseInfo.ResponseNo := 403;
    AResponseInfo.ContentText := 'Forbidden';
    Exit;
  end;

  Doc := LowerCase(ARequestInfo.Document);

  if Doc = '/voice' then
  begin
    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentType := 'text/html; charset=utf-8';
    AResponseInfo.ContentText := BuildBridgeHtml(VoiceLanguageToCode(FLang), FToken);
    Exit;
  end;

  if Doc = '/cmd' then
  begin
    FLock.Enter;
    try
      StateVal := FPendingCmd;
    finally
      FLock.Leave;
    end;
    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentType := 'application/json; charset=utf-8';
    AResponseInfo.ContentText := '{"cmd":"' + StateVal + '"}';
    Exit;
  end;

  if Doc = '/event' then
  begin
    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentType := 'application/json; charset=utf-8';
    AResponseInfo.ContentText := '{"ok":true}';

    if ARequestInfo.PostStream <> nil then
    begin
      Stream := TStringStream.Create('', TEncoding.UTF8);
      try
        ARequestInfo.PostStream.Position := 0;
        Stream.CopyFrom(ARequestInfo.PostStream, ARequestInfo.PostStream.Size);
        BodyStr := Stream.DataString;
      finally
        Stream.Free;
      end;

      Parsed := TJSONObject.ParseJSONValue(BodyStr);
      if (Parsed <> nil) and (Parsed is TJSONObject) then
      begin
        Obj := TJSONObject(Parsed);
        try
          EvType := Obj.GetValue<string>('type', '');
          if EvType = 'level' then
          begin
            if Obj.TryGetValue<Double>('value', LevelVal) then
              QueueLevel(Single(LevelVal));
          end
          else if EvType = 'transcript' then
          begin
            TextVal := Obj.GetValue<string>('text', '');
            FinalVal := Obj.GetValue<string>('finalText', '');
            DeltaVal := Trim(Obj.GetValue<string>('deltaText', ''));
            IsFinalVal := Obj.GetValue<Boolean>('isFinal', False);
            if IsFinalVal and (FinalVal <> '') then
            begin
              FLock.Enter;
              try
                if FDeltaQueue <> nil then
                  FDeltaQueue.Add(DeltaVal);
              finally
                FLock.Leave;
              end;
              QueueTranscript(FinalVal, True);
            end
            else
              QueueTranscript(TextVal, False);
          end
          else if EvType = 'state' then
          begin
            StateVal := Obj.GetValue<string>('state', '');
            if StateVal = 'listening' then
              QueueState(vssListening, 'Listening via Browser Speech Recognition...')
            else if (StateVal = 'stopped_by_user') or (StateVal = 'stopped_by_host') or (StateVal = 'ended') then
            begin
              FinalVal := Obj.GetValue<string>('finalText', '');
              DeltaVal := Trim(Obj.GetValue<string>('deltaText', ''));
              if FinalVal <> '' then
              begin
                FLock.Enter;
                try
                  if FDeltaQueue <> nil then
                    FDeltaQueue.Add(DeltaVal);
                finally
                  FLock.Leave;
                end;
                QueueTranscript(FinalVal, True);
              end;
              FLock.Enter;
              try
                FActive := False;
              finally
                FLock.Leave;
              end;
              QueueState(vssSuccess, 'Transcription ready.');
            end
            else if StateVal = 'window_closed' then
            begin
              FLock.Enter;
              try
                if FActive then
                begin
                  FActive := False;
                  QueueState(vssIdle, 'Browser voice window closed.');
                end;
              finally
                FLock.Leave;
              end;
            end;
          end
          else if EvType = 'error' then
          begin
            ErrCode := Obj.GetValue<string>('code', 'unknown');
            ErrMsg := Obj.GetValue<string>('message', 'Speech recognition error.');
            FLock.Enter;
            try
              FActive := False;
            finally
              FLock.Leave;
            end;

            if ErrCode = 'not-allowed' then
              QueueError(ErrCode, 'Microphone permission denied in browser.',
                'Allow microphone access for 127.0.0.1 in your browser site settings and check Windows Privacy > Microphone.')
            else if ErrCode = 'network' then
              QueueError(ErrCode, 'Browser speech service unreachable.',
                'Check your internet connection. If Microsoft Edge fails on this network, switch Browser choice to Google Chrome or try Windows Speech (en-US).')
            else if ErrCode = 'audio-capture' then
              QueueError(ErrCode, 'No working microphone detected.',
                'Verify your microphone is plugged in and enabled in Windows Sound Settings.')
            else if ErrCode = 'language-not-supported' then
              QueueError(ErrCode, Format('Language %s is not supported by this browser.', [VoiceLanguageToCode(FLang)]),
                'Use Google Chrome for Bengali (bn-BD), or configure optional offline whisper.cpp.')
            else
              QueueError(ErrCode, ErrMsg, 'Retry or switch voice provider in Settings > Voice Typing.');
          end;
        finally
          Obj.Free;
        end;
      end
      else
        Parsed.Free;
    end;
    Exit;
  end;

  AResponseInfo.ResponseNo := 404;
  AResponseInfo.ContentText := 'Not Found';
end;

function GetBoundPort(const SockHandle: THandle): Word;
var
  Addr: TSockAddrIn;
  Len: Integer;
begin
  Result := 0;
  Len := SizeOf(Addr);
  ZeroMemory(@Addr, Len);
  if getsockname(TSocket(SockHandle), PSockAddr(@Addr)^, Len) = 0 then
    Result := ntohs(Addr.sin_port);
end;

function TBrowserVoiceProvider.StartSession(const Lang: TVoiceLanguage;
  const OnTranscript: TVoiceTranscriptCallback;
  const OnState: TVoiceStateCallback;
  const OnError: TVoiceErrorCallback;
  const OnLevel: TVoiceLevelCallback): Boolean;
var
  ExePath, BName, Url, CmdLine: string;
  SI: TStartupInfo;
  Port: Word;
begin
  Result := False;
  StopServerAndProcess(True);

  ExePath := FindBrowserExecutable(BName);
  if ExePath = '' then
  begin
    if Assigned(OnError) then
      OnError('no_browser', 'No supported browser found.',
        'Install Google Chrome or Microsoft Edge for Browser Speech Recognition.');
    Exit(False);
  end;

  FLock.Enter;
  try
    FLang := Lang;
    FOnTranscript := OnTranscript;
    FOnState := OnState;
    FOnError := OnError;
    FOnLevel := OnLevel;
    FToken := GenerateNonce;
    FPendingCmd := 'run';
    FActive := True;
    if FDeltaQueue <> nil then
      FDeltaQueue.Clear;
  finally
    FLock.Leave;
  end;

  FServer := TIdHTTPServer.Create(nil);
  try
    FServer.DefaultPort := 47831;
    FServer.Bindings.Clear;
    with FServer.Bindings.Add do
    begin
      IP := '127.0.0.1';
      Port := 47831;
    end;
    FServer.OnCommandGet := HandleCommandGet;
    FServer.OnCommandOther := HandleCommandGet;
    try
      FServer.Active := True;
    except
      FServer.Active := False;
      FServer.DefaultPort := 0;
      FServer.Bindings.Clear;
      with FServer.Bindings.Add do
      begin
        IP := '127.0.0.1';
        Port := 0;
      end;
      FServer.Active := True;
    end;
    Port := GetBoundPort(FServer.Bindings[0].Handle);
    if Port = 0 then
      Port := FServer.Bindings[0].Port;
  except
    on E: Exception do
    begin
      FreeAndNil(FServer);
      FLock.Enter;
      try
        FActive := False;
      finally
        FLock.Leave;
      end;
      QueueError('server_bind', 'Failed to start local voice bridge.', E.Message);
      Exit(False);
    end;
  end;

  Url := Format('http://127.0.0.1:%d/voice?token=%s', [Port, FToken]);
  CmdLine := Format('"%s" --app="%s" --window-size=360,180 --window-position=24,24', [ExePath, Url]);
  UniqueString(CmdLine);

  ZeroMemory(@SI, SizeOf(SI));
  SI.cb := SizeOf(SI);
  SI.dwFlags := STARTF_USESHOWWINDOW;
  SI.wShowWindow := SW_SHOWMINNOACTIVE;
  ZeroMemory(@FProcessInfo, SizeOf(FProcessInfo));

  if not CreateProcess(nil, PChar(CmdLine), nil, nil, False, 0, nil, nil, SI, FProcessInfo) then
  begin
    StopServerAndProcess(False);
    QueueError('launch_browser', 'Could not launch ' + BName + '.', SysErrorMessage(GetLastError));
    Exit(False);
  end;

  FHasProcess := True;
  QueueState(vssListening, 'Connecting to ' + BName + '...');
  Result := True;
end;

procedure TBrowserVoiceProvider.StopSession;
begin
  FLock.Enter;
  try
    if not FActive then
      Exit;
    FPendingCmd := 'stop';
    FActive := False;
  finally
    FLock.Leave;
  end;
  QueueState(vssProcessing, 'Finalizing transcription...');
end;

procedure TBrowserVoiceProvider.CancelSession;
begin
  FLock.Enter;
  try
    FPendingCmd := 'cancel';
    FActive := False;
  finally
    FLock.Leave;
  end;
  Sleep(280);
  StopServerAndProcess(True);
  QueueState(vssIdle, 'Cancelled.');
end;

procedure TBrowserVoiceProvider.StopServerAndProcess(const TerminateBrowser: Boolean);
begin
  if FServer <> nil then
  begin
    try
      FServer.Active := False;
    except
    end;
    FreeAndNil(FServer);
  end;

  if FHasProcess then
  begin
    if TerminateBrowser and (FProcessInfo.hProcess <> 0) then
    begin
      if WaitForSingleObject(FProcessInfo.hProcess, 400) = WAIT_TIMEOUT then
        TerminateProcess(FProcessInfo.hProcess, 0);
    end;
    if FProcessInfo.hThread <> 0 then
      CloseHandle(FProcessInfo.hThread);
    if FProcessInfo.hProcess <> 0 then
      CloseHandle(FProcessInfo.hProcess);
    ZeroMemory(@FProcessInfo, SizeOf(FProcessInfo));
    FHasProcess := False;
  end;
end;

procedure TBrowserVoiceProvider.Dispose;
begin
  FLock.Enter;
  try
    FPendingCmd := 'cancel';
    FActive := False;
    FOnTranscript := nil;
    FOnState := nil;
    FOnError := nil;
    FOnLevel := nil;
  finally
    FLock.Leave;
  end;
  StopServerAndProcess(True);
end;

end.
