# PoleTrack

Pole tracking application, built with Flutter for Android and web.

## Start

1. On GitHub: **Code > Codespaces > Create codespace on main**.
2. Wait for the setup to finish. The first build is slow because it downloads Flutter and the Android SDK.
3. Check the setup:

   ```bash
   flutter doctor
   ```

   Warnings about Chrome, Android Studio and the Linux toolchain can be ignored.

## Run in the browser

```bash
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Open port 8080 from the **Ports** tab. After changing code, press `R` in the terminal and refresh the browser tab. Press `q` to stop.

You can also use **Terminal > Run Task > Run web app**.

## Run on an Android phone

Codespaces has no Android emulator or USB access, so build an APK and install it on a phone:

```bash
flutter build apk --debug
```

Download `build/app/outputs/flutter-apk/app-debug.apk` (right-click > **Download**), copy it to the phone and open it. If the build runs out of memory, switch the codespace to a 4-core machine.

## Check the code

```bash
flutter analyze
flutter test
```

## Project layout

| Path | Contents |
| --- | --- |
| `lib/` | App code, starting at `main.dart` |
| `test/` | Tests |
| `android/`, `web/` | Platform files |
| `.devcontainer/` | Codespaces setup (Flutter, Java, Android SDK) |

## Notes

- Stop the codespace when you finish. Running time counts against your GitHub quota.
- Commit and push often. Inactive codespaces are eventually deleted.
- The Flutter version is set in `.devcontainer/Dockerfile`. After changing it, run **Codespaces: Rebuild Container** from the command palette.
- iOS is not set up, because iOS builds need a Mac.
