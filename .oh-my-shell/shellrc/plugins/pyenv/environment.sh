# Python version manager on macOS
# - https://opensource.com/article/19/5/python-3-default-mac
export PYENV_ROOT="$HOME/.pyenv"
export PYENV_SHELL="$SHELL_NAME"

# `pyenv init --path` only ensures the shims directory is first in PATH, but
# does so by spawning bash and walking PATH on every shell. Do it directly;
# path_prepend also keeps the entry deduplicated.
path_prepend "${PYENV_ROOT}/shims"

# `pyenv virtualenv-init` emits a static chpwd hook. Generating it spawns
# pyenv/python (~80 ms per shell), so cache the generated hook and only
# regenerate it when one of the pyenv binaries changes.
if command_exists pyenv-virtualenv-init; then
    _pyenv_virtualenv_init_cache="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-shell/pyenv-virtualenv-init.zsh"
    if [[ ! -s "$_pyenv_virtualenv_init_cache" \
        || "$(command -v pyenv)" -nt "$_pyenv_virtualenv_init_cache" \
        || "$(command -v pyenv-virtualenv-init)" -nt "$_pyenv_virtualenv_init_cache" ]]; then
        mkdir -p "$(dirname "$_pyenv_virtualenv_init_cache")"
        pyenv virtualenv-init - "$SHELL_NAME" | sed 's/precmd/chpwd/g' >"$_pyenv_virtualenv_init_cache"
    fi
    source "$_pyenv_virtualenv_init_cache"
    unset _pyenv_virtualenv_init_cache
fi
