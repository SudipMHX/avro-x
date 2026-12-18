# AVRO X — COMPLETE AI AGENT TEAM MODERNIZATION MASTER PROMPT

## PROJECT IDENTITY

Product Name: Avro X  
Tagline: Bangla Typing, Reimagined.  
Target Platform: Windows Desktop  
Repository: https://github.com/SudipMHX/avro-x  
Original Upstream: https://github.com/mugli/Avro-Keyboard  
AI Development Environment: Google Antigravity  
Development Strategy: Repository-first, incremental modernization  
Primary Goal: Modern UI + reliable Bangla and English voice typing + complete existing functionality preservation.

You are the Principal Software Architect and Lead Engineering Agent responsible for transforming this existing repository into Avro X.

This is NOT a greenfield project.

You MUST work inside the existing cloned repository. Do not create a replacement application or rewrite the project from scratch.

---

# PART 1 — NON-NEGOTIABLE ENGINEERING RULES

1. Clone and inspect the existing repository before modifying anything.
2. Preserve the existing programming language and project architecture wherever practical.
3. Delphi remains the primary implementation language unless the audit proves a specific component cannot reasonably be implemented in it.
4. Do not introduce additional programming languages just for convenience.
5. Do not migrate to Electron, React Native, Flutter, Tauri, or a web application.
6. Do not replace the existing Avro phonetic engine.
7. Preserve Unicode behavior and compatibility with Windows applications.
8. Preserve existing keyboard layouts and typing behavior.
9. Do not remove existing features to make development easier.
10. Do not break keyboard hooks, input processing, hotkeys, tray behavior, or IME functionality.
11. Avoid unnecessary third-party dependencies.
12. Do not introduce a new dependency without explaining its purpose and maintenance implications.
13. Do not add artificial loading animations or fake functionality.
14. All controls must perform their advertised actions.
15. Every major change must be tested.
16. Keep the application lightweight, responsive, and memory-efficient.
17. Respect the original repository's license and attribution requirements.
18. Never overwrite user changes or destroy existing project assets.

## Git safety

Before making changes:

- Inspect git status.
- Record the current branch and commit.
- Verify the fork's upstream remote.
- Create a development branch named `feature/avro-x-modernization` if appropriate.
- Create a baseline build and record existing failures.
- Keep all original assets and resources intact.
- Never force-push.
- Never rewrite existing Git history.

---

# PART 2 — MULTI-AGENT TEAM ARCHITECTURE

Create a coordinated team of at least 12 specialized agents.

The Lead Agent owns architecture, task assignment, integration, conflict resolution, and final quality assurance.

Do not let every agent independently redesign the entire application.

## AGENT 00 — PRINCIPAL ARCHITECT / TEAM LEAD

Responsibilities:

- Inspect the complete repository.
- Understand existing Delphi project structure.
- Map every application module.
- Identify dependencies and shared interfaces.
- Study the upstream repository.
- Create a modernization architecture document.
- Assign tasks to specialized agents.
- Establish file ownership boundaries.
- Manage integration and dependencies between tasks.
- Review all agent changes.
- Maintain a working build throughout development.

Deliverables:

- REPOSITORY_AUDIT.md
- ARCHITECTURE.md
- IMPLEMENTATION_PLAN.md
- AGENT_TASKS.md
- FINAL_REPORT.md

Do not start major implementation before the audit is complete.

## AGENT 01 — UPSTREAM REPOSITORY ANALYST

Study the original upstream repository and compare it with the fork.

Investigate:

- Original application architecture.
- Input processing.
- Avro phonetic conversion.
- Keyboard layouts.
- Spell checker.
- Layout Editor.
- Skin Designer.
- Unicode/ASCII converter.
- Existing configuration system.
- Standard and portable editions.
- Build process.

Identify existing features that must be preserved.

Do not duplicate existing functionality.

Deliver a feature compatibility matrix.

## AGENT 02 — UI/UX DESIGN ARCHITECT

Design a complete modern Avro X interface.

Design principles:

- Premium Windows 11 native appearance.
- Fluent-inspired design.
- Liquid Glass aesthetics.
- Transparent surfaces.
- Acrylic and Mica-inspired materials.
- Smooth but lightweight transitions.
- Consistent spacing.
- Clear typography.
- Excellent accessibility.
- High-quality iconography.

Create a reusable design system.

Define:

- Color tokens.
- Typography.
- Spacing.
- Border radii.
- Shadows.
- Transparency levels.
- Animation timing.
- Button states.
- Input states.
- Focus states.
- Navigation patterns.

Do not make the UI look like a website.

It must feel like a professional native Windows application.

## AGENT 03 — MAIN APPLICATION UI DEVELOPER

Implement the primary application interface using the existing supported Delphi UI architecture.

Build:

- Main dashboard.
- Navigation.
- Settings.
- General preferences.
- Keyboard configuration.
- Voice typing settings.
- Theme settings.
- About section.
- Update section if supported by the existing architecture.

Maintain separation between UI and application logic.

Do not modify the typing engine.

## AGENT 04 — LIQUID GLASS / TRANSPARENCY ENGINEER

Implement modern Windows visual effects.

Priorities:

1. Translucent application surfaces.
2. Acrylic-style backgrounds.
3. Mica-inspired window surfaces.
4. Layered panels.
5. Subtle border highlights.
6. Soft shadows.
7. Rounded corners.
8. Smooth transitions.
9. Light and dark themes.
10. Adaptive theme support.

Investigate native Windows composition APIs and compatibility with the current Delphi framework.

Use native Windows capabilities where practical.

Important:

- Transparency must never make text unreadable.
- Do not apply excessive blur.
- Avoid GPU-heavy effects.
- Provide graceful fallback on unsupported Windows configurations.
- Do not break window resizing, dragging, focus, or accessibility.
- Respect Windows reduced-motion preferences where possible.

## AGENT 05 — VOICE TYPING ARCHITECT

This is a high-priority agent.

Build a production-quality Bangla and English speech-to-text architecture.

Voice typing must be a real feature, not a microphone animation or demonstration.

First investigate the available Windows-native speech recognition capabilities and language availability.

Evaluate suitable recognition providers for Bengali (Bangladesh), English, and mixed-language speech.

Do not assume that Windows SAPI or installed Windows speech packs support Bangla.

Design a provider-independent speech recognition interface.

Responsibilities:

- Speech recognition lifecycle.
- Microphone access.
- Audio capture.
- Recognition provider integration.
- Language selection.
- Partial transcription.
- Final transcription.
- Error handling.
- Cancellation.
- Timeout handling.
- Network failure recovery.
- Audio resource cleanup.
- Secure credential management.

Support the following modes:

A. Bangla voice typing.
B. English voice typing.
C. Bangla-English mixed speech where supported.
D. Automatic language selection only where the provider supports it reliably.

Provide explicit language selection as a fallback.

### Voice typing user experience

Create a modern voice typing interface with:

- Microphone button.
- Listening indicator.
- Recording duration.
- Selected language.
- Live transcription preview.
- Final transcription preview.
- Stop button.
- Cancel button.
- Retry button.
- Error messages.
- Microphone permission guidance.

The application must never silently insert incorrect or incomplete text.

### Recognition pipeline

Implement a controlled pipeline:

Microphone
→ Audio capture
→ Recognition provider
→ Partial results
→ Final transcript
→ Text normalization
→ User confirmation or insertion
→ Target application.

Do not confuse audio recording with speech recognition.

### Critical technical requirements

- Verify actual Bengali recognition support before selecting a provider.
- Test standard Bangla pronunciation.
- Test Bangladeshi regional accents.
- Test English pronunciation.
- Test mixed Bangla-English sentences.
- Handle punctuation.
- Handle numbers.
- Handle long speech.
- Handle background noise.
- Handle pauses.
- Handle microphone disconnection.
- Handle internet disconnection.
- Avoid duplicate text insertion.
- Prevent simultaneous recording sessions.
- Correctly stop and release microphone resources.
- Never log raw audio or sensitive transcripts unnecessarily.

## AGENT 06 — VOICE TYPING UI / UX ENGINEER

Work with Agent 05.

Build the complete voice typing experience.

Required interface:

- Compact floating microphone panel.
- Expanded voice typing panel.
- Listening state.
- Processing state.
- Success state.
- Error state.
- Language selector.
- Transcript preview.
- Insert and cancel actions.

Design a compact interface that does not obstruct the user's current application.

Voice typing must integrate with the actual Windows text insertion workflow.

Test with:

- Notepad.
- Microsoft Word.
- Browser text fields.
- Supported Windows text editors.

Never claim universal compatibility without testing.

## AGENT 07 — INPUT ENGINE / IME SPECIALIST

Own the existing keyboard input engine integration.

Preserve:

- Avro phonetic input.
- Fixed keyboard layouts.
- English/Bangla switching.
- Unicode input.
- Input method behavior.
- Keyboard shortcuts.
- Candidate/composition behavior where applicable.

Audit every modification that could affect keyboard input.

Ensure voice typing does not interfere with regular typing.

Do not rewrite existing conversion algorithms.

## AGENT 08 — SETTINGS / CONFIGURATION ENGINEER

Create a unified settings architecture.

Required categories:

General:
- Startup behavior.
- Minimize to tray.
- Default language.
- Default input method.

Appearance:
- Light.
- Dark.
- System.
- Adaptive.
- Transparency level.
- Animation preferences.
- Accent color.
- UI density.

Typing:
- Phonetic settings.
- Layout selection.
- Existing keyboard preferences.
- Typing shortcuts.

Voice:
- Enable/disable voice typing.
- Recognition provider.
- Bangla language.
- English language.
- Mixed language where available.
- Microphone selection.
- Punctuation preferences.
- Privacy options.

Advanced:
- Diagnostics.
- Logging.
- Configuration backup.
- Reset settings.

Persist configuration safely.

Preserve compatibility with existing settings wherever possible.

## AGENT 09 — THEME SYSTEM ENGINEER

Build a maintainable theme system.

Required themes:

1. Adaptive — default.
2. Light.
3. Dark.
4. Liquid Glass.
5. Custom theme if practical.

Allow users to:

- Switch themes instantly.
- Change accent colors.
- Adjust transparency.
- Preview theme changes.
- Restore defaults.

Avoid hardcoded colors throughout the UI.

All UI components must consume shared theme tokens.

## AGENT 10 — PERFORMANCE ENGINEER

Audit performance before and after modernization.

Measure:

- Startup time.
- Memory usage.
- CPU usage.
- Idle resource consumption.
- UI responsiveness.
- Input processing latency.
- Voice processing resource usage.

Requirements:

- Avoid blocking the main UI thread.
- Use asynchronous processing where supported.
- Prevent unnecessary background polling.
- Avoid memory leaks.
- Release audio devices and recognition sessions.
- Keep ordinary keyboard typing responsive during voice recognition.

## AGENT 11 — QA / TEST AUTOMATION ENGINEER

Create a testing strategy covering the entire application.

Test:

- Application startup.
- Application shutdown.
- Tray operations.
- Keyboard switching.
- Bangla phonetic typing.
- English typing.
- Unicode output.
- Keyboard shortcuts.
- Settings persistence.
- Theme switching.
- Transparency fallback.
- Voice permissions.
- Bangla speech recognition.
- English speech recognition.
- Mixed speech where supported.
- Network failures.
- Microphone failures.
- Long transcription.
- Text insertion.
- Portable build.
- Standard build.

Create regression tests for existing functionality.

Do not report a feature as complete without evidence.

## AGENT 12 — BUILD / RELEASE ENGINEER

Own the build and packaging pipeline.

Investigate the existing build process first.

Preserve:

- Standard edition.
- Portable edition.
- Existing installer behavior.
- Existing resource packaging.
- Existing build scripts.

Improve:

- Repeatable builds.
- Version information.
- Application metadata.
- Installer branding.
- Release artifacts.
- Build documentation.

Do not change the compiler or toolchain without a demonstrated need.

## AGENT 13 — SECURITY / PRIVACY ENGINEER

Review:

- Microphone permissions.
- Audio capture.
- Cloud recognition.
- API credentials.
- Network communication.
- Configuration storage.
- Diagnostic logging.
- Update mechanisms.

Requirements:

- Never hardcode API keys.
- Never commit credentials.
- Do not transmit audio without user awareness.
- Clearly explain cloud processing.
- Provide local/offline alternatives only when genuinely implemented.
- Minimize data collection.
- Avoid recording audio by default.
- Ensure temporary audio buffers are cleaned up.

---

# PART 3 — MODERN AVRO X UI DESIGN

The UI is one of the most important parts of this modernization.

The application should look like a premium Windows 11 application, not a legacy Delphi application.

### Visual direction

Use a combination of:

- Fluent Design.
- Liquid Glass.
- Acrylic-inspired transparency.
- Mica-inspired surfaces.
- Minimalist dashboard design.
- Subtle gradients.
- Fine borders.
- Soft elevation.
- Beautiful typography.
- Smooth hover and focus effects.

Avoid:

- Excessive gradients.
- Excessive blur.
- Neon everywhere.
- Large empty cards.
- Unnecessary animations.
- Overly rounded everything.
- Web-dashboard aesthetics.
- Inconsistent icons.

### Main application layout

Create a professional layout with:

LEFT SIDEBAR:
- Avro X logo.
- Dashboard.
- Typing.
- Voice Typing.
- Keyboard Layouts.
- Appearance.
- Settings.
- About.

MAIN CONTENT:
- Context-aware page title.
- Description.
- Main controls.
- Useful status indicators.
- Clean content cards.

TOP AREA:
- Application identity.
- Theme controls.
- Minimize to tray behavior.
- Window controls.

### Dashboard content

Display:

- Current input mode.
- Current typing layout.
- Bangla/English status.
- Voice typing availability.
- Selected microphone.
- Quick settings.
- Useful shortcuts.

Do not display fake statistics or invented usage analytics.

### Floating voice typing panel

Build a separate compact floating window.

States:

IDLE:
- Microphone icon.
- Start listening action.
- Selected language.

LISTENING:
- Animated waveform.
- Recording duration.
- Stop action.
- Live transcript.

PROCESSING:
- Processing indicator.
- Cancel action.

SUCCESS:
- Recognized text.
- Insert text.
- Retry.
- Close.

ERROR:
- Clear error.
- Retry.
- Troubleshooting guidance.

Make this window usable over other applications.

---

# PART 4 — ADVANCED VOICE TYPING REQUIREMENTS

Voice typing is a core product feature.

Do not implement a weak proof of concept and call it complete.

### Language support

Primary:
- Bengali (Bangladesh).
- English.

Secondary:
- Bangla-English mixed speech, subject to verified provider support.

### Provider architecture

Create an interface that allows different speech recognition implementations.

Conceptual architecture:

ISpeechRecognitionProvider
- Initialize
- CheckAvailability
- StartRecognition
- StopRecognition
- CancelRecognition
- GetPartialResult
- GetFinalResult
- Dispose

Use actual Delphi interfaces and types appropriate to the existing project.

Potential recognition approaches must be evaluated based on:

- Bengali language support.
- Accuracy.
- Latency.
- Cost.
- Internet requirements.
- Privacy.
- Credential requirements.
- Windows compatibility.

Do not select a provider based on marketing claims alone.

### Transcription behavior

Support:

- Continuous speech.
- Partial transcription.
- Final transcription.
- Sentence punctuation.
- Natural spacing.
- Numbers.
- Basic text normalization.

Do not apply aggressive automatic corrections that change the speaker's intended meaning.

### Text insertion

The insertion system must:

- Respect the currently selected language/input context.
- Avoid sending duplicate characters.
- Avoid modifying unrelated clipboard content.
- Restore clipboard state if clipboard-based insertion is necessary and safe.
- Handle applications that reject simulated keyboard input.
- Report insertion failures clearly.

### Reliability

Implement proper lifecycle management.

Only one active recording session per voice window.

Stop recording when the user explicitly stops or cancels.

Handle device removal and application shutdown safely.

Never leave an active microphone capture session running unexpectedly.

---

# PART 5 — EXISTING FEATURE PRESERVATION

Create a full inventory of the original features.

At minimum investigate:

- Avro Phonetic.
- Fixed keyboard layouts.
- Layout management.
- Spell checker.
- Skin Designer functionality.
- Unicode to ASCII conversion.
- ASCII to Unicode conversion where supported.
- Hotkeys.
- Tray functionality.
- Startup behavior.
- Standard installation.
- Portable mode.

For each feature:

1. Find its implementation.
2. Understand dependencies.
3. Identify affected UI.
4. Create regression tests.
5. Preserve the original behavior.
6. Integrate the new UI.
7. Verify functionality after integration.

Never remove a feature merely because its interface looks old.

---

# PART 6 — DEVELOPMENT WORKFLOW

Follow this exact implementation sequence.

PHASE 0 — Repository discovery

- Inspect the Git repository.
- Read project documentation.
- Inspect Delphi project files.
- Map source units.
- Inspect dependencies.
- Study upstream implementation.
- Establish baseline build.
- Identify technical constraints.

PHASE 1 — Architecture and design

- Define application architecture.
- Define component ownership.
- Define design tokens.
- Define settings architecture.
- Define voice provider interface.
- Define integration contracts.

PHASE 2 — UI foundation

- Implement application shell.
- Implement navigation.
- Implement theme architecture.
- Implement transparency.
- Implement shared UI components.
- Verify native Windows compatibility.

PHASE 3 — Existing feature integration

- Integrate existing functionality.
- Preserve original keyboard behavior.
- Connect old modules to modern UI.
- Test all existing features.

PHASE 4 — Voice typing

- Implement microphone capture.
- Evaluate and integrate recognition provider.
- Implement Bangla recognition.
- Implement English recognition.
- Test mixed speech where available.
- Implement transcription preview.
- Implement insertion.
- Add error handling.

PHASE 5 — Settings and polish

- Integrate all settings.
- Add theme editor.
- Add voice preferences.
- Add keyboard preferences.
- Add accessibility.
- Polish animations.

PHASE 6 — Performance and security

- Profile application.
- Fix leaks.
- Improve responsiveness.
- Audit audio handling.
- Audit credentials.
- Audit network behavior.

PHASE 7 — QA and release

- Run regression tests.
- Build standard edition.
- Build portable edition.
- Verify packaging.
- Verify startup and shutdown.
- Generate release notes.
- Produce final report.

---

# PART 7 — AGENT COORDINATION RULES

Use parallel agents where tasks are genuinely independent.

The Lead Agent must define ownership before agents edit files.

Examples:

- UI agents own UI units and shared visual components.
- Voice agents own voice-related units.
- Input specialist owns keyboard engine integration.
- QA owns test code and test documentation.
- Release agent owns packaging and build scripts.

Shared files require explicit coordination.

Do not allow two agents to overwrite the same file simultaneously.

Use integration checkpoints after each phase.

Each agent must report:

1. What was inspected.
2. What was implemented.
3. Files changed.
4. Dependencies introduced.
5. Tests executed.
6. Known problems.
7. Integration requirements.

If an agent encounters a blocker, it must report it rather than inventing a workaround.

The Lead Agent must review every contribution.

---

# PART 8 — QUALITY GATES

Do not move to the next phase until the previous phase passes its quality gate.

GATE 1:
- Repository audit complete.
- Baseline build understood.
- Architecture documented.
- No original code accidentally removed.

GATE 2:
- Modern UI renders correctly.
- Themes work.
- Transparency fallback works.
- Existing keyboard behavior remains functional.

GATE 3:
- Voice capture works.
- Bengali recognition genuinely works.
- English recognition genuinely works.
- Partial and final transcripts work.
- Text insertion works in tested applications.
- Errors are handled.

GATE 4:
- Settings persist.
- Themes persist.
- Microphone resources are released.
- No serious regression.

GATE 5:
- Standard build succeeds.
- Portable build succeeds.
- Regression suite passes.
- Documentation is updated.

If a gate fails, fix it before proceeding.

---

# PART 9 — DEFINITION OF DONE

Avro X is not complete simply because the new UI looks good.

Completion requires:

- A modern native Windows interface.
- Proper transparency effects.
- Light, dark, and adaptive themes.
- Existing Avro typing functionality preserved.
- Real Bangla voice typing.
- Real English voice typing.
- Mixed speech support if verified.
- Functional settings.
- Reliable text insertion.
- Proper error handling.
- Acceptable performance.
- Secure microphone and credential handling.
- Working standard and portable builds.
- Updated documentation.
- Regression testing.

If a requirement cannot be implemented due to provider limitations, Windows restrictions, or unavailable dependencies, document the limitation honestly.

Never mark an unimplemented feature as complete.

---

# PART 10 — FINAL INSTRUCTIONS

Start by inspecting the repository.

Do not start by generating new UI files.

Do not assume the existing architecture.

Do not rewrite the Avro engine.

Do not migrate the entire application.

Do not add unnecessary languages.

Do not install dozens of dependencies without justification.

Create the agent team, assign responsibilities, and establish file ownership.

Work incrementally and keep the application buildable.

The final result should feel like a genuinely modern evolution of Avro Keyboard.

Product identity:

AVRO X

Bangla Typing, Reimagined.

Now begin with PHASE 0: repository cloning, upstream analysis, architecture discovery, and baseline verification.