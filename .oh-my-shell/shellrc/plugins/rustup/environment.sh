if command_exists "rustup"; then
    # Output looks like: "stable-x86_64-unknown-linux-gnu (default)"
    # or "no default toolchain configured" if none is set.
    current="$(rustup default 2>/dev/null | awk '{print $1}')"
    case "$current" in
        stable|stable-*)
            # default toolchain is already stable
            :
            ;;
        *)
            rustup default stable
            ;;
    esac
fi
