# Credits and source

Adapted from Project Silverhand by the original RoadPilot / Project Silverhand contributors. Thanks to the community for the first-attack exchange and to the authors of CET, RED4ext, redscript, Codeware, Mod Settings and ArchiveXL.

- RoadPilot branch `silverhand-independent`, commit `8aacabcabe78027e109af481a5d61d42a89ea0fc`. The dialogue pools and 22 installed-game IDs come unchanged from `driver15/voice.lua` (Git blob `fe96377197f6d9deb793db7c3d95e47efe082652`). The playback, interruption and observer logic is adapted from it. The one-comment blockage logic follows `solo/trip.lua` (Git blob `76e13ade4941032549d70f12610fdc743dcfbede`).
- Project Silverhand 0.9.3, `Project-Silverhand-0.9.3.zip`, SHA-256 `bb20f179f276e12bc8c2a1239adb3a4efafdac6e265405e4d5db04db22240407`. Within that ZIP, `bin/x64/plugins/cyber_engine_tweaks/mods/RoadPilot/init.lua` has SHA-256 `03bc5ab1cda872d97cc030373299c9a6b47b5e26943ce690734e5ef07ee35744`. See lines 4290–4414 for voice guards and actions, 5320–5352 for the community exchange, and 6769–6786 for slide recovery. The settings pattern follows `r6/scripts/RoadPilot.reds`. The original dialogue regression tests informed the offline checks.

The original release's `ProjectSilverhand/Permissions.txt` permits using, copying, modifying, improving and sharing its original code, including publishing a separate version. Credit is appreciated. Those permissions exclude CD PROJEKT RED assets and other third-party work.

Cyberpunk 2077, its characters and its recordings belong to their respective owners. All spoken dialogue plays through references to the user's installed resources. No game archive, voice recording, synthetic voice, framework or other third-party asset is included.
