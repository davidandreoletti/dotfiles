ALACRITTY_THEMES_DIR="$HOME/.config/alacritty/themes"
ALACRITTY_THEMES_MARKER="$HOME/.oh-my-shell/tmp/alacritty_themes.marker"

# Update at most once a week instead of on every shell.
if f_run_every_x_seconds "$ALACRITTY_THEMES_MARKER" "$((3600 * 24 * 7))"; then
    mkdir -p "$(dirname "$ALACRITTY_THEMES_MARKER")"
    if test -e "$ALACRITTY_THEMES_DIR/.git"; then
        # Standalone checkout: refresh it, but do not retry on every shell when
        # local edits make the pull fail.
        git -C "$ALACRITTY_THEMES_DIR" pull >/dev/null 2>&1
        f_run_completed "$ALACRITTY_THEMES_MARKER"
    elif ! test -d "$ALACRITTY_THEMES_DIR"; then
        git clone https://github.com/alacritty/alacritty-theme "$ALACRITTY_THEMES_DIR" >/dev/null 2>&1 \
            && f_run_completed "$ALACRITTY_THEMES_MARKER"
    else
        # The directory is vendored by the dotfiles repository (it lives inside
        # that git worktree), so there is nothing to pull here. Never run
        # `git pull` against it: that would pull the dotfiles repo itself.
        f_run_completed "$ALACRITTY_THEMES_MARKER"
    fi
fi
