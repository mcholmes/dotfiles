#!/usr/bin/env zsh
# Interactive dotfiles bootstrap script with per-file conflict resolution
set -euo pipefail

cd "$(dirname "$0")"

PACKAGES=(stow git zsh karabiner rectangle)

for package in "${PACKAGES[@]}"; do
    echo "✨ Bootstrapping $package..."
    stow -v "$package" --target "$HOME"
done

echo "✨ Dotfiles bootstrap complete!"

# TODO: ssh, docker, sqlmesh
# TODO: not yet installed: atuin (history)  