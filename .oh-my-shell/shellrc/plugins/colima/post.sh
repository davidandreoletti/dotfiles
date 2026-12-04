if command_exists 'colima'; then
    completion_file="$SHELLRC_COMPLETION_USER_DIR/_colima"
    # Regenerate the completion only when colima changes, not on every shell.
    if ! test -s "$completion_file" || test "$(command -v colima)" -nt "$completion_file"; then
        colima completion "$SHELL_NAME" >"$completion_file" 1>/dev/null 2>&1 # silent
    fi
fi
