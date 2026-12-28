# homebrew.sh
# Loaded before compinit (see zsh.nix), so that Homebrew completions are found

# Homebrew
# Static version of `brew shellenv`, which would start a subprocess in every shell
export HOMEBREW_PREFIX="${HOME}/.homebrew"
export HOMEBREW_CELLAR="${HOMEBREW_PREFIX}/Cellar"
export HOMEBREW_REPOSITORY="${HOMEBREW_PREFIX}"
typeset -U path fpath
path=("${HOMEBREW_PREFIX}/bin" "${HOMEBREW_PREFIX}/sbin" $path)
fpath=("${HOMEBREW_PREFIX}/share/zsh/site-functions" $fpath)
[[ -z "${MANPATH-}" ]] || export MANPATH=":${MANPATH#:}"
export INFOPATH="${HOMEBREW_PREFIX}/share/info:${INFOPATH:-}"
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSECURE_REDIRECT=1
export HOMEBREW_CASK_OPTS="--require-sha"
export HOMEBREW_FORCE_BREWED_CURL=1

