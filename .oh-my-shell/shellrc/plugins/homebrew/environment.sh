# Do not share analytics data
export HOMEBREW_NO_ANALYTICS=1

# Cache files eligible for cleanup after 7 days
export HOMEBREW_CLEANUP_MAX_AGE_DAYS=7
# Run full period cleanup every 30 days
export HOMEBREW_CLEANUP_PERIODIC_FULL_DAYS=0

if is_macos; then
    # Homebrew cask default option
    # --appdir Location where cask apps are installed
    export HOMEBREW_CASK_OPTS="--appdir=/Applications"
elif is_linux; then
    :
fi
