{
  =============================================================================
  This Source Code Form is subject to the terms of the Mozilla Public
  License, v. 2.0. If a copy of the MPL was not distributed with this
  file, You can obtain one at https://mozilla.org/MPL/2.0/.
  =============================================================================
}

{$INCLUDE ../../ProjectDefines.inc}
unit uVoiceInterfaces;

interface

uses
  System.SysUtils;

type
  TVoiceLanguage = (vlBanglaBD, vlEnglishUS);
  TVoiceProviderKind = (vpkBrowser, vpkWindowsSAPI, vpkWhisperCpp);
  TVoiceSessionState = (vssIdle, vssListening, vssProcessing, vssSuccess, vssError);

  TVoiceTranscriptCallback = procedure(const Text: string; const IsFinal: Boolean) of object;
  TVoiceStateCallback      = procedure(const State: TVoiceSessionState; const StatusMsg: string) of object;
  TVoiceErrorCallback      = procedure(const ErrorCode, UserMessage, Guidance: string) of object;
  TVoiceLevelCallback      = procedure(const Level01: Single) of object;

  ISpeechRecognitionProvider = interface
    ['{7D89C2F1-4E53-4A6D-9B72-18D4E6F9A102}']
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
  end;

function VoiceLanguageToCode(const Lang: TVoiceLanguage): string;
function CodeToVoiceLanguage(const Code: string): TVoiceLanguage;
function VoiceLanguageDisplayName(const Lang: TVoiceLanguage): string;
function ProviderKindToSetting(const Kind: TVoiceProviderKind): string;
function SettingToProviderKind(const S: string): TVoiceProviderKind;

implementation

function VoiceLanguageToCode(const Lang: TVoiceLanguage): string;
begin
  case Lang of
    vlEnglishUS: Result := 'en-US';
  else
    Result := 'bn-BD';
  end;
end;

function CodeToVoiceLanguage(const Code: string): TVoiceLanguage;
begin
  if SameText(Trim(Code), 'en-US') then
    Result := vlEnglishUS
  else
    Result := vlBanglaBD;
end;

function VoiceLanguageDisplayName(const Lang: TVoiceLanguage): string;
begin
  case Lang of
    vlEnglishUS: Result := 'English (en-US)';
  else
    Result := 'Bangla (bn-BD)';
  end;
end;

function ProviderKindToSetting(const Kind: TVoiceProviderKind): string;
begin
  case Kind of
    vpkWindowsSAPI: Result := 'WINDOWS_SAPI';
    vpkWhisperCpp:  Result := 'WHISPER_CPP';
  else
    Result := 'BROWSER';
  end;
end;

function SettingToProviderKind(const S: string): TVoiceProviderKind;
var
  U: string;
begin
  U := UpperCase(Trim(S));
  if U = 'WINDOWS_SAPI' then
    Result := vpkWindowsSAPI
  else if U = 'WHISPER_CPP' then
    Result := vpkWhisperCpp
  else
    Result := vpkBrowser;
end;

end.
