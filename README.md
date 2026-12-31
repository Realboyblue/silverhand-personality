# Johnny Takes the Wheel

[Watch the voice and HUD demo with game audio](https://github.com/Realboyblue/silverhand-personality/releases/download/v0.1.0-rc.1/Johnny-Takes-the-Wheel-0.1.0-Voice-and-Text.mp4) · [Tagged build and checksums](https://github.com/Realboyblue/silverhand-personality/releases/tag/v0.1.0-rc.1)

Optional controller · [Silverhand Autonomous Driver](https://www.nexusmods.com/cyberpunk2077/mods/42838) · [source and issues](https://github.com/Realboyblue/silverhand-autopilot). This Linux/Proton alpha requires its own host and local lane graph. Native AutoDrive remains supported.

[Download 0.1.0 on Nexus Mods](https://www.nexusmods.com/cyberpunk2077/mods/42825) · [Open issues](https://github.com/Realboyblue/silverhand-personality/issues) · [Contribute](CONTRIBUTING.md) · [CET trip events](Continuation.md#integration-contract)

**SilverhandPersonality 0.1.0 · Cyberpunk 2077 PC**

Let Johnny comment on a ride while the game drives. Pick a street destination, sit in the driver seat and activate AutoDrive using the game's usual controls. Leave a moment for the departure line. Johnny can also react to a traffic queue, collision, recovered slide, combat, escape, arrival or takeover. The optional independent controller adds passing and route-resumption cues.

This mod only supplies dialogue. It leaves the controls, destination, speed, camera, handling and visible driver alone. It works on its own with native AutoDrive. Delamain and passenger rides are excluded. No recording, save edits, external service or network access.

## Installation

1. Quit the game and keep a backup of the last working mod install. Remove the old combined Project Silverhand / RoadPilot package first using its own instructions. Its built-in voice layer can double up with this one.
2. Install compatible PC releases of [Cyber Engine Tweaks](https://www.nexusmods.com/cyberpunk2077/mods/107), [RED4ext](https://www.nexusmods.com/cyberpunk2077/mods/2380), [redscript](https://www.nexusmods.com/cyberpunk2077/mods/1511), [Codeware](https://www.nexusmods.com/cyberpunk2077/mods/7780) and [Mod Settings](https://www.nexusmods.com/cyberpunk2077/mods/4885), with their dependencies. The original release also used [ArchiveXL](https://www.nexusmods.com/cyberpunk2077/mods/4198) for Mod Settings. Install the game's voice pack for your audio language.
3. Extract the ZIP in the Cyberpunk 2077 folder containing `bin` and `r6`. Merge directories. Check both runtime paths.

   - `bin/x64/plugins/cyber_engine_tweaks/mods/SilverhandPersonality/init.lua`
   - `r6/scripts/SilverhandPersonality.reds`

4. Launch the game and check **Mod Settings → Johnny Takes the Wheel**. Leave all three switches on for both voice and text. Click **Apply** after changes. No new key binding is needed.

## What to expect

- **Johnny commentary** controls the whole layer. **Johnny voice** allows short lines from 22 game dialogue IDs. Switch it off for text only. **Text quips** controls English HUD messages, including the two-part community exchange. These are alternative lines and may differ from speech.
- Cooldowns leave six seconds after departure and twelve after other cues. Spoken lines have a separate 22–37 second interval. Short rides can be quiet. Game status messages can replace text in the same HUD slot.
- A slow queue with an obstacle ahead gets at most one remark until three seconds of movement. Independent trips use their controller's blocked and clear signals. A traffic light, vehicle size or road grade can fool the native check.
- The first attack detected per trip has a one-in-four chance of a V/Johnny text exchange when clear to speak. It includes strong language. The reply takes about four seconds and the exchange has a three-minute cooldown.
- Calls, dialogue choices, scene flags, pause and other subtitles can suppress or interrupt lines. The game may accept a voice cue without playing audible audio. For missing speech, check Codeware and the installed language pack, then try text only. Check CET and redscript logs if the menu is missing. A failed settings registration leaves the defaults enabled.

## Compatibility and removal

Checked on PC 2.51. One English voice line was verified on departure and two different handoff texts were seen on separate Hoon rides. A motorcycle handoff also showed text with the optional model and handling mods. Other language packs, rare cues and script combinations remain unverified.

**SilverhandAutopilot** may send independent trips. **SilverhandDriverModels** may identify the selected driver. Johnny can speak as himself with V or Johnny selected, or when no model is reported. A different reported driver suppresses the exchange and all Johnny lines. **SilverhandHandling** is independent. None of these siblings is required.

To uninstall, end AutoDrive and quit fully. Remove the two runtime files above, the now-empty CET mod folder and the top-level `SilverhandPersonality/` documentation folder. Leave frameworks and other mods in place. For rollback, unpack your previous ZIP after removing this version. To return to vanilla commentary, leave this mod uninstalled.

## Source build

To reproduce the [published ZIP](Releases.md), build from the exact `v0.1.0-rc.1` tag. Later edits to packaged documentation change the ZIP checksum.

Run `python3 test.py` with the Lua 5.4 shared library installed, then `python3 build.py`. The build uses only Python's standard library and writes a ZIP and SHA-256 sidecar under `dist/`. Verify with `cd dist && sha256sum -c *.sha256`. See Credits.md for source and permissions.

This is an unofficial fan work and is not approved or endorsed by CD PROJEKT RED.

## Community

We welcome forks, translations, original lines and compatible extensions. See [source history](Provenance.md) and the [contribution guide](CONTRIBUTING.md).

You may modify, extend and redistribute the original code under the [MIT License](LICENSE). Keep the copyright and license notices. No extra personal credit is requested. Game assets, recordings and third-party tools remain subject to their owners’ terms.

## Choosing Silverhand mods

Install only the features you want. Keep one driving controller and one handling system active. Each standalone project lists its own framework requirements.

| Project | Purpose | Compatibility |
| --- | --- | --- |
| [Who's Driving?](https://www.nexusmods.com/cyberpunk2077/mods/42823) | Driver appearance and seating | Optional. Use one camera and seat replacement. |
| [Johnny Personality](https://www.nexusmods.com/cyberpunk2077/mods/42825) | Trip dialogue | Optional. Works with native AutoDrive. |
| [Performance Handling](https://www.nexusmods.com/cyberpunk2077/mods/42826) | Assists native handling | Choose this or Vehicle Dynamics. |
| [Vehicle Dynamics](https://www.nexusmods.com/cyberpunk2077/mods/43006) · [source](https://github.com/Realboyblue/silverhand-vehicle-dynamics) | Jolt hybrid beta for five player cars | For manual driving. Remove Performance Handling and other force writers first. |
| [Autonomous Driver](https://www.nexusmods.com/cyberpunk2077/mods/42838) | Experimental Linux/Proton route planning and control | Start with stock handling. Performance Handling is optional. Keep the public driver separate from Vehicle Dynamics. Only a private pair has been tested. |
| Night City Proving Grounds | Standalone driving and test course | In development for stock driving. No Silverhand controller required. |
| [Original Johnny Takes the Wheel](https://www.nexusmods.com/cyberpunk2077/mods/42418) | Legacy combined release | Keep it in a separate profile. |
| Night City Traffic Intelligence | Ambient traffic research | Deferred. No dependency. |

### Upgrading from the legacy release

Park, exit the game and stop the old host. Back up the current profile. Follow the removal guide for the exact legacy version before installing individual components. Keep the original archive for rollback. Avoid deleting shared framework folders.

When reporting a compatibility problem, include game and mod versions, vehicle, input device, enabled components and the steps that reproduce it. Keep saves and personal paths out of public reports.
