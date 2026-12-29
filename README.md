# PoleTrack

Pole tracking application, built with Flutter. It currently runs as a web app in GitHub Codespaces.

## Start

On GitHub: **Code > Codespaces > Create codespace on main**. The first start is slow because it downloads Flutter.

## Run

```bash
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

Open port 8080 from the **Ports** tab. After changing code, press `R` in the terminal and refresh the browser tab. Press `q` to stop.

## Check the code

```bash
flutter analyze
flutter test
```

App code is in `lib/`, tests are in `test/`, and the Codespaces setup is in `.devcontainer/`.

Stop the codespace when you finish, because running time counts against your GitHub quota.
