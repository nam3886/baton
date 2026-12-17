# Evidence: mobile apps

- Flows: Maestro (`maestro test flow.yaml`, `takeScreenshot`, `maestro record` for video), iOS and Android alike.
- iOS simulator: `xcrun simctl io booted screenshot out.png`, `xcrun simctl io booted recordVideo out.mp4`.
- Android emulator/device: `adb exec-out screencap -p > out.png`, `adb shell screenrecord /sdcard/out.mp4`.
- Use a test account and seeded data. Keep the Maestro flow in the repo so CI re-runs it.
