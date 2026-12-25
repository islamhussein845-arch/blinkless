<p align="center">
  <img src="brand/animation/blinkless-wordmark-flinch-light.gif" alt="Blinkless" width="420">
</p>

<p align="center"><b>Never miss a change.</b><br>
Blinkless watches web pages, and screens inside Android apps, and tells you the moment something changes.</p>

<p align="center">
  <a href="../../releases/latest"><b>⬇ Download for Windows and Android</b></a>
</p>

<p align="center">
  <img src="docs/screenshots/desk-main-dark.png" alt="Blinkless desktop app, dark theme" width="900">
</p>

---

## What is Blinkless?

Blinkless is a free, private change monitor. You give it a page, for example cinema showtimes, a product price, a job board or a ticket sale. It checks the page on a schedule and alerts you when the part you care about changes.

- **It runs on your own device.** It doesn't need an account or a server, and nothing about you is sent anywhere.
- **Windows desktop app.** It lives in the tray and sends real Windows notifications.
- **Android app.** It works on its own, or as a remote for the desktop app over your home Wi-Fi.
- **The owl.** A dot-matrix owl shows how each monitor is doing: watching, checking, new change, blocked or asleep.

It started as a weekend tool to catch new cinema showtimes the minute they were published, and grew from there.

## Features

### Watching
- **Web pages or raw text.** Watch a normal web page or a JSON, RSS or XML feed.
- **Parts to watch and parts to ignore.** Point at the part of the page you care about with the element picker, or use CSS selectors. Ignore ads, clocks and counters.
- **Check intervals.** From every 30 seconds to once a day.
- **Wait after loading.** Lets pages that load slowly finish before Blinkless reads them.
- **Screens inside Android apps** *(Android 1.1)*. Choose an installed app, show Blinkless the way to a screen once, and it repeats those taps at every check, then reads that screen.

### Alert me when…
- anything changes
- new text appears that includes…
- the page contains / no longer contains…
- a number goes below / above…
- the text matches a regular expression

You can also turn on **Notify me after every check**, and add a **webhook**.

### Alerts and history
- **Notifications.** Windows notifications, an optional on-screen popup and an alert sound. Android notifications on the phone.
- **Change history.** Added lines appear in white and removed lines are struck through.
- **Screenshots.** A **Before / After screenshot** for every change, plus a screenshot of what Blinkless sees right now.

### Reliable by design
- A failed check is retried twice, a minute apart. If it still fails, you get one alert, and one more when the page works again.
- **Blocked pages and "are you human?" checks are shown as blocked, never as a change.** Blinkless then checks that site less often.
- Checks wait while there's no internet. **Keep PC awake** stops Windows from sleeping while you're monitoring.

### Phone ↔ PC link (optional)
- Pair the phone with the PC by scanning a QR code. Then you can see and control the PC's monitors from the phone, and get its alerts.
- **It only works on your own Wi-Fi.** Every message is encrypted with AES-256-GCM, and the key exists only in the QR code. Each request can only be used once, so a recorded message can't be replayed.

### Look and feel
- A **dot-matrix design inspired by Nothing OS** (not affiliated). Light, Dark and System themes.
- Free, open fonts: **Doto**, **Geist** and **Geist Mono**.
- 18 animated owl moods.

<p align="center">
  <img src="docs/screenshots/desk-main-light.png" alt="Light theme" width="440">
  <img src="docs/screenshots/desk-editor-dark.png" alt="New monitor form" width="440">
</p>
<p align="center">
  <img src="docs/screenshots/desk-settings-light.png" alt="Settings with phone pairing" width="440">
  <img src="docs/screenshots/desk-error-dark.png" alt="A site that blocked the check" width="440">
</p>

<p align="center">
  <img src="docs/screenshots/android-screens.jpg" alt="Blinkless for Android: Home, Before and After, light theme" width="900">
</p>

## How to install

Download the files from the **[latest release](../../releases/latest)**.

### Windows (10 and 11)
1. Download `Blinkless-3.2-windows-x64.zip` and unzip it anywhere, for example in `Documents\Blinkless`.
2. Open the folder and run **`Blinkless.exe`**.
3. Windows may show *"Windows protected your PC"*, because the app isn't code-signed. Click **More info → Run anyway**.
4. Click **Settings → Test alert** to check that notifications work.

To update, quit Blinkless from the tray icon, then unzip the new version over the old folder. Your monitors are kept.

### Android (8 and newer)
1. Download `Blinkless-android.apk` on your phone and open it.
2. Allow **Install unknown apps** for your browser or file manager when Android asks.
3. Open Blinkless, allow notifications, then tap **Settings → Test alert**.

> iPhone: the code is in `mobile/`, but there is no build yet. It needs a Mac with Xcode, and iOS only lets closed apps check every few hours.

## Usage

### Watch a web page
1. Click **New monitor** and paste the page address.
2. Optional: click **Select on the page** and click the part you care about, for example the showtimes list or the price.
3. Choose **Check every** and **Alert me when**, then click **Save monitor**.
4. Leave Blinkless running. Closing the window keeps it in the tray.

### Watch a screen inside an Android app
1. Tap **New monitor** and set **Source** to **Installed app**, then pick the app.
2. Turn on **Accessibility** for Blinkless when it asks. If Android blocks it, open Blinkless's **App info → ⋮ → Allow restricted settings**.
3. Tap **Show the screen**, go to the screen you want in that app, and tap **Save**.

Good to know:
- Each check opens the app for a few seconds and then returns you to what you were doing.
- The phone must be unlocked.
- Your taps are repeated at every check, so stop before anything that books or pays.
- Some apps hide their text or block screenshots, and won't work.

### Connect the phone to your PC
1. On the PC, go to **Settings → Connect phone** and turn it on. If Windows Firewall asks, allow **Private networks**.
2. On the phone, go to **Settings → Connect to PC** and scan the code.
3. Switch between **This phone** and your **PC** at the top of the phone app.

### Keeping checks running
- **Windows:** closing the window keeps Blinkless running in the tray. Turn on **Start with Windows** and **Keep PC awake while monitoring**.
- **Android:** with the app closed, Android checks about every 15 minutes at best. Turn on **Stay on** to check on time. It shows a small permanent notification and uses more battery. On Xiaomi, Oppo, Huawei and some Samsung phones, also set Blinkless's battery setting to **Unrestricted**.

Your data stays on your device: on Windows in `%APPDATA%\Blinkless\pagewatch.json`, and on Android in the app's private storage. **Settings → Export / Import** moves your monitors between machines.

## Build from source

```bash
# Windows desktop app (Node.js 22+)
cd desktop
npm install
npm test
npm start            # run
npm run build        # package for Windows

# Android app (Flutter 3.38+)
cd mobile
flutter pub get
flutter test
flutter build apk --release --target-platform android-arm64
```

The desktop app is Electron with plain JavaScript, HTML and CSS and no UI framework. The mobile app is Flutter (Dart), with a small Kotlin plugin (`mobile/packages/app_screens`) that reads other apps' screens through Android's Accessibility service.

## Project structure

```
desktop/    Windows app: Electron (src/ = checks, link, picker · ui/ = interface)
mobile/     Android and iPhone app: Flutter + Kotlin plugin for app screens
brand/      Logo kit: wordmark, icon, favicon, flinch animations, 18 owl moods
docs/       Screenshots and feature research
```

## Credits

**Designed by [Islam Hussein](https://islamh0.framer.website)**: product idea, UX, brand identity, the owl, and testing.<br>
**Built with [Claude](https://claude.ai)** (Anthropic) in Claude Code. Claude wrote and tested the code, and every commit in this repository is authored by Claude.

Fonts: Doto, Geist and Geist Mono, under the SIL Open Font License (see `desktop/ui/fonts`). The design is inspired by Nothing OS. Blinkless isn't affiliated with or endorsed by Nothing Technology.
