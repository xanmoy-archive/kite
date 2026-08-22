# Gmail Desktop

A lightweight, open-source Gmail desktop client built with **Tauri 2, Rust, React, and TypeScript**.

Gmail Desktop brings Gmail into a dedicated native application while keeping the familiar Gmail web experience.

## ✨ Features

* 🖥️ Native desktop application
* 📧 Full Gmail web experience
* 🔐 Google authentication handled by Gmail
* 💾 Persistent Gmail sessions
* ⚡ Lightweight compared with Electron-based applications
* 🦀 Rust-powered native backend
* ⚛️ React + TypeScript frontend
* 🐧 Linux support
* 📦 RPM and DEB packages
* 🔄 Automated GitHub Releases
* 🎨 Custom application icon

## 🛠️ Tech Stack

| Technology                                    | Purpose                       |
| --------------------------------------------- | ----------------------------- |
| [Tauri 2](https://tauri.app/)                 | Desktop application framework |
| [Rust](https://www.rust-lang.org/)            | Native application layer      |
| [React](https://react.dev/)                   | Frontend                      |
| [TypeScript](https://www.typescriptlang.org/) | Frontend language             |
| [Vite](https://vite.dev/)                     | Frontend build tooling        |
| WebKitGTK                                     | Linux WebView                 |
| Gmail                                         | Email interface               |

## 📦 Installation

### Fedora / RHEL

Download the latest `.rpm` package from the project's GitHub Releases page and install it with:

```bash
sudo dnf install ./Gmail-Desktop-*.rpm
```

### Debian / Ubuntu

Download the latest `.deb` package and install:

```bash
sudo apt install ./Gmail-Desktop-*.deb
```

## 🚀 Development

### Prerequisites

You need:

* Node.js
* npm
* Rust
* Cargo
* Tauri prerequisites for your operating system

Clone the repository:

```bash
git clone https://github.com/Xanmoy/gmail.git
cd gmail
```

Install dependencies:

```bash
npm install
```

Start the development application:

```bash
npm run tauri dev
```

### Production Build

Build the application:

```bash
npm run tauri build
```

Build only Linux RPM and DEB packages:

```bash
npm run tauri build -- --bundles deb,rpm
```

Generated packages can be found under:

```text
src-tauri/target/release/bundle/
├── deb/
├── rpm/
└── ...
```

## 🏗️ Architecture

```text
                 Gmail Desktop
                       │
                ┌──────┴──────┐
                │    Tauri    │
                │      2      │
                └──────┬──────┘
                       │
              ┌────────┴────────┐
              │                 │
           React              Rust
        TypeScript          Native Core
              │                 │
              └────────┬────────┘
                       │
                 Gmail WebView
                       │
                       ▼
                mail.google.com
```

Gmail Desktop intentionally does **not** recreate Gmail's interface.

Gmail continues to provide:

* Inbox
* Compose
* Search
* Labels
* Settings
* Gmail sidebars
* Google account switching
* Google authentication

The desktop application focuses on providing the native desktop experience around Gmail.

## 🔄 Automated Releases

Releases are built automatically using GitHub Actions.

Creating and pushing a version tag:

```bash
git tag v0.1.0
git push origin v0.1.0
```

triggers the release workflow.

GitHub Actions builds:

```text
Gmail Desktop
├── .rpm
└── .deb
```

and attaches the resulting packages to the GitHub Release automatically.

## 🗺️ Roadmap

### Desktop Integration

* [ ] System tray
* [ ] Minimize to tray
* [ ] Native notifications
* [ ] Launch on startup
* [ ] Global keyboard shortcuts
* [ ] Remember window position and size
* [ ] Native external-link handling

### Gmail Integration

* [ ] Improved account handling
* [ ] Multiple isolated Gmail sessions
* [ ] Multiple Gmail windows
* [ ] Quick compose shortcut
* [ ] Notification → email navigation

### Distribution

* [x] Fedora RPM
* [x] Debian DEB
* [ ] AppImage
* [ ] Flatpak
* [ ] Snap
* [ ] Windows installer
* [ ] macOS DMG

## 🤝 Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a branch:

```bash
git checkout -b feature/my-feature
```

3. Make your changes.
4. Test the application:

```bash
npm run tauri dev
```

5. Commit your changes:

```bash
git commit -m "feat: add my feature"
```

6. Push your branch:

```bash
git push origin feature/my-feature
```

7. Open a Pull Request.

## 📄 License

This project is open source.

See the repository license for the terms under which the project can be used, modified, and distributed.

## ⚠️ Disclaimer

Gmail Desktop is an independent open-source project and is **not affiliated with, sponsored by, or endorsed by Google LLC**.

Gmail and Google are trademarks of Google LLC.

The application uses Gmail's existing web interface and does not attempt to reproduce or impersonate Google's branding or authentication system.

## ⭐ Support the Project

If you find Gmail Desktop useful, consider:

* ⭐ Starring the repository
* 🐛 Reporting bugs
* 💡 Suggesting features
* 🔧 Contributing code
* 📢 Sharing the project

---

**Built with Rust 🦀 + Tauri ⚡ + React ⚛️**
