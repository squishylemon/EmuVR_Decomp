# EmuVR_Decomp

Decompiled EmuVR Beta v1.0.13 and its Game Scanner, in one Visual Studio solution.
EmuVR belongs to its developers (https://www.emuvr.net). Keep this repository private.

## Branches

| Branch | Contents |
| --- | --- |
| `main` | The original decompile, for Unity 2018.4.36f1 |
| `unity6-upgrade` (this one) | The same project, changed to run on Unity **6000.6.8f1** |

## Projects

Open `EmuVR_Decomp.sln`.

| Project | Source | Output |
| --- | --- | --- |
| `EmuVR` | C# scripts in `Game/Assets/Scripts/Assembly-CSharp` | `EmuVR/bin/<config>/Assembly-CSharp.dll` |
| `GameScanner` | `GameScanner/GameScanner.ahk` and `GameScanner/resources` | `GameScanner/bin/<config>/Game Scanner.exe` |

`Game/` is the full Unity project (scenes, models, textures, audio). Open it with Unity **6000.6.8f1**.

## Running the game

- **In the editor:** open `Game/`, open `Assets/_Scenes/Main.unity` and press Play.
- **As a player:** menu **EmuVR > Build Windows Player**. The result is `Game/Build/EmuVR.exe`.
- **Check that it works:** menu **EmuVR > Run Smoke Test**. It plays the game, tries the main features and writes
  a report and screenshots to `Game/Logs/SmokeTest`.

The game looks for `RetroArch`, `Games`, `Custom` and `Saved Data` in its working folder: `Game/` in the editor,
`Game/Build/` for the player. To play games, copy `RetroArch`, `Games` and `Custom` there from an EmuVR install.
Git ignores these copies.

## VR

The game starts in VR when an OpenXR runtime (SteamVR, Meta Quest Link and others) has a headset ready, and in desktop
mode otherwise. Start `EmuVR.exe -vrmode none` to force desktop mode. Set the runtime you want as the active OpenXR
runtime in its own settings.

- **Controllers:** Oculus/Meta Touch, Valve Index, HTC Vive, Windows Mixed Reality and HP Reverb G2.
- **Tested only on Unity's mock headset**, not on a real one. The position and angle of the hands are the least certain
  part: OpenXR measures them from a different point than OpenVR did. Adjust them in `OpenXRDevice.GetGripOffset`.
- **Each eye renders in its own pass**, because the reconstructed shaders have no single-pass variants. This costs more
  performance than the original game.
- **Check it without a headset:** menu **EmuVR > Run VR Smoke Test (Mock Headset)**. Results are in `Game/Logs/SmokeTestVR`.

## Building the Visual Studio solution

`EmuVR` compiles against Unity 6, so open `Game/` in Unity once first. `GameScanner` needs an EmuVR install for its
AutoHotkey runtime. Set `UnityEditorDir` and `EmuVRDir` in `Directory.Build.props` if yours are not in the default place.

Builds only write to `bin/`. They never change the EmuVR install.

## What changed for Unity 6

- **VR runs through OpenXR**, because Unity removed the built-in OpenVR and Oculus support that the game used.
  `OpenXRDevice.cs` feeds the headset, controllers and vibration to the game's original SteamVR rig and input code.
- **Shaders** are reconstructed from the original compiled shaders, without the VR (stereo), instancing and lightmap variants.
  Three `Instancing/*` shaders are rewritten from Unity's Standard shader, and TextMesh Pro uses Unity's own shaders.
- **TextMesh Pro and Post Processing** now come from Unity packages instead of the bundled DLLs.
- **Plugin DLLs** (Mirror, Oculus.VR, Dissonance, Obi, Graphy) are patched, because they referred to Unity classes that
  moved or no longer exist. Mirror lost its unused `LLAPITransport`.
- **Startup:** `RuntimeInitializer` is now an object in `Main.unity`, because Unity 6 runs startup code before the scene exists.
- **Post-process layers** have "Directly to Camera Target" off. It did not exist in Unity 2018 and gave a black screen.

## Notes

- **Game Scanner is AutoHotkey 1.1, not .NET.** Its script was embedded in the exe and is complete, apart from
  comments and indentation, which the AutoHotkey compiler strips. The indentation here was regenerated.
- **Third-party libraries** (Mirror, Dissonance, Obi and others) are kept as DLLs in `Game/Assets/Plugins`.
- The first commit is the raw AssetRipper 2.0.0 export. Later commits show every manual fix.
