# Johnny Takes the Wheel · 0.1.0

- [x] Link the optional [Silverhand Autonomous Driver](https://www.nexusmods.com/cyberpunk2077/mods/42838) alpha and its [source and issues](https://github.com/Realboyblue/silverhand-autopilot). No change to this mod’s downloads.

## Verified offline

- [x] Extract the 22 original unique voice identifiers, text quips and 0.9.3 community exchange without bundling recordings.
- [x] Observe simulated native departure, queue, collision, recovered slide, danger, escape, arrival, on-foot arrival and handoff.
- [x] Accept independent v1 events. Reject unmatched vehicles, malformed events, stray terminal events and stale non-start notifications. Keep one remark per reported blockage.
- [x] Exercise interruption, delayed reply, first-attack limit, cooldown, disabled commentary, mismatched audio ID, alternate drivers and model teardown.
- [x] Verify a reproducible five-file release, byte equality with source and a matching checksum via `python3 test.py`. Lua 5.4 stubs exercise the packaged script after converting only the LuaJIT integer suffixes.

## Observed in game · 2026-12-29

- [x] Standalone redscript compilation and native AutoDrive departure in the Hoon. English voice cue `18b24353` matched the game output at 1.912 s, with correlation −0.5298.
- [x] Motorcycle with SilverhandDriverModels and SilverhandHandling, voice off. No confident English departure match (absolute correlation ≤ 0.065). The handoff HUD read “Johnny Silverhand | All yours, V.”
- [x] With Judy selected, no Johnny line was attributed to her during the observed trial.

## In-game checks pending

- [x] Standalone Mod Settings displayed three switches. Apply saved voice off and left text and commentary enabled. The next ride showed a handoff quip.
- [ ] Broader framework testing, including a restart after changing the settings in-game.
- [x] Same saved Hoon, standalone with voice off. The strongest departure reference was 0.0752. Two handoffs showed different attributed quips.
- [ ] Check further cues and other languages, including arrival on separate rides.
- [ ] Check a stopped queue, prolonged blockage, real clearance, separate blockage and unobstructed light. Confirm a single remark per obstruction.
- [ ] Check an incidental impact and recovery. Confirm combat and escape if AutoDrive remains engaged. Verify the conditional community reply and its cancellation during calls, scene dialogue, pause, dismount and reload.
- [ ] Check independent trips with and without each sibling. Verify passing, profile changes, takeover HUD priority, model changes and silence with a different driver.
- [ ] Quit, remove only the listed files and verify vanilla controls and speech. Reinstall the previous build to test rollback.

## Released on Nexus

[Beta 0.1.0](https://www.nexusmods.com/cyberpunk2077/mods/42825), file 197841, tag `v0.1.0-rc.1`, source `74a92aa106`. Verified the public ZIP against the build. See [release checksums](Releases.md).

## Community work

- [x] COMM-01 · [Public source](https://github.com/Realboyblue/silverhand-personality) verified without signing in. The audited commit [`6f97273`](https://github.com/Realboyblue/silverhand-personality/commit/6f972739600c3f48a55d81a3b9381b649ae7ff2b) matched public `main`. [Evidence](Continuation.md#community-maintenance).
- [x] COMM-02 · Publish [MIT terms](LICENSE) for original project work and retain required notices.
- [x] COMM-03 · Document building, installation, testing and extensions in [the contribution guide](CONTRIBUTING.md). Issues and pull requests are open.
- [x] COMM-04 · Verify source and issue links and matching MIT permissions on the [Nexus listing](https://www.nexusmods.com/cyberpunk2077/mods/42825).
- [x] COMM-05 · Open the three labeled tasks below in [GitHub Issues](https://github.com/Realboyblue/silverhand-personality/issues).
- [ ] [Translate English quips](https://github.com/Realboyblue/silverhand-personality/issues/1) · good first issue
- [ ] [React to a cleared queue](https://github.com/Realboyblue/silverhand-personality/issues/2) · help wanted
- [ ] [Design a personality pack API](https://github.com/Realboyblue/silverhand-personality/issues/3) · help wanted

- [ ] COMM-06 · Review issues and pull requests during maintenance. Welcome better approaches on technical merit, keep required notices and validate before merging or publishing.
