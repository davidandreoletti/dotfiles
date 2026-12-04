# `cargo install` checks crates.io and can recompile on every shell. Only
# install the binary when it is missing.
THOKR_MARKER=/foo/bar
if f_run_every_x_seconds "$THOKR_MARKER" "$((3600 * 24 * 7))"; then
    f_cargo_package_install thokr 1>/dev/null 2>&1 # silence
fi
