### This file runs login-time setup (ssh-agent, PATH tweaks)

# Homebrew setup
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
