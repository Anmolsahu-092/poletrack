# PoleTrack

Pole tracking app built with Flutter and sqflite.

## Run on your laptop

```bash
flutter pub get
flutter run -d chrome --web-port 8080
```

Always use the same port, because the browser keeps saved data per port.

## Run in GitHub Codespaces

1. Open the repository on GitHub, select **Code** → **Codespaces**, then create or open a Codespace.
2. Wait for the Codespace setup to finish. It installs the Flutter dependencies automatically.
3. In the VS Code terminal, start the app:

    ```bash
    flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
    ```

4. When the app starts, open the **Ports** tab in VS Code and select **Open in Browser** for port `8080`.

The app opens in a browser tab. Press `r` in the terminal after changing code to hot-restart, or `q` to stop the app.

## Stage, commit, and sync changes

1. Open **Source Control** in the VS Code sidebar.
2. Under **Changes**, select the **+** next to each file you want to stage, or select the **+** next to **Changes** to stage all files.
3. Enter a commit message in the message box (or use **Generate Commit Message** if available), then select **Commit**.
4. Select **Sync Changes** to sync your commit with GitHub. Confirm any prompt to pull or push when asked.

## Get the APK

Push to `main`. GitHub builds the APK and adds it to **Releases**. Download it on the phone and install it.
