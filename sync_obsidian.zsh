#!/bin/zsh

# === Config ===
VAULT_DIR="$HOME/Obsidian"
DRIVE_DIR="$HOME/Library/CloudStorage/GoogleDrive-mike.holmes89@gmail.com/My Drive/ObsidianBackup"

# === Safety checks ===
if [[ ! -d "$VAULT_DIR" ]]; then
  echo "❌ Vault directory not found: $VAULT_DIR"
  exit 1
fi

if [[ ! -d "$DRIVE_DIR" ]]; then
  echo "⚠️ Drive directory not found, creating: $DRIVE_DIR"
  mkdir -p "$DRIVE_DIR"
fi

# === Sync ===
echo "🔄 Syncing Obsidian vault to Google Drive..."
rsync -av --delete --exclude='.git' "$VAULT_DIR/" "$DRIVE_DIR/"

if [[ $? -eq 0 ]]; then
  echo "✅ Sync complete."
else
  echo "❌ Sync failed."
  exit 1
fi
