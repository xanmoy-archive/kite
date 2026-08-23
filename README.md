<p align="center">
  <img src="https://github.com/xanmoy/kite/blob/main/icon.png" alt="Kite Logo" width="96">
</p>

<h1 align="center">Kite</h1>

<p align="center">
  <strong>Kite for Gmail - A lightweight Gmail desktop client built with Rust and Tauri.</strong>
</p>

<p align="center">
  Built with Rust, Tauri 2, React, and TypeScript.
</p>

<p align="center">
  <a href="https://github.com/xanmoy/kite/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT">
  </a>
  <a href="https://github.com/xanmoy/kite">
    <img src="https://img.shields.io/badge/platform-Linux%20%7C%20Windows%20%7C%20macOS-111827.svg" alt="Platforms">
  </a>
  <a href="https://www.rust-lang.org/">
    <img src="https://img.shields.io/badge/built%20with-Rust-orange.svg" alt="Built with Rust">
  </a>
  <a href="https://tauri.app/">
    <img src="https://img.shields.io/badge/framework-Tauri%202-24c8db.svg" alt="Tauri 2">
  </a>
  <a href="https://react.dev/">
    <img src="https://img.shields.io/badge/frontend-React-61dafb.svg" alt="React">
  </a>
</p>

<p align="center">
  <a href="https://github.com/xanmoy/kite">GitHub</a>
  ·
  <a href="https://github.com/xanmoy/kite/releases">Releases</a>
  ·
  <a href="https://github.com/xanmoy/kite/issues">Issues</a>
  ·
  <a href="https://github.com/xanmoy/kite/discussions">Discussions</a>
</p>

---

## About

**Kite** is a lightweight desktop client for Google Workspace, built with Rust and Tauri.

The project started as a simple Gmail desktop application. Instead of rebuilding Gmail's interface or shipping an entire Chromium browser like a traditional Electron application, Kite uses a native desktop shell around Google's existing web experience.

The long-term goal is to bring the Google Workspace experience into a unified desktop application.

```text
Kite
│
├── Mail
├── Drive
├── Docs
├── Sheets
├── Slides
├── Calendar
├── Meet
├── Contacts
└── Tasks
```

Kite currently focuses on Gmail, with additional Google Workspace services planned for future releases.

---

## Why Kite?

Google Workspace works extremely well in a browser, but a dedicated desktop application can provide a better operating-system experience.

Kite is designed to provide:

- A dedicated desktop window
- Persistent Google sessions
- Native desktop integration
- Lightweight application footprint
- Cross-platform distribution
- Native OS packaging
- Future system tray integration
- Future native notifications
- A Rust-powered native layer

Kite does **not** attempt to recreate Gmail's interface.

Google continues to provide the actual Gmail experience, including:

- Inbox
- Compose
- Search
- Labels
- Settings
- Gmail sidebars
- Google account switching
- Google authentication

Kite focuses on providing the desktop environment around those services.

---

## Features

- Native desktop application
- Gmail WebView
- Persistent Gmail sessions
- Google authentication through Gmail
- Rust native backend
- React + TypeScript frontend
- Lightweight Tauri architecture
- Custom Kite branding
- Cross-platform architecture
- Automated GitHub releases

---

## Supported Platforms

Kite is being developed as a cross-platform desktop application.

| Platform | Package | Status |
|---|---|---|
| Linux | RPM | Available |
| Linux | DEB | Available |
| Linux | Flatpak | In development |
| Linux | Snap | Planned |
| Windows | MSI | In development |
| macOS | DMG | In development |

### Linux

#### Fedora / RHEL

```bash
sudo dnf install ./Kite-*.rpm
```

#### Debian / Ubuntu

```bash
sudo apt install ./Kite-*.deb
```

### Flatpak

Kite's Flatpak application ID is:

```text
com.xanmoy.Kite
```

The Flatpak package is currently being prepared for Flathub.

### Windows

A native Windows MSI installer is planned through the automated GitHub Actions release pipeline.

### macOS

Native DMG packages are planned for:

- Apple Silicon
- Intel Macs

---

## Tech Stack

| Technology | Purpose |
|---|---|
| [Tauri 2](https://tauri.app/) | Desktop application framework |
| [Rust](https://www.rust-lang.org/) | Native application layer |
| [React](https://react.dev/) | Frontend |
| [TypeScript](https://www.typescriptlang.org/) | Frontend language |
| [Vite](https://vite.dev/) | Frontend build tooling |
| WebKitGTK | Linux WebView |

---

## Architecture

```text
                         Kite
                          │
                   ┌──────┴──────┐
                   │   Tauri 2   │
                   └──────┬──────┘
                          │
             ┌────────────┴────────────┐
             │                         │
          React                      Rust
       TypeScript                Native Core
             │                         │
             └────────────┬────────────┘
                          │
                    Google Services
                          │
              ┌───────────┴───────────┐
              │                       │
           Gmail                   Workspace
```

The application is intentionally designed as a native desktop shell rather than a complete reimplementation of Google Workspace.

---

## Development

### Prerequisites

You need:

- Node.js
- npm
- Rust
- Cargo
- Tauri prerequisites for your operating system

Clone the repository:

```bash
git clone https://github.com/xanmoy/kite.git
cd kite
```

Install dependencies:

```bash
npm install
```

Run the development application:

```bash
npm run tauri dev
```

---

## Production Build

Build the application:

```bash
npm run tauri build
```

### Linux RPM and DEB

```bash
npm run tauri build -- --bundles deb,rpm
```

Generated packages:

```text
src-tauri/target/release/bundle/

├── deb/
│   └── Kite_*.deb
│
└── rpm/
    └── Kite-*.rpm
```

---

## Flatpak Development

Kite includes a Flatpak manifest:

```text
flatpak/com.xanmoy.Kite.yml
```

Build locally with:

```bash
flatpak-builder --user --install --force-clean \
  build-dir \
  flatpak/com.xanmoy.Kite.yml
```

Run:

```bash
flatpak run com.xanmoy.Kite
```

---

## Automated Releases

Kite uses GitHub Actions to automate cross-platform releases.

A version tag triggers the release pipeline:

```bash
git tag v0.1.0
git push origin v0.1.0
```

The release pipeline is designed to build:

```text
Kite
│
├── Linux
│   ├── RPM
│   ├── DEB
│   ├── Flatpak
│   └── Snap
│
├── Windows
│   └── MSI
│
└── macOS
    ├── DMG (Apple Silicon)
    └── DMG (Intel)
```

The generated packages are attached automatically to the corresponding GitHub Release.

---

## Roadmap

### Desktop Integration

- [ ] System tray
- [ ] Minimize to tray
- [ ] Native notifications
- [ ] Launch on startup
- [ ] Global keyboard shortcuts
- [ ] Remember window position and size
- [ ] Native external-link handling

### Google Workspace

- [ ] Improved account handling
- [ ] Multiple isolated Gmail sessions
- [ ] Multiple Gmail windows
- [ ] Quick compose shortcut
- [ ] Google Drive
- [ ] Google Docs
- [ ] Google Sheets
- [ ] Google Slides
- [ ] Google Calendar
- [ ] Google Meet
- [ ] Google Contacts
- [ ] Google Tasks

### Distribution

- [x] Fedora RPM
- [x] Debian DEB
- [ ] Flathub
- [ ] Snap Store
- [ ] Windows MSI
- [ ] macOS DMG
- [ ] macOS Apple Silicon
- [ ] macOS Intel

---

## The Story

Kite started with a simple question:

> Why build a Gmail desktop application with Electron when it could be built with Rust?

That question led to Tauri.

What started as a small experiment became a real desktop application with:

```text
Idea
  ↓
Tauri project
  ↓
React + TypeScript
  ↓
Rust native layer
  ↓
Gmail WebView
  ↓
Persistent sessions
  ↓
Native application identity
  ↓
Custom Kite branding
  ↓
RPM + DEB
  ↓
Flatpak
  ↓
Cross-platform release pipeline
```

The first version was called **Gmail Desktop**.

As the project evolved, the vision became much larger than Gmail.

The name **Kite** represents that direction: one lightweight desktop application that can eventually bring the Google Workspace ecosystem together.

---

## Contributing

Contributions are welcome.

Fork the repository:

```bash
git clone https://github.com/xanmoy/kite.git
cd kite
```

Create a branch:

```bash
git checkout -b feature/my-feature
```

Make your changes and test them:

```bash
npm run tauri dev
```

Commit:

```bash
git commit -m "feat: add my feature"
```

Push:

```bash
git push origin feature/my-feature
```

Then open a Pull Request.

---

## License

This project is open source.

See [LICENSE](LICENSE) for the license and distribution terms.

---

## Disclaimer

Kite is an independent open-source project and is **not affiliated with, sponsored by, or endorsed by Google LLC**.

Google, Gmail, Google Drive, Google Docs, Google Sheets, Google Slides, Google Calendar, Google Meet, Google Contacts, and Google Tasks are trademarks of Google LLC.

Kite uses Google's existing web services and does not attempt to impersonate Google's authentication system.

---

## Support the Project

If you find Kite useful:

- Star the repository
- Report bugs
- Suggest features
- Contribute code
- Share the project

<p align="center">
  <strong>Built with Rust and Tauri.</strong>
</p>
