<!-- TODO:  update instructions with mac setup -->

# 🏡 Dotfiles

Configurations for my Mac, managed by git and [GNU Stow](https://www.gnu.org/software/stow).

## 📦 Installation

Clone the repository and give execute permissions to the bootstrap script.

```bash
git clone git@github.com:mcholmes/dotfiles.git ~
cd ~/dotfiles
chmod +x ./bootstrap.sh
```

## 🚀 Usage

Either run everything:

```bash
./bootstrap.sh
```

Or selectively run:

```bash
stow -v zsh git karabiner # plus whatever else you'd like
```

## ⚙️ Maintenance

To reset based on the remote repo:

```bash
git pull
```

If there are local changes, you'll have to stash them first before pulling.

## 📝 Credits

Inspired (/copied) from Curtis Bridges' setup: https://github.com/curtisbridges/dotfiles/

