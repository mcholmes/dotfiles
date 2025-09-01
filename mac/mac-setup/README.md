# Setup for Mac OSX

## Configuring your Mac

Run `install.sh` which will:

- Install Homebrew and:
  - Brews and casks
  - Apps through the App Store
  - vscode extensions
- Change OSX settings

## Maintaining this repo

### Creating Brewfiles

```bash
# `--force` overwrites the current Brewfile.
brew bundle dump --taps --brews --casks --mas --vscode --file=Brewfile --force

brew bundle dump --mas --file=appstore --force

brew bundle dump --vscode --file=vscode --force
```

### OSX settings

There's no easy way of extracting what has changed, but `defaults read` will extract everything for you to search through.