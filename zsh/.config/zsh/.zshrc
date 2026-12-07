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

# Load zsh-autocomplete (live completion menu). It sets up the completion system itself,
# so there is no compinit call here. Must come before any compdef.
[[ -f /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]] && source /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh

# Load Starship
eval "$(starship init zsh)"

# Load Atuin
eval "$(atuin init zsh)"

# Load zsh-autosuggestions (inline history suggestions; key bindings below)
# `atuin init` above registers an "atuin" strategy, so suggestions come from Atuin history
# Must come after widgets are bound (e.g. by Atuin above)
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Right-arrow accepts the next word of the suggestion, Tab accepts the whole suggestion.
# With no suggestion at the end of the line they behave as normal: Right moves the cursor and
# Tab completes with zsh-autocomplete's own Tab widget (complete-word).
_suggestion_showing() { (( CURSOR == $#BUFFER )) && [[ -n $POSTDISPLAY ]] }
_right_accept_word_or_move() {
  if _suggestion_showing; then zle forward-word; else zle forward-char; fi
}
_tab_accept_or_complete() {
  if _suggestion_showing; then zle autosuggest-accept; else zle complete-word; fi
}
zle -N _right_accept_word_or_move
zle -N _tab_accept_or_complete
bindkey '^[[C' _right_accept_word_or_move
bindkey '^[OC' _right_accept_word_or_move
bindkey '^I' _tab_accept_or_complete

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
