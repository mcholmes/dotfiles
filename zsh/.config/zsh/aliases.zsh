alias zconf="open $ZDOTDIR"

# Easier navigation
alias ..="cd .."
alias ...="cd ../.."

# Shortcuts
alias home="cd ~" 
alias projects="cd ~/projects"
alias downloads="cd ~/Downloads"
alias desktop="cd ~/Desktop"

# File listing
alias l="eza --tree --level=1" # could also use `eza --oneline` but the tree style is nice
alias l2="eza --tree --level=2"
alias l3="eza --tree --level=3"
alias la="eza -lh --icons --git -a --no-user --group-directories-first" # List all, colorized, long format
alias ld="la --only-dirs" # Only directories

# Easier directory creation
alias mkcd="mkd"

# File manipulation
alias rmr="rm -r"

# Git
alias gc="git commit -m"

# Code editor
alias withcode="EDITOR='code -w'"

# Unity Gateway
alias ccode="ug claude"
alias ugpi="ug pi --model databricks/system.ai.glm-5-3"
alias pi=ugpi

# Octo CLI
alias uro="uv run octo"
