if command_exists "rustup"; then
    # `rustup default stable` spawns rustup and can touch the toolchain on every
    # shell (~40 ms). Only set it when the recorded default is not stable.
    _rustup_settings="$HOME/.rustup/settings.toml"
    if ! test -f "$_rustup_settings" || ! grep -q '^default_toolchain = "stable' "$_rustup_settings"; then
        rustup default stable 1>/dev/null 2>&1 # silence
    fi
    unset _rustup_settings
fi
