# AVRO X — Repository Audit (Phase 0)

**Date:** 2026-12-18  
**Branch:** `feature/avro-x-modernization` (branched from `master` at `6766d27fd2c7b41d0ce77fe872f90d2f6348c3b1`)  
**Origin Remote:** `https://github.com/SudipMHX/avro-x.git` (`master` @ `6766d27`)  
**Upstream Remote:** `https://github.com/mugli/Avro-Keyboard.git` (`master` @ `6766d27`)  
**License:** Mozilla Public License 2.0 (`LICENSE.txt`)  
**Audit Owner:** Agent 00 (Principal Architect) & Agent 01 (Upstream Repository Analyst)

---

## 1. Git & Upstream Comparison

- `origin/master` and `upstream/master` are **identical** (`git diff --stat master upstream/master` is empty, both at `6766d27` — `"bump build version"`).
- `upstream` also contains two non-master branches observed via `git fetch upstream`:
  - `upstream/assets` (`92c7eb4` — `"Add new font files for Kalpurush and Siyam Rupali, some fixes are pending"`).
  - `upstream/mouse-glyph-svg-with-paths` (`a90a567` / `c392621` — experimental Skia4Delphi `TSkSVGDOM` rendering for `ufrmAvroMouse` with `Skia.Package.RTL` and `sk4d.dll`).
- `PROJECT.md` (the Avro X master prompt) is present in the working directory as an untracked file and has been preserved untouched.

---

## 2. Project & Toolchain Structure

The solution is organized around `WholeProject.groupproj` (`ProjectVersion 20.1`, targeting **Embarcadero Delphi 12 Community Edition / RAD Studio 12** VCL, `TargetedPlatforms=3` for `Win32` and `Win64`, defaulting to `Win64`):

| Project File | Type | Output Binary (via `build-ce.bat`) | Purpose |
| --- | --- | --- | --- |
| `Keyboard and Spell checker\Avro_Keyboard.dproj` | VCL GUI App | `Avro Keyboard.exe` | Main typing engine, TopBar, tray host, hooks, options, preview window, layout viewer, Avro Mouse, AutoCorrect |
| `Keyboard and Spell checker\SpellChecker\AvroSpell.dproj` | VCL DLL (`SpellCheckerDll`) | `AvroSpell.dll` | Bangla spell-checking engine exporting 11 `stdcall` functions |
| `Keyboard and Spell checker\SpellChecker\Avro_Spell_Checker.dproj` | VCL GUI App (`SpellChecker`) | `Avro Spell Checker.exe` | Standalone Bangla pad / spell-checker editor |
| `Layout Editor\LayoutEditor.dproj` | VCL GUI App | `Layout Editor.exe` | Visual `.avrolayout` XML editor |
| `Skin Designer\SkinDesigner.dproj` | VCL GUI App | `Skin Designer.exe` | Wizard to design and export `.avroskin` XML packages |
| `Unicode to ascii converter\Unicode_to_Bijoy.dproj` | VCL GUI App | `Unicode to Bijoy.exe` | Standalone Unicode-to-Bijoy ANSI text converter |

### Compiler Directives (`ProjectDefines.inc`)

```pascal
{$Define BetaVersion}
{.$Define PortableOn}
{$Define DebugLog}
```

- **Standard Edition:** `PortableOn` commented out. Reads/writes configuration under `HKCU\Software\OmicronLab\*` and data under `%ProgramData%\Avro Keyboard\` (`GetCommonApplicationData + 'Avro Keyboard\'`).
- **Portable Edition:** `{$Define PortableOn}` enabled. Uses `Settings.xml` in `ExtractFilePath(Application.ExeName)` (or DLL folder) and installs virtual font `Virtual Font\Siyamrupali.ttf` at runtime.

---

## 3. Baseline Build & Environment Verification (GATE 1 Findings)

### Installed Toolchain Check (Observed on Windows 11 Build `10.0.26300.0`)

- **Delphi / RAD Studio:** **NOT INSTALLED** (`dcc32.exe`, `dcc64.exe`, `bds.exe`, Embarcadero/CodeGear/Borland registry entries, and `$(BDS)\Bin\CodeGear.Group.Targets` are all absent).
- **Lazarus / FreePascal:** **NOT INSTALLED** (`fpc.exe`, `lazbuild.exe` absent).
- **Inno Setup:** **NOT INSTALLED** (`iscc.exe` absent; no `.iss` installer script exists in the repository—only `assets/images/installer-wizard-*.bmp` and `build-ce.bat`).
- **Installed Compilers/Runtimes Present:** `.NET SDK` (`dotnet.exe`), `llvm-mingw` (`clang`/`gcc`), `Cargo` (Rust), `Python` (3.12/3.14), `Node.js`, `Git`.
- **Build Mechanism (`Readme.md` & `build-ce.bat`):** Delphi 12 Community Edition does not include a command-line compiler (`dcc32`/`dcc64`); `build-ce.bat` clears `build\`, waits for the user to manually run `Build All` inside Delphi IDE on `WholeProject.groupproj`, and renames the outputs.

> **GATE 1 BLOCKER:** A baseline binary build of the Delphi projects cannot be compiled or executed in the current environment until **Delphi 12 Community Edition (or RAD Studio 12 with `dcc32`/`dcc64` & VCL/FireDAC)** is installed.

---

## 4. Source Unit & Dependency Map

### 4.1 Dependencies

All third-party Delphi dependencies were removed in upstream PR #32. The codebase relies exclusively on built-in **Delphi 12 RTL/VCL/FireDAC** units and Win32 APIs:
- **VCL & Styles:** `Vcl.Forms`, `Vcl.Themes`, `Vcl.Styles` (`Windows10.vsf`, `Windows10Dark.vsf`), `Vcl.AppEvnts`, `Vcl.ExtCtrls`, `Vcl.ComCtrls`, `Vcl.Imaging.jpeg`, `Vcl.Imaging.GIFImg`.
- **Data / Dictionary:** `FireDAC.Phys.SQLite`, `FireDAC.Phys.SQLiteWrapper.Stat`, `FireDAC.Comp.Client` reading `assets\Database.db3` (~5.46 MB) + `autodict.dct` (~42 KB).
- **XML & Encoding:** `Xml.XMLIntf`, `Xml.XMLDoc`, `Soap.EncdDecd`, `System.NetEncoding`, `System.RegularExpressions`.
- **Networking:** `System.Net.HttpClient`, `Winapi.WinInet` (`clsUpdateInfoDownloader.pas`).
- **Accessibility / Caret Tracking:** `OleAcc` (`IAccessible` MSAA + `GetGUIThreadInfo` in `ufrmPrevW.pas`).
- **Windows APIs:** `SetWindowsHookEx(WH_KEYBOARD_LL)` (`KeyboardHook.pas`), `SendInput` (`KeyboardFunctions.pas`), `WM_COPYDATA` (`uCommandLineFunctions.pas` / `uForm1.pas`), `CreateMutex` (`Avro_Keyboard.dpr`), `SHGetFolderPath` (`uFileFolderHandling.pas`), `TRegistry` (`WindowsDarkMode.pas`, `clsRegistry_XMLSetting.pas`).

### 4.2 Module Inventory (`Keyboard and Spell checker`)

- **Core Lifecycle & Tray / Window Controller:** `Forms\uForm1.pas` (`TAvroMainForm1` — hidden tool window, owns `Tray: TTrayIcon`, `WindowDict`, `KeyLayout`, `Updater`, `WindowCheck` timer, `IdleTimer`, `InternetCheck`, all popup menus, and `WM_COPYDATA` IPC).
- **Low-Level Hook & Key Injection:**
  - `Units\KeyboardHook.pas`: Installs `WH_KEYBOARD_LL`, filters `LLKHF_INJECTED` / `VK_PACKET` / ghost `144`, routes keydown/keyup to `AvroMainForm1.TransferKeyDown`/`TransferKeyUp`, handles global hotkeys (`ModeSwitchKey`, `ToggleOutputModeKey`, `SpellerLauncherKey` across `F1`–`F12` and `CTRL+SPACE`).
  - `Units\KeyboardFunctions.pas`: `SendInput` wrappers (`SendKey_Char` via `KEYEVENTF_UNICODE` + `VK_NONAME` buffering hack, `Backspace`), modifier key state helpers (`IsLogicalShift`, `IsTrueShift`, `IsAltGr`, etc.).
  - `Units\VirtualKeyCode.pas`: Virtual key constants.
- **Typing Engine (PRESERVE UNCHANGED):**
  - `Classes\clsLayout.pas`: Facade switching between `TAvroPhonetic`, `TGenericLayoutModern`, `TGenericLayoutOld`.
  - `Classes\clsAvroPhonetic.pas`, `Classes\clsE2BCharBased.pas`, `Classes\clsEnglishToBangla.pas`, `Classes\clsPhoneticRegExBuilder.pas`, `Units\uRegExPhoneticSearch.pas`, `Units\Phonetic_RegExp_Constants.pas`, `Units\Levenshtein.pas`, `Units\uSimilarSort.pas`, `Classes\clsAbbreviation.pas`, `Units\BanglaChars.pas`, `Units\uAutoCorrect.pas`.
  - `Classes\clsGenericLayoutModern.pas`, `Classes\clsGenericLayoutOld.pas`, `Units\KeyboardLayoutLoader.pas`.
  - `..\Unicode to ascii converter\clsUnicodeToBijoy2000.pas` (shared with `Unicode_to_Bijoy.dpr` for optional ANSI/Bijoy output).
- **Legacy UI Forms:**
  - `Forms\uTopBar.pas`: Skinned floating toolbar (`SkinLoader.pas`, 9 `TImage` buttons + 9 glow `TTimer`s + `TransparencyTimer`).
  - `Forms\ufrmPrevW.pas`: Phonetic candidate & caret-tracking preview window.
  - `Forms\ufrmOptions.pas`: Category-tree settings dialog (6 panels).
  - `Forms\ufrmAvroMouse.pas`: On-screen click-to-type Bangla keyboard.
  - `Forms\uLayoutViewer.pas`: Visual active-layout viewer with zoom & print.
  - `Forms\ufrmAutoCorrect.pas`, `Forms\ufrmConflict.pas`, `Forms\ufrmAbout.pas`, `Forms\ufrmAboutSkinLayout.pas`, `Forms\uFrmSplash.pas`, `Forms\ufrmUpdateNotify.pas`, `Forms\ufrmEncodingWarning.pas`.
- **Configuration & System:**
  - `Units\uRegistrySettings.pas`, `Classes\clsRegistry_XMLSetting.pas`, `Units\uFileFolderHandling.pas`, `Units\u_VirtualFontInstall.pas`, `Units\u_Admin.pas`, `Units\WindowsDarkMode.pas`, `Units\WindowsVersion.pas`, `Units\uWindowHandlers.pas`, `Units\uProcessHandler.pas`, `Units\uCmdLineHelper.pas`, `Units\uCommandLineFunctions.pas`, `Units\DebugLog.pas`.

---

## 5. Technical Constraints, Bugs & Gaps Discovered

1. **Win64 Pointer/Handle Truncation Bugs (Critical because `.dproj` defaults to `Win64`):**
   - `KeyboardHook.pas`: `TKBDLLHOOKSTRUCT.dwExtraInfo` is `Integer` (should be `ULONG_PTR`/`NativeUInt`), `HookRetVal` is `Integer` (should be `HHOOK`), `LowLevelKeyboardProc` returns `longword` (should be `LRESULT`/`NativeInt`), and `Ptr(lParam)` / `Integer(@...)` casts risk 64-bit truncation.
   - `uForm1.pas`: `KeyLayout_KeyboardModeChanged` declares `hforewnd: Integer` instead of `HWND`.
   - `uCommandLineFunctions.pas`: `SendCommand` passes `Integer(@copyDataStruct)` to `SendMessage(..., WM_COPYDATA, ...)` and sets `cbData := 1 + Length(cmd)` instead of `(1 + Length(cmd)) * SizeOf(Char)`.
2. **Legacy / Orphaned Files in Repo:**
   - `Keyboard and Spell checker\SpellChecker\uDBase.pas` references removed third-party libraries (`DISQLite3Database`, `JclAnsiStrings`, `cDictionaries`). Actual projects compile `..\Units\uDBase.pas` (FireDAC SQLite).
   - `Layout Editor\Classes\clsSkinLayoutConverter.pas` is an older duplicate; `LayoutEditor.dpr` actually uses `..\Keyboard and Spell checker\Classes\clsSkinLayoutConverter.pas`.
   - `Keyboard and Spell checker\Avro_Keyboard.rc` has a hardcoded developer path (`E:\Drive 1\...`) and old version `5.0.3.0` (superseded by `.dproj` `VerInfo_*`).
3. **Pre-Existing Incomplete Control:**
   - `ufrmOptions.pas` (`butEditCustomDictClick`) displays `"This feature is not yet implemented."`
4. **High-DPI & Visual Limitations:**
   - `uTopBar.pas` `WMDpiChanged` explicitly notes: *"Skin scaling doesn't work now."*
   - `WindowsDarkMode.pas` only toggles between `Windows10` and `Windows10 Dark` VCL styles on `ImmersiveColorSet` change; there is no Fluent/Mica/Acrylic DWM backdrop, no custom theme token layer, and no Windows 11 rounded-corner or modern navigation shell.
5. **Windows Native Speech Recognition Reality (Empirically Verified on Windows 11 Build 26300):**
   - `System.Speech.Recognition.SpeechRecognitionEngine.InstalledRecognizers()` reports **only** `MS-1033-80-DESK` (`en-US`).
   - `HKLM:\SOFTWARE\Microsoft\Speech_OneCore\Recognizers\Tokens` reports **only** `MS-1033-110-WINMO-DNN` (`en-US`).
   - `Windows.Media.SpeechRecognition.SpeechRecognizer.SupportedTopicLanguages` and `SupportedGrammarLanguages` report **only** `en-US`.
   - **Conclusion:** Windows built-in speech recognition does **not** support Bengali (`bn-BD` / `bn-IN`). Any claim of offline Windows-native Bangla recognition would be false; a real Bangla/English/mixed voice typing system requires a verified external/neural ASR provider behind `ISpeechRecognitionProvider`.
