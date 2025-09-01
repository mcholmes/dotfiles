#!/usr/bin/env zsh
# Interactive dotfiles bootstrap script with per-file conflict resolution
set -euo pipefail

cd "$(dirname "$0")"

PACKAGES=(git zsh karabiner)

for package in "${PACKAGES[@]}"; do
    echo "✨ Bootstrapping $package..."
    stow -v "$package" --target "$HOME"
done

echo "✨ Dotfiles bootstrap complete!"

# TODO: ssh, docker, sqlmesh, karabiner, rectangle
# TODO: use atuin for history?
# This guy's is great - https://github.com/curtisbridges/dotfiles/tree/main