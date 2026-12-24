# Internet Speed Monitor

# Build & Update

## Requirements

- Rust 1.93+ (the crate uses edition 2024)
- A working COSMIC/Wayland session
- `iw` for Wi-Fi SSID, signal, and link speed

## Build release

`Cargo.lock` is committed, so use `--locked` for a reproducible build.

```bash
cargo build --release --locked
```

## Install / Update

Uses `pkexec` with absolute paths to avoid working directory issues.

```bash
pkexec install -m 755 "$PWD/target/release/internet-speed-monitor" /usr/bin/internet-speed-monitor
pkexec cp "$PWD/internet-speed-monitor.desktop" /usr/share/applications/
```

## Quick rebuild + update

```bash
cargo build --release --locked && \
pkexec install -m 755 "$PWD/target/release/internet-speed-monitor" /usr/bin/internet-speed-monitor && \
pkexec cp "$PWD/internet-speed-monitor.desktop" /usr/share/applications/
```

## Add to panel

COSMIC Settings → Desktop → Panel → Add applet.

Panel may need a restart (`killall cosmic-panel`) or a log out/in to pick up the new applet.

## Flatpak

The manifest is `io.github.AceMythos.cosmic-ext-applet-internet-speed-monitor.json`.
Install `flatpak`, `flatpak-builder`, `com.system76.Cosmic.BaseApp//stable`, and
the `org.freedesktop.Sdk` + `org.freedesktop.Sdk.Extension.rust-stable` 25.08
extensions from Flathub, then build and install:

```bash
flatpak-builder --user --install --force-clean .flatpak-builder \
    io.github.AceMythos.cosmic-ext-applet-internet-speed-monitor.json
```

When `Cargo.lock` changes, regenerate `cargo-sources.json` before building:

```bash
./generate-flatpak-sources.sh
```
