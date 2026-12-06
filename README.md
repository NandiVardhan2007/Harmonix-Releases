<div align="center">

<img src="branding/logos/app-icon/harmonix-app-icon.png" width="128" alt="Harmonix app icon" />

# Harmonix

**Your music, in rhythm.**

One music player for Android, Windows, and Linux.

[![Latest release](https://img.shields.io/github/v/release/NandiVardhan2007/Harmonix-Releases?label=latest%20release&color=cb3444)](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest)
[![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20Windows%20%7C%20Linux-252525)](#downloads)
[![License](https://img.shields.io/badge/desktop-license-GPL--3.0-blue)](desktop/native/LICENSE)

[Downloads](#downloads) · [Install](#install) · [Features](#features) · [Build](#build-from-source) · [Privacy](PRIVACY_POLICY.md)

</div>

---

Harmonix is a music streaming and local playback app. The Android app is built with Kotlin, Jetpack Compose, and Media3. The Windows and Linux desktop app is a lightweight native Go application with a shared codebase.

## Downloads

The latest stable release is **v2.8.1**. Download installers from the public [Harmonix Releases page](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest).

| Platform | Download | Notes |
| --- | --- | --- |
| Android | [Harmonix-Android.apk](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Android.apk) | Android 7.0 (API 24) or newer |
| Windows | [Harmonix-Setup.exe](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Setup.exe) | 64-bit Windows installer |
| Linux | [Harmonix-Linux.AppImage](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Linux.AppImage) | Portable x86-64 build |
| Debian / Ubuntu | [Harmonix-Linux.deb](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Linux.deb) | Native package |
| Fedora / RPM based | [Harmonix-Linux.rpm](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Linux.rpm) | Native package |

## Install

Linux users can install or update the latest AppImage from a terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.sh | bash
```

On Debian or Ubuntu, install the native package instead:

```bash
curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.sh | bash -s -- --deb
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.ps1 | iex
```

Windows Command Prompt:

```cmd
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.ps1 | iex"
```

For Android, download the APK above and open it on your device. Android may ask you to allow installation from your browser or file manager.

## Features

- Stream and search music from supported providers, and play files from your local library.
- Browse albums, artists, playlists, and listening history.
- Follow synchronized lyrics while listening; save tracks for offline playback where supported.
- Use playback controls, queue management, and audio settings across mobile and desktop.
- Pair compatible devices on the same local network using Harmonix Connect.
- Check for desktop updates in the app or download them from the public releases page.
- AI providers use API keys entered by the user in app settings; provider credentials are not bundled with the app.

Provider availability and playback features can vary by region, source, and platform. Harmonix does not include music; users are responsible for using sources and files they are authorized to access.

## Project layout

```text
android-native/     Android application (Kotlin, Compose, Media3, C++ audio code)
desktop/native/     Windows and Linux desktop application (Go)
branding/           Harmonix logos and artwork
install.sh          Linux installer
install.ps1         Windows PowerShell installer
.github/workflows/  CI and release workflows
```

## Build from source

### Android

Requirements: JDK 17 and Android SDK with API 35. From `android-native`:

```bash
./gradlew :app:assembleDebug
```

On Windows use `gradlew.bat :app:assembleDebug`.

### Windows and Linux desktop

Requirements: Go 1.27.3, Node.js, and Git Bash on Windows. From `desktop/native`:

```bash
node launch.mjs test
node launch.mjs build
```

To build a specific target, pass `windows/amd64` or `linux/amd64`:

```bash
node launch.mjs build linux/amd64
```

Build artifacts are written under `desktop/native/build/`. Linux installers require the packaging tools documented in [`desktop/native/scripts/package-linux.sh`](desktop/native/scripts/package-linux.sh).

Release builds are created by [`.github/workflows/release.yml`](.github/workflows/release.yml). Android release APKs are signed in CI using repository secrets; signing keys and passwords must never be committed.

## Version 2.8.1

This release aligns the native Windows/Linux desktop client with Android, updates the Harmonix identity and Android launcher artwork, refreshes installers and updater metadata, and removes bundled third-party API credentials.

## License

The native desktop client is distributed under [GPL-3.0](desktop/native/LICENSE). Other project components may have separate terms; see their directory notices and third-party licenses. Required upstream copyright and license notices are retained with the source.
