#!/usr/bin/env zsh
# Interactive dotfiles bootstrap script with per-file conflict resolution
set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"
BACKUP_DIR="$HOME/dotfiles-backup"
GITIGNORE_TEMPLATE_DIR="$DOTFILES_DIR/git/gitignore_templates"

cd "$DOTFILES_DIR"

PACKAGES=(git zsh)



generate_gitignore_templates() {
    echo "Fetching gitignore templates..."
    BASE_URL="https://raw.githubusercontent.com/github/gitignore/main"

    # Add to these as needed
    curl -s -o "$GITIGNORE_TEMPLATE_DIR/macOS.gitignore"        "$BASE_URL/Global/macOS.gitignore"
    curl -s -o "$GITIGNORE_TEMPLATE_DIR/Python.gitignore"       "$BASE_URL/Python.gitignore"
    curl -s -o "$GITIGNORE_TEMPLATE_DIR/Terraform.gitignore"    "$BASE_URL/Terraform.gitignore"
}

combine_gitignores() {
    echo "Combining gitignore templates..."
    if [[ ! -d "$GITIGNORE_TEMPLATE_DIR" ]]; then
        echo "Template directory $GITIGNORE_TEMPLATE_DIR does not exist! Skipping gitignore generation."
        return
    fi

    # Combine and remove duplicates
    awk '!/^($|#)/ && !seen[$0]++' "$GITIGNORE_TEMPLATE_DIR"/*.gitignore > "$DOTFILES_DIR/git/.gitignore_global"
    echo "✅ Global gitignore updated"
}

if [[ " ${PACKAGES[*]} " =~ " git " ]]; then
    generate_gitignore_templates
    combine_gitignores
fi

for pkg in "${PACKAGES[@]}"; do
  echo "Stowing $pkg..."
  stow -v "$pkg" --target="$HOME"
done

echo "✨ Dotfiles bootstrap complete!"