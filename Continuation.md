# Handoff · 0.1.0

[Silverhand Autonomous Driver](https://www.nexusmods.com/cyberpunk2077/mods/42838) is a separate experimental alpha. Keep native AutoDrive independent and route controller reports to its [source and issues](https://github.com/Realboyblue/silverhand-autopilot).

The player source lives entirely in `src/`. The project builds on its own. No old checkout, game files, sibling installation or external service is needed to package it. See Credits.md for provenance. The original 0.1.0 preview ZIP has SHA-256 `788332bc05a6c8eda3956eb20fc4186332428672ac85da16e6f283bb0d71ca5c`. The following live checks postdate its bundled README. The release candidate below supersedes the preview documentation.

## Native AutoDrive checks · 2026-12-29

- Standalone on the Hoon, redscript compiled and the isolated game output matched English departure cue `18b24353` at 1.912 s with correlation −0.5298. The absolute value exceeded the historical 0.25 threshold. This confirms one departure cue in game output.
- A motorcycle trial with SilverhandDriverModels and SilverhandHandling used text only. The opening voice comparison had absolute correlation at most 0.065. The handoff screenshot showed “Johnny Silverhand | All yours, V.” in the existing HUD. The test with Judy selected showed no Johnny dialogue attributed to Judy.
- Retain the existing AutoDrive warning path for text. The handoff observation does not establish visibility for every quip or simultaneous HUD warning. Other voice packs, the rest of the line pool, the community exchange and independent trips still need separate live checks. See PunchCard.md.

## Integration contract

Call the returned CET table with a dot. The controller owns the session. An example opening event follows.

```lua
local listener=GetMod('SilverhandPersonality')
if listener and listener.onDriveEvent then
    listener.onDriveEvent({
        v=1, kind='start', vehicle=tostring(car:GetEntityID().hash),
        controller='independent', trip=tripToken
    })
end
```

Send one ordered sequence per trip. Use a new nonempty string token at each start. A duplicate active start is idempotent. A different start replaces the current session. The controller must discard delayed old starts. Follow with `blocked`, `clear`, `collision`, `recovery`, `combat`, `escape` or `pass`. Use `clear` only after actual clearance. End with either `stop` or `arrival`. Extra fields such as profile are ignored. The boolean result indicates event acceptance. Playback can still be suppressed.

The listener checks the mounted driver and vehicle. It uses `SilverhandAutopilot.isDriving(vehicle)` when available to discard ended sessions. Independent trips may leave the native AutoDrive flag off. Native mode observes that flag, queries motion and threat, and listens for destination and impact callbacks. The controller's end notice can take priority over final HUD text. A passenger seat or driver change, player detach or CET shutdown clears pending exchange state.

The optional `SilverhandDriverModels.getDriver()` returns a registry string. Johnny speaks in his own voice for `johnny` and alongside `v`. Unknown IDs mute commentary. With no reported ID, keep the last selection for this trip so teardown cannot accidentally unmute another driver's handoff. With no prior selection, support the standalone ride.

## Next verification

Run `python3 test.py`, then `python3 build.py` and `cd dist && sha256sum -c *.sha256`. The test harness needs liblua5.4. Validate actual LuaJIT, game callback timing and Codeware audio through the manual checklist. Record the game, framework and mod versions alongside observed results. Avoid claiming audible playback from a queued ID.

For rollback, follow README.md removal instructions and restore a known working ZIP if available. The original Project Silverhand 0.9.3 is a separate combined installation with its own removal and installation procedure.

## Same-car caption control

Standalone 0.1.0, private textcheck01 on PC 2.51. Same Hoon starting save as the voice check. Voice disabled and captions enabled before launch. English departure reference 18b24353 had absolute correlation 0.0752 in a 9.91 s game-only sample versus 0.5298 when enabled. Two successive native AutoDrive handoffs showed different Johnny quips in the HUD. The test did not measure other lines or localization. The private audio buffer was removed. No change to the standalone runtime.

## 0.1.0 RC1

On the isolated PC 2.51 install, voice02 verified changing Johnny voice through Mod Settings, clicking Apply and reading the stored settings. The next native ride showed the expected text handoff. The player ZIP contains the same Lua and redscript bytes as the standalone voice and text checks. Release notes and short credits replace preview text. Detailed source attribution lives in Provenance.md. Legacy page and file IDs stay in place. Use a separate Personality listing.

## Released on Nexus

[Beta 0.1.0](https://www.nexusmods.com/cyberpunk2077/mods/42825), file 197841, tag `v0.1.0-rc.1`, source `74a92aa106`. Verified the public ZIP against the build. See [release checksums](Releases.md).

## Community maintenance

**COMM-01 complete · 2026-12-29.** The final pre-publication audit through [`6f97273`](https://github.com/Realboyblue/silverhand-personality/commit/6f972739600c3f48a55d81a3b9381b649ae7ff2b) covered all branches and tags, including 6 commits, 2 annotated tags and 35 text file versions. Git integrity checks passed. We scanned paths, metadata and contents for credentials, personal data, saves, private telemetry and restricted assets. We found no exposure requiring removal. The original code is available under [MIT](LICENSE). Preserve applicable notices.

Unauthenticated [repository metadata](https://api.github.com/repos/Realboyblue/silverhand-personality) returned HTTP 200, public visibility, MIT, forks allowed, issues and pull requests enabled, and pull request creation set to `all`. Anonymous reads of the license, `main`, issues and pull requests also returned HTTP 200. Public `main` matched the audited commit. Issues 1–3 were open and there were no open pull requests at verification.

Review [issues](https://github.com/Realboyblue/silverhand-personality/issues) and [pull requests](https://github.com/Realboyblue/silverhand-personality/pulls) during maintenance. Use [the contribution guide](CONTRIBUTING.md) and link results in [PunchCard.md](PunchCard.md#community-work). Retest behavior before accepting a gameplay change and verify a tagged package before publishing. Preserve `v0.1.0-rc.1` for release comparisons.

## COMM-04 · 2026-12-29

Reloaded the [Nexus listing](https://www.nexusmods.com/cyberpunk2077/mods/42825) after saving. Verified both destination URLs for the repository and issue tracker. The expanded permissions matched the complete MIT notice after normalizing whitespace. Game and third-party rights remain separate. The [legacy listing](https://www.nexusmods.com/cyberpunk2077/mods/42418) links all three modular releases and all four repositories. The downloads are unchanged.
