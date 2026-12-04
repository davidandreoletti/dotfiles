export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

# `starship init` prints a static init script. Cache it so each shell only
# sources the script instead of spawning starship, and regenerate it when the
# starship binary is upgraded.
_starship_init_cache="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-shell/starship-init.zsh"
if ! test -s "$_starship_init_cache" || test "$(command -v starship)" -nt "$_starship_init_cache"; then
    mkdir -p "$(dirname "$_starship_init_cache")"
    starship init "$SHELL_NAME" >"$_starship_init_cache"
fi
source "$_starship_init_cache"
unset _starship_init_cache
