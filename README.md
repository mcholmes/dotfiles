# Dotfiles

Version control for Mac setup.

## Usage
Pull the repository and its submodules...

```bash
git clone git@github.com:mcholmes/dotfiles.git ~
cd dotfiles
stow --target=$HOME zsh git # plus whatever else you'd like
```

## Maintenance

To keep the dotfiles up to date, without local changes:

```bash
git pull
```

If there are local changes, you'll have to stash them first before pulling.

## Credits

Inspired (/copied) from Curtis Bridges' setup: https://github.com/curtisbridges/dotfiles/
