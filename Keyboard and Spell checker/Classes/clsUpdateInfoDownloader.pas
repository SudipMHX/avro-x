{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../ProjectDefines.inc}
unit clsUpdateInfoDownloader;

interface

uses
  System.SysUtils,
  System.Classes,
  System.JSON,
  System.Net.HttpClient,
  System.Net.URLClient,
  System.Net.HttpClientComponent,
  Vcl.Forms,
  Winapi.Windows,
  Winapi.WinInet;

type
  TUpdateStatusCallback = procedure(const StatusText: string; const UpdateAvailable: Boolean;
    const ReleaseUrl: string) of object;

  TUpdateCheck = class
    private
      HttpClient:       TNetHTTPClient;
      StillDownloading: Boolean;
      Verbose:          Boolean;
      FOnStatus:        TUpdateStatusCallback;

      function ParseVersionTag(const TagStr: string; out Major, Minor, Release, Build: Integer): Boolean;
      function IsUpdate(const Major, Minor, Release, Build: Integer): Boolean;
      procedure ProcessGitHubResponse(const StatusCode: Integer; const ResponseBody: string);
      procedure NotifyUI(const Msg: string; const HasUpdate: Boolean; const Url: string);
    public
      function IsConnected: Boolean;
      procedure Check;
      procedure CheckSilent;
      constructor Create;
      destructor Destroy; override;

      property OnStatus: TUpdateStatusCallback read FOnStatus write FOnStatus;
  end;

var
  Updater: TUpdateCheck;

const
  GITHUB_LATEST_RELEASE_API = 'https://api.github.com/repos/SudipMHX/avro-x/releases/latest';
  GITHUB_RELEASES_PAGE      = 'https://github.com/SudipMHX/avro-x/releases';

implementation

uses
  clsFileVersion,
  ufrmUpdateNotify,
  uWindowHandlers,
  System.Threading,
  DebugLog;

{ TUpdateCheck }

constructor TUpdateCheck.Create;
begin
  inherited Create;
  HttpClient := TNetHTTPClient.Create(nil);
  HttpClient.UserAgent := 'Avro-X-UpdateChecker/1.0 (+https://github.com/SudipMHX/avro-x)';
  HttpClient.Accept := 'application/vnd.github+json';
  HttpClient.ConnectionTimeout := 8000;
  HttpClient.ResponseTimeout := 10000;
  HttpClient.AllowCookies := False;
  StillDownloading := False;
end;

destructor TUpdateCheck.Destroy;
begin
  HttpClient.Free;
  inherited Destroy;
end;

procedure TUpdateCheck.NotifyUI(const Msg: string; const HasUpdate: Boolean; const Url: string);
begin
  if Assigned(FOnStatus) then
    FOnStatus(Msg, HasUpdate, Url);
end;

procedure TUpdateCheck.Check;
begin
  if StillDownloading then
    Exit;

  Verbose := True;
  StillDownloading := True;
  NotifyUI('Checking GitHub releases (SudipMHX/avro-x)...', False, GITHUB_RELEASES_PAGE);

  TTask.Run(
    procedure
    var
      Resp: IHTTPResponse;
      Code: Integer;
      Body: string;
    begin
      try
        Resp := HttpClient.Get(GITHUB_LATEST_RELEASE_API);
        Code := Resp.StatusCode;
        Body := Resp.ContentAsString(TEncoding.UTF8);
        TThread.Queue(nil,
          procedure
          begin
            ProcessGitHubResponse(Code, Body);
          end);
      except
        on E: Exception do
        begin
          TThread.Queue(nil,
            procedure
            begin
              StillDownloading := False;
              NotifyUI('Could not reach GitHub releases (network unavailable).', False, GITHUB_RELEASES_PAGE);
              if Verbose then
                Application.MessageBox(
                  'Unable to reach GitHub to check for updates. Please verify your internet connection or visit https://github.com/SudipMHX/avro-x/releases.',
                  'Avro X Update Check', MB_OK or MB_ICONINFORMATION);
            end);
        end;
      end;
    end);
end;

procedure TUpdateCheck.CheckSilent;
begin
  if StillDownloading then
    Exit;

  Verbose := False;
  StillDownloading := True;

  TTask.Run(
    procedure
    var
      Resp: IHTTPResponse;
      Code: Integer;
      Body: string;
    begin
      try
        Resp := HttpClient.Get(GITHUB_LATEST_RELEASE_API);
        Code := Resp.StatusCode;
        Body := Resp.ContentAsString(TEncoding.UTF8);
        TThread.Queue(nil,
          procedure
          begin
            ProcessGitHubResponse(Code, Body);
          end);
      except
        on E: Exception do
        begin
          TThread.Queue(nil,
            procedure
            begin
              StillDownloading := False;
            end);
        end;
      end;
    end);
end;

function TUpdateCheck.ParseVersionTag(const TagStr: string;
  out Major, Minor, Release, Build: Integer): Boolean;
var
  Clean: string;
  Parts: TArray<string>;
begin
  Major := 0;
  Minor := 0;
  Release := 0;
  Build := 0;

  Clean := Trim(TagStr);
  if Clean.StartsWith('v', True) then
    Delete(Clean, 1, 1);

  // Strip pre-release suffix like -beta.1
  if Pos('-', Clean) > 0 then
    Clean := Copy(Clean, 1, Pos('-', Clean) - 1);

  Parts := Clean.Split(['.']);
  Result := Length(Parts) >= 2;
  if not Result then
    Exit;

  Major := StrToIntDef(Parts[0], 0);
  Minor := StrToIntDef(Parts[1], 0);
  if Length(Parts) >= 3 then
    Release := StrToIntDef(Parts[2], 0);
  if Length(Parts) >= 4 then
    Build := StrToIntDef(Parts[3], 0);
end;

procedure TUpdateCheck.ProcessGitHubResponse(const StatusCode: Integer; const ResponseBody: string);
var
  Parsed: TJSONValue;
  Obj: TJSONObject;
  TagName, ReleaseUrl, PubDate, VerDisplay: string;
  Major, Minor, Release, Build: Integer;
begin
  StillDownloading := False;

  if StatusCode = 404 then
  begin
    NotifyUI('No published GitHub release found yet on SudipMHX/avro-x.', False, GITHUB_RELEASES_PAGE);
    if Verbose then
      Application.MessageBox(
        'No GitHub release has been published yet for SudipMHX/avro-x.' + #13#10 +
        'You can check https://github.com/SudipMHX/avro-x/releases directly.',
        'Avro X Update Check', MB_OK or MB_ICONINFORMATION);
    Exit;
  end;

  if StatusCode = 403 then
  begin
    NotifyUI('GitHub API rate limit reached. Open Releases page directly.', False, GITHUB_RELEASES_PAGE);
    if Verbose then
      Application.MessageBox(
        'GitHub API rate limit reached temporarily. Visit https://github.com/SudipMHX/avro-x/releases in your browser to check releases.',
        'Avro X Update Check', MB_OK or MB_ICONINFORMATION);
    Exit;
  end;

  if StatusCode <> 200 then
  begin
    NotifyUI(Format('GitHub update check returned HTTP %d.', [StatusCode]), False, GITHUB_RELEASES_PAGE);
    if Verbose then
      Application.MessageBox(
        PChar(Format('Unable to check updates right now (HTTP %d). Visit https://github.com/SudipMHX/avro-x/releases.', [StatusCode])),
        'Avro X Update Check', MB_OK or MB_ICONWARNING);
    Exit;
  end;

  Parsed := TJSONObject.ParseJSONValue(ResponseBody);
  if (Parsed = nil) or (not (Parsed is TJSONObject)) then
  begin
    Parsed.Free;
    NotifyUI('Unexpected response from GitHub Releases API.', False, GITHUB_RELEASES_PAGE);
    Exit;
  end;

  Obj := TJSONObject(Parsed);
  try
    TagName := Obj.GetValue<string>('tag_name', '');
    ReleaseUrl := Obj.GetValue<string>('html_url', GITHUB_RELEASES_PAGE);
    PubDate := Copy(Obj.GetValue<string>('published_at', ''), 1, 10);

    if not ParseVersionTag(TagName, Major, Minor, Release, Build) then
    begin
      NotifyUI('Latest release tag: ' + TagName + ' (open GitHub Releases to inspect).', False, ReleaseUrl);
      Exit;
    end;

    VerDisplay := Format('%d.%d.%d.%d', [Major, Minor, Release, Build]);
    if IsUpdate(Major, Minor, Release, Build) then
    begin
      NotifyUI('Update available: ' + TagName, True, ReleaseUrl);
      CheckCreateForm(TfrmUpdateNotify, frmUpdateNotify, 'frmUpdateNotify');
      frmUpdateNotify.SetupAndShow(VerDisplay, PubDate, ReleaseUrl, ReleaseUrl);
    end
    else
    begin
      NotifyUI('You are up to date (latest release: ' + TagName + ').', False, ReleaseUrl);
      if Verbose then
        Application.MessageBox(
          PChar('You are using the latest version of Avro X (latest release: ' + TagName + ').'),
          'Avro X Update Check', MB_OK or MB_ICONINFORMATION);
    end;
  finally
    Obj.Free;
  end;
end;

function TUpdateCheck.IsConnected: Boolean;
var
  dwConnectionTypes: DWORD;
begin
  dwConnectionTypes := INTERNET_CONNECTION_MODEM + INTERNET_CONNECTION_LAN + INTERNET_CONNECTION_PROXY;
  Result := InternetGetConnectedState(@dwConnectionTypes, 0);
end;

function TUpdateCheck.IsUpdate(const Major, Minor, Release, Build: Integer): Boolean;
var
  Version: TFileVersion;
begin
  Version := TFileVersion.Create;
  Log(Format('IsUpdate check (GitHub) %d.%d.%d.%d vs Local %d.%d.%d.%d',
    [Major, Minor, Release, Build, Version.VerMajor, Version.VerMinor, Version.VerRelease, Version.VerBuild]));
  try
    Result := (Major > Version.VerMajor) or
      ((Major = Version.VerMajor) and (Minor > Version.VerMinor)) or
      ((Major = Version.VerMajor) and (Minor = Version.VerMinor) and (Release > Version.VerRelease)) or
      ((Major = Version.VerMajor) and (Minor = Version.VerMinor) and (Release = Version.VerRelease) and (Build > Version.VerBuild));
  finally
    Version.Free;
  end;
end;

end.
