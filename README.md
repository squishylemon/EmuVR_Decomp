# EmuVR_Decomp

Decompiled EmuVR Beta v1.0.13 and its Game Scanner, in one Visual Studio solution.
EmuVR belongs to its developers (https://www.emuvr.net). Keep this repository private.

## Projects

Open `EmuVR_Decomp.sln`.

| Project | Source | Output |
| --- | --- | --- |
| `EmuVR` | C# scripts in `Game/Assets/Scripts/Assembly-CSharp` | `EmuVR/bin/<config>/Assembly-CSharp.dll` |
| `GameScanner` | `GameScanner/GameScanner.ahk` and `GameScanner/resources` | `GameScanner/bin/<config>/Game Scanner.exe` |

`Game/` is the full Unity project (scenes, models, textures, audio). Open it with Unity **2018.4.36f1**.

## Building

You need an EmuVR install. It supplies the reference DLLs and the scanner's AutoHotkey runtime.
The default path is `C:\Games\EMUVR`; change `EmuVRDir` in `Directory.Build.props` if yours differs.

Builds only write to `bin/`. They never change the EmuVR install.

## Notes

- **Game Scanner is AutoHotkey 1.1, not .NET.** Its script was embedded in the exe and is complete, apart from
  comments and indentation, which the AutoHotkey compiler strips. The indentation here was regenerated.
- **Shaders are placeholders.** AssetRipper exports dummy shaders, so materials will not look right in Unity.
- **Third-party libraries** (Mirror, Dissonance, Obi and others) are kept as DLLs in `Game/Assets/Plugins`.
- The first commit is the raw AssetRipper 2.0.0 export. Later commits show every manual fix.
