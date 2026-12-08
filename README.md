<div align="center">

<img src="branding/logos/app-icon/harmonix-app-icon.png" width="140" alt="Harmonix Logo" />

# Harmonix

**Multi-Source HD Music Streaming · Synced Live Lyrics · AI Sing-Along · Offline Downloads**  
*Native Android App · Go Native Desktop (Windows & Linux) · Encrypted Cloud Sync & Universal Sharing*

[![Kotlin](https://img.shields.io/badge/Kotlin-2.2-7F52FF?style=flat-square&logo=kotlin&logoColor=white)](https://kotlinlang.org)
[![Go](https://img.shields.io/badge/Go-1.27-00ADD8?style=flat-square&logo=go&logoColor=white)](https://go.dev)
[![C++](https://img.shields.io/badge/C++-20_USB_DAC-00599C?style=flat-square&logo=cplusplus&logoColor=white)](https://isocpp.org)
[![Jetpack Compose](https://img.shields.io/badge/Jetpack_Compose-Material_3-4285F4?style=flat-square&logo=jetpackcompose&logoColor=white)](https://developer.android.com/jetpack/compose)
[![Platform](https://img.shields.io/badge/Android_%26_Windows_%26_Linux-3DDC84?style=flat-square&logo=linux&logoColor=white)](https://github.com/NandiVardhan2007/Harmonix-Releases)
[![Release](https://img.shields.io/github/v/release/NandiVardhan2007/Harmonix-Releases?style=flat-square&color=FF0033)](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest)
[![License](https://img.shields.io/badge/License-Proprietary-red?style=flat-square)](LICENSE)

<br/>

[**Download**](#download) · [**Quick Install**](#quick-install) · [**Features**](#features) · [**Desktop Version**](#harmonix-desktop-go-native) · [**Tech Stack**](#tech-stack) · [**License**](#license)

</div>

<br/>

---

## Download

<div align="center">

<a href="https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Android.apk">
<img src="https://img.shields.io/badge/Android-Download_APK-FF0033?style=for-the-badge&logo=android&logoColor=white" alt="Android APK" height="44"/>
</a>
&nbsp;&nbsp;&nbsp;&nbsp;
<a href="https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Setup.exe">
<img src="https://img.shields.io/badge/Windows-Download_Setup.exe-0078D6?style=for-the-badge&logo=windows&logoColor=white" alt="Windows Setup" height="44"/>
</a>
&nbsp;&nbsp;&nbsp;&nbsp;
<a href="https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Linux.AppImage">
<img src="https://img.shields.io/badge/Linux-Download_AppImage-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Linux AppImage" height="44"/>
</a>
&nbsp;&nbsp;&nbsp;&nbsp;
<a href="https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest/download/Harmonix-Linux.deb">
<img src="https://img.shields.io/badge/Linux-Download_.deb-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" alt="Linux Debian/Ubuntu" height="44"/>
</a>

</div>

<br/>

- **Android Mobile**: Native application built with **Jetpack Compose** and **Media3** featuring an Apple-inspired UI, Liquid Glass effects, floating navigation bar, and custom Harmonix loading animations. Requires **Android 8.0 (API 26)** or newer. Sideload the APK from [Harmonix-Releases](https://github.com/NandiVardhan2007/Harmonix-Releases/releases/latest); the built-in auto-updater keeps your installation up to date.
- **Windows Desktop**: Native Go + `dux-go` desktop application (`desktop/native`) featuring a 10-band equalizer, loudness normalization, native Windows SMTC media controls, local LAN sync & cloud account pairing (`Harmonix-Setup.exe`).
- **Linux Desktop**: Universal standalone **AppImage** and native **.deb** / **.rpm** packages with desktop launcher integration, D-Bus MPRIS media controls, tray indicator, and synced library support (`Harmonix-Linux.AppImage` & `Harmonix-Linux.deb`).

---

## Quick Install

### Linux (One-Line Terminal Install)

Install or update Harmonix on any Linux distribution with a single command:

```bash
curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.sh | bash
```

The script fetches the latest release from `NandiVardhan2007/Harmonix-Releases`, installs the AppImage into `~/.local/bin/harmonix`, creates desktop launcher entries and high-resolution icons, and integrates with your application menu. To install the native Debian `.deb` package instead, run:
```bash
curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.sh | bash -s -- --deb
```

### Windows (One-Line Install)

**In Windows PowerShell:**
```powershell
irm https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.ps1 | iex
```

**In Windows Command Prompt (CMD):**
```cmd
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/NandiVardhan2007/Harmonix-Releases/main/install.ps1 | iex"
```

The script queries the latest public release from `NandiVardhan2007/Harmonix-Releases`, downloads `Harmonix-Setup.exe` with resume/integrity checks, and initiates the setup wizard.

---

## Features

### Liquid Glass & Obsidian Design System

| Feature | Description |
|:---|:---|
| **G2 Continuous Squircles** | Curvature-continuous squircle geometry ($k = 1.528665f$) eliminating harsh tangent breaks across cards, sheets, and artwork |
| **Liquid Glass Physics** | API 31+ frosted background blur, dynamic interactive specular sheen (`BlendMode.Plus`), and spring-damped tactile motion |
| **6-Tier Obsidian Hierarchy** | True deep Obsidian surfaces (`#0C0C0E` base up to `#232328`) paired with a dedicated 0-nit Pure AMOLED black mode |
| **SchemeNeutral Palette** | Color-clamped dynamic tonal palettes ($8.0\text{–}16.0$ chroma) preventing oversaturated clash on vivid album art |
| **600ms Crossfades** | Seamless animated crossfades across dynamic color shifts and background transitions |

---

### Audiophile Audio & C++20 USB DAC Pipeline (`dsp-core`, `audio-dsp`, `usbaudio`)

| Feature | Description |
|:---|:---|
| **Parametric Biquad EQ & AutoMix** | Transposed Direct Form II biquad IIR filters (`dsp-core` & `audio-dsp`), AutoMix ducking/crossover transitions, and stereo widening inside Media3 |
| **Bit-Perfect C++20 USB DAC Output** | Native C++20 USB Audio Class driver (`libusbaudio_driver.so`) with lock-free SPSC ring buffer bypassing system resampling |
| **Custom Haptic Feedback** | Tactile UI & scroll feedback engine across player surfaces |
| **Multi-Source Streaming** | Aggregates JioSaavn (320kbps lossless with DES-ECB decryption), Audius, and YouTube Music |
| **0ms Gapless Prefetching** | High-performance audio engine pre-resolving and caching the next song ahead of time |
| **Bluetooth Audio Routing** | Instant hardware detection for Bluetooth A2DP headsets, SCO, and system audio outputs |
| **Offline Downloads** | Download tracks up to 320kbps with embedded cover artwork, metadata tags, and LRC lyrics |
| **Smart Infinite Queue** | Taste-aware autoplay algorithm recommending similar tracks when your queue finishes |

---

### Lyrics, Visual Media & AGSL Shaders

- **Word-by-Word TTML Karaoke Canvas**: Microsecond-accurate syllable-by-syllable lyric reveal with smooth vertical syllable lift, soft glow, and `DST_IN` feathered gradient reveal mask.
- **GPU AGSL Fluid Mesh Shader**: Android 13+ (API 33) hardware-accelerated dual-axis quadratic twist distortion and orbital canvas for fluid ambient artwork backgrounds.
- **Headless Video Canvas**: Hardware TextureView player rendering seamlessly looping video canvases without UI overhead.
- **Multilingual Phonetic Sing-Along**: Transliterates songs in 20 languages into authentic native script characters (Telugu `తెలుగు`, Hindi `हिन्दी`, Tamil `தமிழ்`, Kannada `ಕನ್ನಡ`, Malayalam `മലയാളം`, etc.) as well as English Latin romanization.
- **Auto-Adjusting Home Widget**: Responsive launcher widget featuring the signature **"Long Wing"** mode with real-time synchronized live lyrics and 1-tap jump to full-screen lyrics.

---

### Harmonix Jam (Listen Together)

- **Real-Time WebSocket Rooms**: Listen synchronously with friends anywhere in the world over high-speed WebSocket channels (`wss://harmonix-api-mqsh.onrender.com/ws`).
- **Synchronized Playback**: Sub-millisecond drift compensation with instant host-to-guest play, pause, seek, and track change replication.
- **Collaborative Queues**: Shared room queue allowing participants to add, reorder, and vote on upcoming songs in collaborative mode.
- **In-Room Live Chat & QR Sharing**: Integrated real-time room chat with participant role badges (Host, Co-Host, Listener) and instant QR code sharing.

---

### Cloud Sync & Multi-Device Sessions

| Feature | Description |
|:---|:---|
| **Camera QR Code Scanner** | Link Desktop from Android in 1 second by scanning Desktop's on-screen QR code with the integrated Google Play services code scanner |
| **Strict Playback Auth** | Playback requires an authenticated Harmonix account across all platforms to protect personal libraries, history, and favorites |
| **Multi-Device Session Tracking** | View and manage all active sessions (device name, platform, IP address, and last active timestamp) across Mobile and Desktop |
| **Remote Session Revocation** | Disconnect and sign out unrecognized or remote sessions from your phone with 1 tap |
| **Bidirectional Cloud Sync** | Encrypted MongoDB cloud synchronization for playlists, liked tracks, and listening history |
| **Public Release Auto-Updater** | Built-in updater monitors the public releases mirror (`NandiVardhan2007/Harmonix-Releases`) for instant 1-click upgrades |
| **Universal Share Links** | Share song deep-links with open preview landing pages that resolve on any device or music platform |

---

## Harmonix Desktop (Go Native)

The Harmonix desktop client (`desktop/native`) runs natively via Go and `dux-go` on Windows and Linux:

- **Native 10-Band EQ & Loudness Normalization**: Built-in `31 Hz`–`16 kHz` equalizer presets and volume normalization.
- **LAN Sync & Cloud Account Pairing**: Discover Android Harmonix instances over mDNS (`_harmonix._tcp.local.`), pair securely, and keep queues, playlists, and podcasts in sync.
- **OS Media Integration**: Native Windows SMTC thumbnail/media controls, Linux MPRIS D-Bus integration, and system tray controls.

---

## Tech Stack

```
Mobile (Android)
  Language         Kotlin 2.2 · C++20 (Android NDK 28.2)
  UI Engine        Jetpack Compose · Material 3 · Liquid Glass · AGSL Shaders
  Audio Engine     Media3 (ExoPlayer) + dsp-core / audio-dsp + usbaudio (libusbaudio_driver.so)
  Scanner          Google Play Services Code Scanner (Auto-capture ML Kit)
  State & DI       ViewModel + StateFlow · Hilt
  Storage          DataStore Preferences · Room
  Listen Together  WebSocket Jam Protocol (Real-Time Playback & Collaborative Queue)

Desktop (Windows & Linux)
  Architecture     Go 1.27 + mygo / dux-go (GPLv3)
  Audio Engine     FFmpeg decoder + oto + 10-Band EQ & Loudness Normalization
  System Control   Windows SMTC / Linux MPRIS D-Bus & mDNS LAN Sync

Cloud & Backend
  API Server       Node.js 20+ · Express 5 (ES modules) · Helmet
  Database         MongoDB Atlas (UID-scoped library, pairing, and session documents)
  Auth             Firebase Admin SDK (ID token verification & custom tokens)
```

---

## Project Directory Structure

```
Harmonix/
├── install.ps1              # One-line PowerShell installer for Windows
├── install.sh               # Universal Linux / Git Bash installer
├── android-native/          # Native Android app (Jetpack Compose & Media3)
│   ├── app/                 # Main Android application
│   ├── dsp-core/            # Parametric EQ core biquad filters & AutoEQ parser
│   ├── audio-dsp/           # Media3 AudioProcessors (EQ, AutoMix, Stereo Widener)
│   └── usbaudio/            # C++20 NDK USB Audio Class driver (libusbaudio_driver.so)
├── desktop/                 # Native Go desktop application (mygo / dux-go)
│   ├── native/              # Go source tree, tests, packaging & scripts
│   └── package.json         # Wrapper scripts delegating to desktop/native/launch.mjs
├── backend/                 # Cloud Sync, Session Tracking, OTP Auth & Jam WS Server
│   ├── src/
│   │   ├── middleware/      # Rate limiting, Firebase/admin auth
│   │   ├── routes/          # /me, /pair, /library, /share, /auth/otp, /admin, /health
│   │   ├── db.js            # MongoDB Atlas connection & collections (with in-memory fallback)
│   │   └── app.js           # Express 5 + Helmet security & route mounting
│   └── test/                # Node test runner integration tests
├── web/                     # Static showcase & developer architecture website
└── branding/                # Harmonix official branding, logos & iconography
```

---

## Build from Source

## Releases & Distribution

Harmonix is distributed exclusively as pre-compiled binaries via **[Harmonix-Releases](https://github.com/NandiVardhan2007/Harmonix-Releases)**. Source code is proprietary and not publicly distributed.

---

## License

Proprietary Binary Distribution License — Copyright © 2026 Nandi Vardhan Reddy Kovvuri. All rights reserved.  
Source code is closed-source; pre-built APKs and desktop installers from [Harmonix-Releases](https://github.com/NandiVardhan2007/Harmonix-Releases) are licensed for personal, non-commercial use. See [LICENSE](LICENSE) for full terms.

---

<div align="center">

<img src="branding/logos/app-icon/harmonix-app-icon.png" width="48" alt="Harmonix" />

<br/>

Harmonix · Developed by **[Nandi Vardhan](https://github.com/NandiVardhan2007)**

</div>
