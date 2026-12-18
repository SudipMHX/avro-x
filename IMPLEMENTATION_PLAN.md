# AVRO X — Incremental Implementation Plan (Phases 0–7)

**Strategy:** Repository-first, incremental modernization with strict Quality Gates between phases.  
**Current Status:** Phase 0 & Phase 1 complete; **blocked on Gate 1 baseline compilation** because Delphi 12 Community Edition / RAD Studio 12 is not installed in the current environment.

---

## Phase 0 — Repository Discovery & Baseline (COMPLETE except binary compile)
- [x] Clone/sync `SudipMHX/avro-x` (`origin`) and verify `mugli/Avro-Keyboard` (`upstream`) at `6766d27`.
- [x] Create development branch `feature/avro-x-modernization`.
- [x] Map all 6 Delphi projects in `WholeProject.groupproj`, units, forms, resources, and `ProjectDefines.inc`.
- [x] Audit Windows 11 speech packs (`System.Speech`, `OneCore`, `WinRT SpeechRecognizer`).
- [x] Author `REPOSITORY_AUDIT.md` and `FEATURE_COMPATIBILITY_MATRIX.md`.
- [ ] **BLOCKER:** Install Delphi 12 Community Edition (or RAD Studio 12) and run baseline `WholeProject.groupproj` build (`Win32` & `Win64`, Standard & Portable) to pass **Gate 1**.

## Phase 1 — Architecture & Design (COMPLETE)
- [x] Define component ownership, layered architecture, and Win64 safety fixes (`ARCHITECTURE.md`).
- [x] Define Fluent/Liquid Glass design tokens & theme engine contract.
- [x] Define `ISpeechRecognitionProvider`, audio capture, normalization, and text insertion contracts.
- [x] Author `IMPLEMENTATION_PLAN.md` and `AGENT_TASKS.md`.

## Phase 2 — UI Foundation & Win64 Safety Fixes
1. Fix Win64 type safety bugs in `KeyboardHook.pas`, `uForm1.pas`, `uCommandLineFunctions.pas`, and Unicode byte-count bug in `u_VirtualFontInstall.pas`.
2. Build shared UI foundation units: `uDesignTokens.pas`, `uAvroTheme.pas`, `uGlassBackdrop.pas`, `uAvroXConfig.pas` (extending `uRegistrySettings.pas`).
3. Build `ufrmAvroXMain.pas` shell (custom DWM titlebar, left navigation rail, page container, Adaptive/Light/Dark/Liquid Glass theme switching, graceful fallback).
4. **Gate 2 Check:** Compile Win32/Win64; verify shell renders on Windows 10/11, theme switch works live, transparency fallback works, and existing keyboard hook typing still works unchanged.

## Phase 3 — Existing Feature Integration
1. Connect Dashboard & Typing pages to `AvroMainForm1` / `KeyLayout` / `uRegistrySettings` (Phonetic modes, AutoCorrect, Fixed Layouts, Modern/Old styles, Output encoding, Hotkeys).
2. Connect Keyboard Layouts page to `KeyboardLayoutLoader` (`uLayoutViewer`, `Layout Editor.exe`, `.avrolayout` install).
3. Connect Tools & About pages (`AvroMouse`, `Avro Spell Checker.exe`, `Skin Designer.exe`, `Unicode to Bijoy.exe`, `UpdateCheck`, bundled PDFs/HTML).
4. Apply `uAvroTheme` consistently to secondary forms (`ufrmOptions`, `ufrmAbout`, `ufrmAutoCorrect`, `ufrmPrevW`, `uLayoutViewer`, `ufrmAvroMouse`, `Unicode_to_Bijoy`, `Avro_Spell_Checker`) without altering typing behavior.
5. **Gate 3A Check:** Regression test every existing feature (phonetic, fixed layouts, spell checker, hotkeys, tray, TopBar, portable mode).

## Phase 4 — Voice Typing Engine & Floating UI
1. Implement `uVoiceInterfaces.pas`, `uAudioCapture.pas` (WASAPI/`waveIn` + device list + level meter + safe teardown), and `uCredentialStore.pas` (Windows DPAPI).
2. Implement providers:
   - `uVoiceProviderWhisperAPI.pas` (OpenAI-compatible / Groq Whisper HTTPS multipart upload — verified `bn`, `en`, and mixed `bn+en` support).
   - `uVoiceProviderGoogleCloud.pas` (Google Cloud STT REST/v2 with explicit `bn-BD` and `en-US` support).
   - `uVoiceProviderWindowsNative.pas` (Windows SAPI/WinRT `en-US` local fallback, strictly reporting Bengali unsupported).
3. Implement `uVoiceNormalizer.pas` and `uVoiceTextInserter.pas` (`SendInput` Unicode + safe clipboard fallback).
4. Implement `ufrmVoicePanel.pas` (compact floating pill & expanded states: Idle, Listening, Processing, Success, Error) + Voice page in `ufrmAvroXMain`.
5. **Gate 3B Check:** Live microphone tests across Bangla (`bn-BD`), English (`en-US`), mixed speech, long speech, network loss, mic unplug, and insertion in Notepad, Word, Edge/Chrome, VS Code.

## Phase 5 — Settings, Accessibility & Polish
1. Unify all settings in `ufrmAvroXMain` Settings/Appearance/Typing/Voice/Advanced pages; add Config Backup/Export/Import & Reset to Defaults.
2. Add keyboard focus traversal, screen-reader accessible names, high-contrast support, and reduced-motion compliance.
3. Implement Custom Dictionary editor (replacing pre-existing `"not yet implemented"` stub in `ufrmOptions.pas` if in scope, or cleanly linking `uCustomDictionary`).

## Phase 6 — Performance & Security Hardening
1. Profile startup time, idle RAM/CPU, typing hook latency during active voice capture, and check for GDI/audio handle leaks.
2. Security audit: verify DPAPI encryption, zero raw audio persistence, TLS verification, no hardcoded keys, safe `ShellExecute` / XML handling.

## Phase 7 — QA, Standard & Portable Packaging, Final Release
1. Execute full regression checklist across Standard and `{$Define PortableOn}` builds (Win32 & Win64).
2. Update `build-ce.bat`, `.dproj` version metadata (Avro X branding + OmicronLab MPL 2.0 attribution), and `Readme.md`.
3. Produce release notes and `FINAL_REPORT.md` (**Gate 5**).
