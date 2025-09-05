#!/bin/sh
# Setup installer for a new Mac

set -eu

echo "Starting setup..."

# Assuming Xcode is installed, install the command line tools
xcode-select --install
sudo xcodebuild -license accept
echo "Installed Xcode command line tools."

#==================== Homebrew ====================
# Install Homebrew
if ! [ -x "$(command -v brew 2>/dev/null)" ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
  echo "Installed Homebrew."
fi

# Update and upgrade brew, just in case
brew update
brew upgrade

# Install homebrew packages
brew bundle install --file=Brewfile
echo "Installed Homebrew packages."

brew bundle install --file=appstore
echo "Installed Mac App Store applications."

# Using vscode's sync feature instead
# brew bundle install --file=vscode
# echo "Installed Visual Studio Code extensions."

brew cleanup
echo "Finished Homebrewing."

#==================== Defaults ====================

./osx.sh
echo "Configured OSX defaults. Note that some of these changes require a logout/restart to take effect."