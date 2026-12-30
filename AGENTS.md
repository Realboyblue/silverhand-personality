# Working on Johnny Takes the Wheel

This repository owns the SilverhandPersonality CET script, redscript preferences, tests and release documentation. Keep it independently buildable and usable on native AutoDrive. Read README.md, Credits.md, PunchCard.md and Continuation.md before changes.

- Keep all drive inputs, AI, physics, models and camera changes outside this project. Use only passive observers and the optional v1 event interface. Ignore mismatched vehicles and trips.
- Use installed-game dialogue identifiers only. Keep LuaJIT's 64-bit ULL literals intact. Do not commit game assets, audio, generated packages, telemetry, logs, credentials, user settings or save data.
- Run `python3 test.py` and `python3 build.py`, then verify the SHA-256 sidecar and ZIP paths. Keep the package allowlist narrow. Version the release, CET API, changelog and README together.
- Distinguish offline checks from actual in-game observations. Update PunchCard.md and Continuation.md with evidence, open issues and a rollback path.

Josh has authorized Nexus publication of this standalone mod and independently validated refinements. Public source is authorized for this audited standalone project. Audit additions for sensitive information and asset rights before pushing. Keep the original RoadPilot repository private. Never publish the independent driver under this authorization. Verify downloaded bytes against the tagged ZIP and record each file ID in Releases.md.

During normal maintenance, review community issues and pull requests, accept improvements on technical merit, preserve MIT and applicable third-party notices, and validate changes before merge and release. See CONTRIBUTING.md.
