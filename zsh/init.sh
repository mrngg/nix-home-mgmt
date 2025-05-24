# init.sh

# zsh
setopt interactivecomments

# Homebrew
eval "$(${HOME}/.homebrew/bin/brew shellenv)"
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSECURE_REDIRECT=1
export HOMEBREW_CASK_OPTS="--require-sha"
export HOMEBREW_FORCE_BREWED_CURL=1

# SDKMAN!
source "${HOME}/.sdkman/bin/sdkman-init.sh"

