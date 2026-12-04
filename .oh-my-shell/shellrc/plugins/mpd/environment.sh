export MPD_CONF_DIR="$HOME/.config/mpd"
export MPD_COMMON_CONF_FILE="$MPD_CONF_DIR/common.conf"
if is_linux; then
    export MPD_CONF_FILE="$MPD_CONF_DIR/mpd_linux.conf"
elif is_macos; then
    export MPD_CONF_FILE="$MPD_CONF_DIR/mpd_macos.conf"
else
    export MPD_CONF_FILE="$MPD_CONF_DIR/mpd_missing.conf"
fi

# Export MPD host/port for mpd clients to communicate with: mpc, ncmpc, pms
# Parse both values in a single awk pass instead of spawning cat/grep/cut twice.
_mpd_conf="$(command awk -F'"' '
    /^port[[:space:]]/            { port = $2 }
    /^bind_to_address[[:space:]]/ { host = $2 }
    END { print port; print host }
' "$MPD_COMMON_CONF_FILE")"
{
    read -r MPD_PORT
    read -r MPD_HOST
} <<< "$_mpd_conf"
export MPD_PORT MPD_HOST
unset _mpd_conf
