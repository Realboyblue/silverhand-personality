# Johnny Takes the Wheel · 0.1.0

## Verified offline

- [x] Extract the 22 original unique voice identifiers, text quips and 0.9.3 community exchange without bundling recordings.
- [x] Observe simulated native departure, queue, collision, recovered slide, danger, escape, arrival, on-foot arrival and handoff.
- [x] Accept independent v1 events. Reject unmatched vehicles, malformed events, stray terminal events and stale non-start notifications. Keep one remark per reported blockage.
- [x] Exercise interruption, delayed reply, first-attack limit, cooldown, disabled commentary, mismatched audio ID, alternate drivers and model teardown.
- [x] Verify a reproducible five-file release, byte equality with source and a matching checksum via `python3 test.py`. Lua 5.4 stubs exercise the packaged script after converting only the LuaJIT integer suffixes.

## In-game checks pending

- [ ] Clean PC install with frameworks only. Verify redscript compilation, CET startup, menu changes and persistence across a restart.
- [ ] Use a parked owned car and a reachable street pin. Observe native controls and departure. Confirm actual audio and localized pack, then repeat with voice off. Check arrival and manual takeover on separate rides.
- [ ] Check a stopped queue, prolonged blockage, real clearance, separate blockage and unobstructed light. Confirm a single remark per obstruction.
- [ ] Check an incidental impact and recovery. Confirm combat and escape if AutoDrive remains engaged. Verify the conditional community reply and its cancellation during calls, scene dialogue, pause, dismount and reload.
- [ ] Check independent trips with and without each sibling. Verify passing, profile changes, takeover HUD priority, model changes and silence with a different driver.
- [ ] Quit, remove only the listed files and verify vanilla controls and speech. Reinstall the previous build to test rollback.
