# NOTE: goenv from brew is outdated: https://github.com/syndbg/goenv/issues/238
# Installation: https://github.com/syndbg/goenv/issues/80#issuecomment-833937585
#  -> brew install goenv --HEAD || brew upgrade goenv --fetch-HEAD

# Load goenv shims.
# `goenv init -` prints a static script, so cache it instead of spawning goenv
# (via python) on every shell. Regenerate only when the binary changes.
_goenv_init_cache="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-shell/goenv-init.sh"
if [[ ! -s "$_goenv_init_cache" ]] \
    || [[ "$(command -v goenv)" -nt "$_goenv_init_cache" ]]; then
    mkdir -p "$(dirname "$_goenv_init_cache")"
    goenv init - >"$_goenv_init_cache"
fi
source "$_goenv_init_cache"
unset _goenv_init_cache

# Let goenv manager append GOPATH to path using ~/.goenvrc
#path_append "$GOROOT"
#path_append "$GOPATH"
