# Initialize rustup-init if never done before
if test -d "$HOME/.rustup/toolchains"; then
    # rustup is updated via homebrew
    # NO need for 'rustup self update'
    #
    # Only install missing toolchains. `rustup toolchain install` checks for
    # updates over the network on every call, which made every new shell hit
    # the network.
    _rustup_toolchains="$(rustup toolchain list 2>/dev/null)"
    for name in stable beta nightly; do
        [[ "$_rustup_toolchains" == *"$name-"* ]] \
            || rustup toolchain install --no-self-update "$name" 1>/dev/null 2>&1
    done
    unset _rustup_toolchains
else
    # Install/update default toolchain
    rustup-init -y --verbose
fi
