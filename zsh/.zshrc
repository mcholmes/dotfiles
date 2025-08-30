### This file configures interactive shells (aliases, prompts, shell options, keybindings)

## Set path
export PATH="$HOME/.local/bin:$PATH"
# Or use this instead to be more specific:
# export PATH="$HOME/.local/bin:$HOME/bin:/opt/homebrew/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/bin:/usr/sbin:/sbin"


## Load custom aliases and functions (ZSH-compatible way)
# Skip if running in VS Code terminal to prevent issues
# if [[ "$TERM_PROGRAM" != "vscode" ]] && [[ -n "$PS1" ]]; then
    for file in ~/.{aliases,functions,extra}; do
        [[ -r "$file" && -f "$file" ]] && source "$file"
    done
    unset file
# fi

# Load ZSH autocompletion
[[ -f /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]] && source /opt/homebrew/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh