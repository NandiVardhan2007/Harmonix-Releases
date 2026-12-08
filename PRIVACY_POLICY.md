# 🛡️ Harmonix Privacy Policy

**Last Updated**: December 8, 2026

**App Version**: 3.0.1

---

## 1. 🌐 Zero Analytics & Zero Telemetry
Harmonix contains **zero third-party behavioral analytics or tracking SDKs** in Android or Web — no Google Analytics, Firebase Analytics, Firebase Crashlytics, Mixpanel, or background profiling. On desktop, optional crash report uploads (`CrashReports`) remain **off unless you explicitly enable them in Settings** (and require a configured DSN). What you search, stream, download, like, or create stays on your device or inside your own UID-scoped cloud backup.

---

## 2. 🔑 Account & Authentication (Firebase)
Harmonix uses **Firebase Authentication** (Google Sign-In and email/password) to manage your user identity:
* When you sign in, Firebase securely processes your email address and issues an authenticated Firebase user ID (UID). This authentication is handled directly by Google under standard Google Cloud security terms.
* Your account is used exclusively to authenticate access to your personal cloud library synchronization, multi-device sessions, and account settings.
* **Linked Devices & Sessions**: When you link a desktop instance via QR code or 6-character pairing code, a temporary cryptographically secure token authorizes the device without transmitting passwords. Active sessions (device name, platform, client version, IP address, and last active timestamp) are stored strictly to allow you to review and remotely revoke connected sessions at any time.

---

## 3. ☁️ Cloud Sync & Server Storage
When signed in, your personal library (playlists, liked songs, recent history, and custom presets) synchronizes with the official Harmonix sync backend (`https://harmonix-api-mqsh.onrender.com`) hosted in a secure MongoDB database:
* **Strict UID Authorization**: The server validates your Firebase ID token cryptographically on every request. Your library is only readable and writable by your own authenticated Firebase UID.
* **Security & Rate Limiting**: All backend traffic is protected by strict HTTP security headers (HSTS, strict frameguards, MIME sniffing protection), progressive lockout rate limiting, and tight payload bounds to prevent abuse.
* **Data Ownership & Deletion**: Your library document is stored as an opaque JSON backup. You can delete your account and all associated cloud data at any time from **Settings → Account → Delete Account**, which permanently purges your records from both the MongoDB database and Firebase Authentication.

---

## 4. 📱 Local Device Storage & Offline Media
Harmonix operates on a **local-first** architecture:
* **Library & Cache**: Playlists, favorites, and settings are saved locally in private Android DataStore storage.
* **Offline Downloads**: Audio tracks and LRC lyrics downloaded for offline listening are stored exclusively in your device storage and never shared.
* **AI API Keys**: If you choose to configure custom AI providers (Groq, OpenRouter, NVIDIA NIM), your API keys are stored locally on your device in secure local preferences and are never transmitted to our sync server.

---

## 5. 🤖 AI Sing-Along & Playlist Curation
Harmonix includes privacy-respecting AI features:
* **Multilingual Phonetic Sing-Along**: Transliterates lyrics phonetically into native scripts (Telugu, Hindi, Tamil, Kannada, Malayalam, etc.) using client-side mappings, Google Input Tools, and AI models. Only the lyrics line being played is processed; no personal identity is attached.
* **AI Playlist Generator**: When you ask Harmonix to curate a playlist from natural language prompts, only your query (e.g., "90s nostalgic acoustic songs") is sent to the selected AI model API to generate the tracklist.
* Prompts and transliteration queries are ephemeral and are never retained for training or profiling.

---

## 6. ✉️ User Feedback & Bug Reporting
When you submit an issue or suggestion through **Settings → Feedback**:
* Reports are transmitted securely via Brevo SMTP to our official support inbox (`harmonixapplication@gmail.com`).
* **Explicit User Consent**: Harmonix **never** automatically uploads crash dumps or diagnostic logs in the background. Diagnostics, device metadata (Android OS version, app version, device model), and any optional screenshots or screen recordings are attached **only when you explicitly tap Submit**.
* Attachments are used solely to debug reported animations, rendering issues, or audio playback errors, and are never shared with third parties.

---

## 7. 🔒 Device Security & Anti-Tamper Verification
To safeguard the application from unauthorized tampering, memory manipulation, and malicious reverse engineering, Harmonix performs local runtime environment integrity checks (such as verifying debugger attachment, checking `/proc/self/status` for ptrace tracers, and detecting dynamic memory hooking frameworks like Frida or Xposed). These checks run 100% locally on-device, generate zero outbound network telemetry, and collect no device identifiers.

---

## 8. 🔍 Third-Party Music & Lyrics Services
Harmonix contacts public streaming, metadata, and lyrics endpoints on demand:
* **Audio Sources**: JioSaavn, Audius, and YouTube (via NewPipeExtractor) are queried directly to stream audio and fetch song metadata.
* **Lyrics**: LRCLib, JioSaavn, and KuGou are queried to fetch synchronized LRC lyrics.
* **Album Art**: Public CDNs (iTunes, Deezer, JioSaavn) are queried to display cover art.
* **GitHub Releases**: Queried on startup to check for new app releases. Downloads are verified for SHA-256 integrity and certificate signatures before installation.

Requests to these external services are subject to their respective terms and privacy policies. Harmonix does not add any identifying tokens or personal information to external requests.

---

## 9. 📄 License & Contact
Harmonix is **proprietary software** — Copyright © 2026 Nandi Vardhan Reddy Kovvuri. All rights reserved. See [LICENSE](LICENSE). YouTube extraction is powered by the open-source [NewPipeExtractor](https://github.com/TeamNewPipe/NewPipeExtractor) library (GPLv3).

If you have questions or concerns regarding this Privacy Policy, please contact us at:  
**Harmonix Support**: `harmonixapplication@gmail.com`
