# AVRO X — Modernization Architecture (Phase 1)

**Owner:** Agent 00 (Principal Architect), in coordination with Agents 02–13  
**Target Platform:** Windows 10 / Windows 11 Desktop (Win64 primary, Win32 compatible)  
**Primary Language & UI Framework:** Delphi 12 VCL (preserving existing RTL, VCL, FireDAC, and Win32 hook architecture)

---

## 1. Architectural Principles

1. **Non-Invasive Engine Isolation:** The low-level hook (`KeyboardHook.pas`), `TLayout` (`clsLayout.pas`), phonetic engine (`clsE2BCharBased.pas` / `clsEnglishToBangla.pas`), fixed-layout engines (`clsGenericLayoutModern.pas` / `clsGenericLayoutOld.pas`), and `AvroSpell.dll` remain authoritative for typing and spell-checking. New UI and Voice Typing subsystems interact with them through narrow, well-defined facade contracts—never by embedding UI logic into typing classes.
2. **Coexistence of Classic & Modern Surfaces:** `TAvroMainForm1` remains the hidden service/tray/hook owner (`Application.MainForm` or service host), while the new **Avro X Dashboard** (`ufrmAvroXMain.pas`) and **Floating Voice Panel** (`ufrmVoicePanel.pas`) operate as clean, non-blocking VCL views that respect `IgnorableWindow` and per-window mode tracking. Classic `TopBar` and `.avroskin` support remain available for users who want them.
3. **Dual Persistence (Standard & Portable):** All new configuration keys (Appearance, Theme Tokens, Voice Provider/Language/Microphone/Privacy) extend `uRegistrySettings.pas` so both Windows Registry (`HKCU\Software\OmicronLab\Avro Keyboard`) and Portable `Settings.xml` persist identically.
4. **Win64 Safety First:** All handle, pointer, hook, and IPC boundaries (`HHOOK`, `HWND`, `LRESULT`, `ULONG_PTR`, `LPARAM`, `cbData` in `WM_COPYDATA`) must use pointer-sized Winapi types.

---

## 2. Target Module & Layering Architecture

```
+-----------------------------------------------------------------------------+
|                        AVRO X PRESENTATION LAYER (VCL)                      |
|  - ufrmAvroXMain (Sidebar Shell: Dashboard, Typing, Voice, Layouts,         |
|    Appearance, Settings, About)                                             |
|  - ufrmVoicePanel (Always-on-top compact/expanded floating panel,           |
|    WS_EX_NOACTIVATE safe insertion)                                         |
|  - Legacy Forms (uTopBar, ufrmPrevW, uLayoutViewer, ufrmAvroMouse, etc.)    |
+--------------------------------------+--------------------------------------+
                                       |
         +-----------------------------+-----------------------------+
         v                             v                             v
+--------------------+     +-----------------------+     +--------------------+
|  UI / THEME LAYER  |     |  VOICE TYPING ENGINE  |     | SETTINGS / SERVICE |
| - uAvroTheme       |     | - ISpeechRecognition  |     | - uRegistrySettings|
| - uDesignTokens    |     |   Provider            |     | - uAvroXConfig     |
| - uGlassBackdrop   |     | - uAudioCapture       |     | - uDiagnosticsLog  |
|   (DWM Mica/Acrylic|     |   (WASAPI / WaveIn)   |     | - Secure Credential|
|    + Fallback)     |     | - uTextNormalizer     |     |   Store (DPAPI)    |
|                    |     | - uTextInserter       |     |                    |
+--------------------+     +-----------------------+     +--------------------+
                                                                     |
         +-----------------------------------------------------------+
         v
+-----------------------------------------------------------------------------+
|                 EXISTING AVRO CORE ENGINE (PRESERVED)                       |
| - uForm1 (TAvroMainForm1)  - KeyboardHook.pas  - KeyboardFunctions.pas      |
| - clsLayout.pas -> clsAvroPhonetic / clsGenericLayoutModern / Old           |
| - uDBase.pas (FireDAC SQLite)  - AvroSpell.dll                              |
+-----------------------------------------------------------------------------+
```

---

## 3. UI & Liquid Glass Design System (Agents 02, 03, 04, 09)

### 3.1 Shell & Navigation (`ufrmAvroXMain.pas`)

- **Top Title Bar (Custom Chrome via `DwmExtendFrameIntoClientArea` / `WM_NCHITTEST`):** App icon + `"Avro X — Bangla Typing, Reimagined"`, active mode badge (`BN` / `EN`), quick theme toggle, Minimize-to-Tray button, Minimize, Maximize, Close (hides to tray when minimize-to-tray is active).
- **Left Navigation Rail (`220px` scaled DPI-aware):**
  1. **Dashboard** — Live mode (`Bangla` / `System Default`), active layout, phonetic mode, voice readiness, selected mic, quick toggles, real shortcut reference (no fabricated analytics).
  2. **Typing** — Avro Phonetic options, AutoCorrect toggle & manager launch, Fixed Layout options, Output Encoding (`Unicode` / `ANSI`), Caret Preview settings.
  3. **Voice Typing** — Provider selection, Bangla (`bn-BD`) / English (`en-US`) / Mixed mode, microphone selector, punctuation & insertion options, API credential setup, microphone test, privacy notice.
  4. **Keyboard Layouts** — Built-in & `.avrolayout` list, active layout switch, launch Layout Viewer, launch Layout Editor, install layout.
  5. **Appearance** — Theme (`Adaptive`, `Light`, `Dark`, `Liquid Glass`), Accent Color, Transparency / Backdrop intensity, Reduced Motion toggle, TopBar skin selector.
  6. **Settings** — General (Startup, Splash, Tray behavior, Hotkeys), Advanced (Diagnostics, Export/Import config backup, Reset to defaults).
  7. **About** — Avro X + OmicronLab attribution, MPL 2.0 license, version/build info, Help PDFs, Update check.

### 3.2 Design Tokens (`uDesignTokens.pas` & `uAvroTheme.pas`)

- **Typography:** `Segoe UI Variable` (fallback `Segoe UI`) for Latin UI, `Siyam Rupali` / `Kalpurush` for Bangla samples; scale hierarchy (`Caption 12px`, `Body 14px`, `Subtitle 16px`, `Title 20px`, `Display 28px`, scaled by `CurrentPPI / 96`).
- **Spacing & Radii:** `4px` base grid (`8, 12, 16, 20, 24`), card radius `8px`, button/input radius `6px`, floating pill radius `12px`.
- **Theme Modes:**
  1. `Adaptive` (default — tracks `HKCU\...\Personalize\AppsUseLightTheme` via `WM_SETTINGCHANGE` / `ImmersiveColorSet` + system accent color).
  2. `Light` (Fluent warm neutral `#F3F3F3` base, `#FFFFFF` elevated card, `#1B1B1B` primary text, `#5F5F5F` secondary text, `#E5E5E5` subtle 1px hairline).
  3. `Dark` (Fluent `#202020` base, `#2B2B2B` card, `#F5F5F5` primary text, `#A8A8A8` secondary text, `#383838` hairline).
  4. `Liquid Glass` (Translucent layered surfaces with DWM Mica/Acrylic backdrop, subtle top-edge specular border highlight, high-contrast scrim behind text so WCAG AA contrast >= 4.5:1 is always maintained).

### 3.3 Native Windows Composition & Fallback (`uGlassBackdrop.pas`)

- **Windows 11 Build >= 22621:** `DwmSetWindowAttribute` with `DWMWA_SYSTEMBACKDROP_TYPE` (`DWMSBT_MAINWINDOW` Mica / `DWMSBT_TRANSIENTWINDOW` Acrylic), `DWMWA_USE_IMMERSIVE_DARK_MODE`, and `DWMWA_WINDOW_CORNER_PREFERENCE` (`DWMWCP_ROUND`).
- **Windows 10 (>= 1803) Fallback:** `SetWindowCompositionAttribute` (`ACCENT_ENABLE_ACRYLICBLURBEHIND` with guarded drag/resize throttling) or `ACCENT_ENABLE_BLURBEHIND`.
- **Unsupported / High-Contrast / Transparency-Disabled Fallback:** Check `HKCU\...\Personalize\EnableTransparency` and `SystemParametersInfo(SPI_GETHIGHCONTRAST)`; gracefully fall back to opaque themed Fluent surfaces with subtle hairline borders.
- **Reduced Motion:** Respect `SystemParametersInfo(SPI_GETCLIENTAREAANIMATION)` to disable non-essential transitions.

---

## 4. Voice Typing Architecture (Agents 05, 06, 13)

### 4.1 Provider Evaluation (Based on Verified Support)

| Approach | Bengali (`bn-BD`) Support | English (`en-US`) | Mixed `bn+en` | Latency & Quality | Offline / Privacy | Cost / Credentials |
| --- | --- | --- | --- | --- | --- | --- |
| **Windows SAPI / OneCore / WinRT** | **NO** (empirically verified: only `en-US` installed/available on Win 11 Build 26300) | Yes (`en-US`) | No | Low latency, local | Offline, private | Free / built-in |
| **Cloud Streaming / REST ASR (e.g., Google Cloud STT v2 / Azure Speech / OpenAI Whisper API / Groq Whisper)** | **Yes** (`bn-BD` supported natively with punctuation & regional accents) | Yes | Partial/Yes (Whisper multilingual handles code-switching `bn+en` well) | High accuracy, ~300ms–1.5s | Cloud (requires user awareness & opt-in) | User-provided API key (stored DPAPI-encrypted) |
| **Local Neural ASR (`whisper.cpp` DLL/process)** | Yes (`small`/`medium` multilingual models support `bn`, though large download 500MB–1.5GB) | Yes | Yes (multilingual prompt) | CPU/GPU dependent | 100% Offline | Free, optional model download |

**Architectural Decision:** Define a provider-independent Delphi interface `ISpeechRecognitionProvider` so Avro X ships with:
1. **Cloud Provider(s)** (e.g., OpenAI/Compatible Whisper API & Google/Azure REST/WebSocket) for accurate `bn-BD`, `en-US`, and Bangla-English mixed dictation with clear user consent and DPAPI-protected API keys.
2. **Windows Native `en-US` Fallback Provider** (for offline English dictation when the user has no API key configured—honestly labeled as *English only; Bengali requires an enabled Bengali provider*).
3. **Optional Local `whisper.cpp` Provider Adapter** (only exposed if the user installs the optional local runtime & model—never faked).

### 4.2 Core Interface Contract (`uVoiceInterfaces.pas`)

```pascal
type
  TVoiceLanguageMode = (vlmBanglaBD, vlmEnglishUS, vlmBanglaEnglishMixed, vlmAuto);
  TVoiceState = (vsIdle, vsListening, vsProcessing, vsSuccess, vsError);

  TVoiceTranscriptEvent = reference to procedure(const Text: string; IsFinal: Boolean);
  TVoiceErrorEvent = reference to procedure(const ErrorCode, UserMessage, Guidance: string);

  ISpeechRecognitionProvider = interface
    ['{...}']
    function GetProviderId: string;
    function GetDisplayName: string;
    function SupportsLanguage(Mode: TVoiceLanguageMode): Boolean;
    function Initialize(const Config: TVoiceProviderConfig; out ErrorMsg: string): Boolean;
    function CheckAvailability(Mode: TVoiceLanguageMode; out StatusMsg: string): Boolean;
    function StartRecognition(Mode: TVoiceLanguageMode; const DeviceId: string;
      OnPartial: TVoiceTranscriptEvent; OnFinal: TVoiceTranscriptEvent;
      OnError: TVoiceErrorEvent): Boolean;
    procedure PushAudioChunk(const PCMData: PByte; ByteCount: Integer);
    procedure StopRecognition;
    procedure CancelRecognition;
    procedure Dispose;
  end;
```

### 4.3 Controlled Recognition & Insertion Pipeline

1. **Audio Capture (`uAudioCapture.pas`):** Windows WASAPI / `waveIn` 16-bit 16kHz mono PCM ring buffer on a dedicated worker thread; device-removal (`MMDevice` / `waveIn` error) detection; strict single-session mutex guard so two simultaneous recordings cannot start; zero disk persistence of raw audio by default; zeroing buffers (`ZeroMemory`) on cleanup.
2. **Text Normalization (`uVoiceNormalizer.pas`):** Whitespace cleanup, optional Bangla `dari` (`।`) / English period normalization, safe spacing around punctuation without altering speaker meaning.
3. **Floating Voice Panel (`ufrmVoicePanel.pas`):** `WS_EX_NOACTIVATE` + `WS_EX_TOPMOST` compact pill/panel with `Idle`, `Listening` (live level meter + duration + live transcript), `Processing`, `Success` (editable/confirmable transcript + Insert / Copy / Retry / Close), and `Error` (clear reason + mic permission/network guidance).
4. **Target Insertion (`uVoiceTextInserter.pas`):**
   - Primary path: `SendInput` with `KEYEVENTF_UNICODE` (handling UTF-16 surrogate pairs cleanly and batching safely).
   - Fallback path (opt-in / for apps rejecting `SendInput`): Snapshot clipboard -> set `CF_UNICODETEXT` -> `Ctrl+V` -> restore previous clipboard content safely after target processes paste.
   - Tracks target `HWND` captured *before* user interacts with the floating panel, re-focusing if needed only on explicit Insert action, and reporting failure if the target window rejects input.

---

## 5. Security, Privacy & Performance Contracts (Agents 10, 13)

- **Credentials:** User API keys stored encrypted with Windows DPAPI (`CryptProtectData` / `CryptUnprotectData`), never in plaintext XML/Registry and never hardcoded or committed.
- **Audio & Transcripts:** Microphone only opened when user clicks Start/presses Voice hotkey; stopped immediately on Stop, Cancel, Timeout, Device Error, or App Exit. Raw audio never logged; transcripts not written to debug logs unless user explicitly enables verbose diagnostics.
- **Performance:** All HTTP/ASR I/O and audio capture run off the VCL UI thread (`TTask` / `TThread`), marshaling UI updates via `TThread.Queue`. `KeyboardHook` callback stays lock-free and sub-millisecond so ordinary typing is unaffected during voice sessions.
