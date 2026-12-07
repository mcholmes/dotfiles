### This file configures interactive shells (aliases, prompts, shell options, keybindings)

## Set path
export PATH="$HOME/.local/bin:$PATH"
# Or use this instead to be more specific:
# export PATH="$HOME/.local/bin:$HOME/bin:/opt/homebrew/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/bin:/usr/sbin:/sbin"


## Load custom aliases and functions (ZSH-compatible way)
# Skip if running in VS Code terminal to prevent issues
# if [[ "$TERM_PROGRAM" != "vscode" ]] && [[ -n "$PS1" ]]; then
source $ZDOTDIR/aliases.zsh
source $ZDOTDIR/functions.zsh
# fi

# Load ZSH autocompletion
[[ -f /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]] && source /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh

# Load Starship
eval "$(starship init zsh)"

# Load Atuin
eval "$(atuin init zsh)"

# Load zsh-autosuggestions (inline suggestions; right-arrow accepts)
# `atuin init` above registers an "atuin" strategy, so suggestions come from Atuin history
# Must come after widgets are bound (e.g. by Atuin above)
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# 1password plugins (e.g. AWS)
[ -f "$HOME/.config/op/plugins.sh" ] && source "$HOME/.config/op/plugins.sh"

# Docker (Colima)
export DOCKER_HOST="unix://$HOME/.config/colima/default/docker.sock"

# pnpm
export PNPM_HOME="/Users/mike.holmes/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
