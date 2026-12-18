# Avro X

**Bangla Typing, Reimagined.**

Modernized native Windows Desktop evolution of [mugli/Avro-Keyboard](https://github.com/mugli/Avro-Keyboard) (MPL 2.0), developed by [Mahatab Hossen Sudip](https://github.com/SudipMHX) ([Portfolio](https://sudipmhx.vercel.app)).

- **Native Windows 10/11 Fluent UI**: Windows 11 DWM Mica, Mica Alt, Acrylic backdrops, rounded corners, and 9 customizable themes (`Adaptive`, `Light`, `Dark`, `Mica`, `Acrylic`, `Glassmorphism`, `Aurora Gradient`, `Ocean Gradient`, `Custom Theme`).
- **Voice Typing (Bangla `bn-BD` & English `en-US`)**: Provider-abstracted pipeline supporting Browser Speech Recognition (primary, free), Windows SAPI (offline `en-US` secondary), and optional user-configured `whisper.cpp` (offline fallback).
- **100% Engine Preservation**: Original Avro Phonetic, fixed keyboard layouts, Unicode/ANSI (Bijoy) output, Spell Checker, Layout Editor, and Standard/Portable builds remain intact.

Original upstream: [https://www.omicronlab.com](https://www.omicronlab.com "OmicronLab") / [https://github.com/mugli/Avro-Keyboard](https://github.com/mugli/Avro-Keyboard)

## Required Delphi Version

Tested with **Delphi 12 / 13.1 Florence Community Edition** (Win64 Release).

The Community Edition can be downloaded from Embarcadero:
https://www.embarcadero.com/products/delphi/starter/free-download

## Development/Contributing

- Please use project specific code formatting profile

  - Go to `Tools > Options > Language > Formatter` in Delphi IDE
  - Load `Formatter_Profile.config` from the root of this project
  - Please make sure to format the sources using this profile before creating a PR

- Debug logs can be viewed using [DebugView](https://learn.microsoft.com/en-us/sysinternals/downloads/debugview) when `{$Define DebugLog}` compiler directive is set in the `ProjectDefines.inc` file from the root of this project.

## Building Standard and Portable editions

### Compiler Directives

Open `ProjectDefines.inc` file in the root folder of the source.

For building portable edition, add the following line in this file and compile:

    {$Define PortableOn}

For building standard edition, remove the above line from the
file or make it a comment like the following and then compile:

    {.$Define PortableOn}

or,

    //{$Define PortableOn}

### Building Projects

Delphi community edition doesn't come with command line compiler. In order to build projects:

- Run `build-ce.bat`
- Open `WholeProject.groupproj` in Delphi IDE and run `Build All` from the project group
- Built and renamed files will be under `build` directory

## Notable contributions

- [@JayedAhsan](https://github.com/JayedAhsan) (PR [#32](https://github.com/mugli/Avro-Keyboard/pull/32)) - 3rd party dependencies are no longer necessary to compile the source, can be compiled with the latest free Community Edition of Delphi, and perf improvements.

## License

Avro Keyboard is licensed under **MOZILLA PUBLIC LICENSE Version 2.0**. You should receive a copy of the license in LICENSE.txt file with both binaries and source. An online version of the license can be found at: [https://www.mozilla.org/en-US/MPL/2.0/](https://www.mozilla.org/en-US/MPL/2.0/ "https://www.mozilla.org/en-US/MPL/2.0/")
