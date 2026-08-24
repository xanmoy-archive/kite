<p align="center">
  <img src="https://github.com/xanmoy/kite/blob/main/icon.png" alt="Kite Logo" width="96">
</p>

<h1 align="center">Kite</h1>

<p align="center">
  <strong>A lightweight desktop Gmail client built with Rust and Tauri.</strong>
</p>

<p align="center">
  Fast, lightweight, cross-platform, and built for the desktop.
</p>

<p align="center">
  <a href="https://github.com/xanmoy/kite/releases">
    <img src="https://img.shields.io/github/v/release/xanmoy/kite?display_name=tag&sort=semver" alt="Latest Release">
  </a>
  <a href="https://github.com/xanmoy/kite/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="License: MIT">
  </a>
  <a href="https://github.com/xanmoy/kite">
    <img src="https://img.shields.io/badge/platform-Linux%20%7C%20Windows%20%7C%20macOS-111827.svg" alt="Platforms">
  </a>
  <a href="https://www.rust-lang.org/">
    <img src="https://img.shields.io/badge/built%20with-Rust-orange.svg" alt="Rust">
  </a>
  <a href="https://tauri.app/">
    <img src="https://img.shields.io/badge/framework-Tauri%202-24c8db.svg" alt="Tauri 2">
  </a>
  <a href="https://react.dev/">
    <img src="https://img.shields.io/badge/frontend-React-61dafb.svg" alt="React">
  </a>
</p>

<p align="center">
  <a href="https://github.com/xanmoy/kite">GitHub</a> ·
  <a href="https://github.com/xanmoy/kite/releases">Releases</a> ·
  <a href="https://github.com/xanmoy/kite/issues">Issues</a> ·
  <a href="https://github.com/xanmoy/kite/discussions">Discussions</a>
</p>

---

## 🪁 About Kite

**Kite** is a lightweight desktop client for Gmail, built with **Rust, Tauri 2, React, and TypeScript**.

Kite provides a dedicated desktop environment for Gmail without attempting to recreate Gmail's interface.

Instead, Kite wraps Google's existing web experience inside a native desktop application and adds the foundation for deeper desktop integration.

The project began as a simple Gmail desktop application and is gradually evolving toward a complete desktop mail client.

### Current vision

```text
                         Kite
                          │
                          ▼
                    Desktop Mail
                          │
          ┌───────────────┼───────────────┐
          ▼               ▼               ▼
        Gmail           Accounts        Desktop
                                        Integration
```

The current release focuses on Gmail. The long-term goal is to evolve Kite into a proper desktop mail client with deeper native functionality rather than remaining only a Gmail web wrapper.

### ✨ Current Features

- 🪁 Native Kite desktop application
- 📬 Gmail web experience
- 🔐 Google authentication through Gmail
- 💾 Persistent Gmail sessions
- ⚡ Lightweight Tauri architecture
- 🦀 Rust native layer
- ⚛️ React + TypeScript frontend
- 🖥️ Cross-platform application architecture
- 🔔 Native notification foundation
- 🎨 Custom Kite branding and application icon
- 📦 Native Linux packages
- 🚀 Automated cross-platform releases
- ☁️ Cloudsmith package distribution

Kite intentionally does not reimplement Gmail's UI. Google continues to provide:

- Inbox
- Compose
- Search
- Labels
- Settings
- Gmail sidebars
- Google account authentication
- Google account switching

Kite provides the desktop environment around that experience.

---

## 📦 Installation

### Linux

Kite currently provides native DEB and RPM packages. The package distribution infrastructure is powered by [Cloudsmith](https://cloudsmith.io/).

#### Debian / Ubuntu

Configure the Kite repository:

```bash
curl -1sLf \
  'https://dl.cloudsmith.io/public/xanmoy/kite/setup.deb.sh' \
  | sudo -E bash
```

Update package metadata:

```bash
sudo apt update
```

Install Kite:

```bash
sudo apt install kite
```

The APT installation has been tested on:

- Ubuntu 24.04
- Debian 12

#### Fedora

Configure the Kite RPM repository:

```bash
curl -1sLf \
  'https://dl.cloudsmith.io/public/xanmoy/kite/setup.rpm.sh' \
  | sudo -E bash
```

Then install:

```bash
sudo dnf install kite
```

The DNF installation has been tested on:

- Fedora 44

> **Note:** The current RPM is not guaranteed to work on every RPM-based distribution. Linux desktop applications depend on system libraries such as WebKitGTK. Other distributions may require additional compatibility work.

---

## 📦 Cloudsmith

Kite's Linux packages are distributed through [Cloudsmith](https://cloudsmith.io/) under the repository `xanmoy/kite`.

Cloudsmith provides:

```text
                    Kite Release
                         │
                         ▼
                  GitHub Actions
                         │
                 ┌───────┴───────┐
                 ▼               ▼
               .deb            .rpm
                 │               │
                 └───────┬───────┘
                         ▼
                     Cloudsmith
                     xanmoy/kite
                         │
                  ┌──────┴──────┐
                  ▼             ▼
                APT            DNF
                  │             │
                  ▼             ▼
               Ubuntu        Fedora
               Debian
```

Packages are automatically published as part of the release pipeline.

---

## 🐧 Linux Support

| Distribution         | Package | Installation      | Status                              |
|-----------------------|---------|--------------------|--------------------------------------|
| Fedora 44             | RPM     | `dnf install kite` | ✅ Tested                            |
| Ubuntu 24.04          | DEB     | `apt install kite` | ✅ Tested                            |
| Debian 12             | DEB     | `apt install kite` | ✅ Tested                            |
| CentOS Stream 9       | RPM     | —                  | ⚠️ WebKitGTK compatibility           |
| openSUSE Tumbleweed   | RPM     | —                  | ⚠️ Repository setup compatibility    |

Kite currently targets modern desktop Linux environments where the required WebKitGTK runtime is available. We are intentionally not claiming universal Linux distribution support yet.

---

## 📦 Snap

Kite has a Snap package configuration. The Snap Store name reserved for the project is `kite-desktop`.

Snap distribution is currently being prepared.

```text
Snap Store
    │
    └── kite-desktop
            │
            └── Coming soon
```

Snap installation will be documented here once the package is published and available to users.

---

## 📦 Flatpak

Kite includes a Flatpak manifest at `flatpak/com.xanmoy.Kite.yml`.

Application ID: `com.xanmoy.Kite`

The Flatpak can currently be built and tested locally.

Build:

```bash
flatpak-builder \
  --user \
  --install \
  --force-clean \
  build-dir \
  flatpak/com.xanmoy.Kite.yml
```

Run:

```bash
flatpak run com.xanmoy.Kite
```

Flathub publication is planned for a future release.

---

## 🪟 Windows

Windows builds are generated automatically through GitHub Actions.

The planned distribution format is **MSI**. Windows releases will be attached to GitHub Releases.

---

## 🍎 macOS

macOS builds are generated for:

- Apple Silicon
- Intel Macs

The distribution format is **DMG**. Both architectures are built independently by the release pipeline and attached to GitHub Releases.

---

## 🛠️ Tech Stack

| Technology      | Purpose                          |
|------------------|-----------------------------------|
| Tauri 2          | Desktop application framework     |
| Rust             | Native application layer          |
| React            | Frontend                          |
| TypeScript       | Frontend language                 |
| Vite             | Frontend tooling                  |
| WebKitGTK        | Linux web rendering               |
| Cloudsmith       | Linux package distribution        |
| GitHub Actions   | Automated builds and releases     |

---

## 🏗️ Architecture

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
        TypeScript                 Native Layer
              │                         │
              └────────────┬────────────┘
                           │
                           ▼
                    Google Services
                           │
                           ▼
                         Gmail
```

Kite is intentionally designed as a native desktop shell around Google's web experience rather than a complete reimplementation of Gmail. The architecture is intended to evolve as Kite becomes a more capable desktop mail client.

---

## 💻 Development

### Prerequisites

You will need:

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

Start the development application:

```bash
npm run tauri dev
```

### 🔨 Production Build

Build Kite:

```bash
npm run tauri build
```

Build Linux DEB and RPM packages:

```bash
npm run tauri build -- --bundles deb,rpm
```

Packages are generated under:

```text
src-tauri/target/release/bundle/
├── deb/
│   └── *.deb
└── rpm/
    └── *.rpm
```

### 🧪 Flatpak Development

Build the Flatpak locally:

```bash
flatpak-builder \
  --user \
  --install \
  --force-clean \
  build-dir \
  flatpak/com.xanmoy.Kite.yml
```

Run:

```bash
flatpak run com.xanmoy.Kite
```

---

## 🚀 Releases

Kite uses an automated release pipeline through GitHub Actions. Releases are triggered by version tags.

Version management is automated through `scripts/release.sh`.

For example, to create the next patch release:

```bash
./scripts/release.sh patch
```

The release script handles the project version updates and release tag workflow. The resulting tag triggers GitHub Actions.

```text
./scripts/release.sh patch
             │
             ▼
       Version update
             │
             ▼
          Git tag
             │
             ▼
       GitHub Actions
             │
     ┌───────┼────────┐
     ▼       ▼        ▼
   Linux   Windows   macOS
   DEB/RPM   MSI      DMG
     │
     ▼
 Cloudsmith
     │
     ├── DEB
     └── RPM
```

---

## ⚙️ GitHub Actions

The release workflow builds Kite for multiple platforms.

**Linux**
```text
Ubuntu runner
     │
     ├── DEB
     └── RPM
```

**Windows**
```text
Windows runner
     │
     └── MSI
```

**macOS**
```text
macOS ARM64 runner
     │
     └── DMG

macOS Intel runner
     │
     └── DMG
```

The Linux packages are then published to Cloudsmith. The completed artifacts are also attached to the corresponding GitHub Release.

---

## ⚠️ Current Limitations

Kite is still an early-stage project. Current limitations include:

- Gmail is currently the primary supported service.
- The application is still fundamentally a Gmail web client.
- Full native mail functionality is not implemented yet.
- Advanced account management is still evolving.
- Linux compatibility depends on system WebKitGTK libraries.
- Not every RPM-based Linux distribution is currently supported.
- Snap publication is not complete.
- Flathub publication is not complete.
- Windows and macOS distribution is still being finalized.
- Native desktop integrations are still under development.

Kite should currently be considered early-stage software.

---

## 🗺️ Roadmap

### 📨 Toward a Real Desktop Mail Client

The long-term goal is to evolve Kite from a Gmail desktop wrapper into a proper desktop mail application.

**Mail**
- [ ] Native mailbox architecture
- [ ] Unified inbox
- [ ] Multiple mail accounts
- [ ] Account isolation
- [ ] Native compose
- [ ] Native message rendering
- [ ] Attachments
- [ ] Search
- [ ] Labels and folders
- [ ] Draft management
- [ ] Offline support

**Desktop Integration**
- [ ] System tray
- [ ] Minimize to tray
- [ ] Native notifications
- [ ] Launch on startup
- [ ] Global keyboard shortcuts
- [ ] Remember window position and size
- [ ] Native external-link handling
- [ ] OS-level mail integration

**Google Integration**
- [ ] Multiple Gmail accounts
- [ ] Improved Google authentication
- [ ] Google Drive integration
- [ ] Google Calendar integration
- [ ] Google Meet integration
- [ ] Google Contacts integration
- [ ] Google Tasks integration

**Distribution**
- [x] Fedora RPM
- [x] Debian DEB
- [x] Cloudsmith repository
- [x] Automated Linux package publishing
- [ ] Flathub
- [ ] Snap Store
- [x] Windows MSI
- [x] macOS DMG
- [x] Apple Silicon release
- [x] Intel macOS release

---

## 📁 Project Structure

```text
kite/
│
├── src/
│   ├── frontend
│   └── ...
│
├── src-tauri/
│   ├── src/
│   ├── icons/
│   ├── Cargo.toml
│   └── tauri.conf.json
│
├── flatpak/
│   ├── com.xanmoy.Kite.yml
│   └── com.xanmoy.Kite.desktop
│
├── snap/
│   ├── snapcraft.yaml
│   └── local/
│
├── scripts/
│   └── release.sh
│
├── .github/
│   └── workflows/
│
├── package.json
├── README.md
└── LICENSE
```

---

## 🤝 Contributing

Contributions are welcome.

Clone the repository:

```bash
git clone https://github.com/xanmoy/kite.git
cd kite
```

Create a feature branch:

```bash
git checkout -b feature/my-feature
```

Run Kite locally:

```bash
npm run tauri dev
```

Make your changes, test them, and commit:

```bash
git add .
git commit -m "feat: add my feature"
```

Push your branch:

```bash
git push origin feature/my-feature
```

Then open a Pull Request.

For bugs and feature requests, use the [GitHub Issues](https://github.com/xanmoy/kite/issues) page.

---

## 📄 License

Kite is open source and distributed under the MIT License. See [LICENSE](LICENSE) for the complete license text.

---

## ⚠️ Disclaimer

Kite is an independent open-source project and is not affiliated with, sponsored by, or endorsed by Google LLC.

Google, Gmail, Google Drive, Google Docs, Google Sheets, Google Slides, Google Calendar, Google Meet, Google Contacts, and Google Tasks are trademarks of Google LLC.

Kite uses Google's existing web services and does not attempt to impersonate Google's authentication system.

---

## 🪁 Support Kite

If you find Kite useful:

- ⭐ Star the repository
- 🐛 Report bugs
- 💡 Suggest features
- 🧑‍💻 Contribute code
- 📣 Share the project

<p align="center">
  <strong>Built with Rust, Tauri, React, and TypeScript.</strong>
</p>
<p align="center">🪁</p>