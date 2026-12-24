#!/bin/bash
# Generate cargo-sources.json for Flatpak builds
# Requires: python3 and flatpak-cargo-generator (flatpak-builder-tools)

set -euo pipefail

echo "Generating cargo-sources.json..."

for generator in \
    flatpak-cargo-generator \
    flatpak-cargo-generator.py \
    "$HOME/.local/bin/flatpak-cargo-generator" \
    "$HOME/.local/bin/flatpak-cargo-generator.py"; do
    if command -v "$generator" >/dev/null 2>&1; then
        "$generator" Cargo.lock -o cargo-sources.json
        echo "Generated with $generator"
        exit 0
    fi
done

if [ -f /usr/share/flatpak-builder-tools/cargo/flatpak-cargo-generator.py ]; then
    python3 /usr/share/flatpak-builder-tools/cargo/flatpak-cargo-generator.py Cargo.lock -o cargo-sources.json
    echo "Generated with flatpak-builder-tools"
    exit 0
fi

echo "ERROR: flatpak-cargo-generator not found."
echo ""
echo "Install flatpak-builder-tools:"
echo "  git clone https://github.com/flatpak/flatpak-builder-tools.git"
echo "  install -Dm755 flatpak-builder-tools/cargo/flatpak-cargo-generator.py ~/.local/bin/flatpak-cargo-generator"
echo ""
echo "Or install the Fedora package:"
echo "  sudo dnf install flatpak-builder-tools-cargo"
echo ""
echo "Then run this script again."
exit 1
