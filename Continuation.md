# Handoff · 0.1.0

The player source lives entirely in `src/`. The project builds on its own. No old checkout, game files, sibling installation or external service is needed to package it. See Credits.md for provenance. The current ZIP is an offline candidate. PunchCard.md separates completed checks and open live work.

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
