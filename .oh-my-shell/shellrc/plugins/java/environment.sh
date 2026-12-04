if is_macos; then
    FIND_BIN="/usr/bin/find"

    if DEFAULT_JAVA_HOME="$(/usr/libexec/java_home 2>/dev/null)" && test -n "$DEFAULT_JAVA_HOME"; then
        :
    else
        # Since macOS 13+, java is not installed by default
        # Use homebrew's java as system java
        DEFAULT_JAVA_HOME="$HOMEBREW_PREFIX/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
    fi

    ########################################################
    # IMPORTANT: jenv's initialization unsets JAVA_HOME.
    # User is expected to set it via jenv
    ########################################################
    #
    # 1. Export JAVA_HOME for GUI/shell applications
    # Java version used: most recent installed
    # launchd keeps environment variables between shells, so only update it
    # when the value actually changed.
    if test "$(launchctl getenv JAVA_HOME)" != "$DEFAULT_JAVA_HOME"; then
        launchctl setenv JAVA_HOME "$DEFAULT_JAVA_HOME"
    fi

    # 2. Export "JAVA_HOME" for shell applications
    # Java version used for tooling like android/gradle
    export JAVA_HOME="$DEFAULT_JAVA_HOME"
fi
