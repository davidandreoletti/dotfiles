#
# Custom Zsh config
#

# Recall history with the Up arrow.
# This must live here (and not in zsh/environment/default.sh): zsh-autocomplete
# is loaded from zsh/completions/default.sh and re-binds the arrow keys, so a
# binding made earlier is silently overridden.
# - `.history-search-backward` is zsh's builtin prefix search: type `git ` then
#   Up to recall the last `git` command.
# - The leading dot bypasses zsh-autocomplete's wrapper, which otherwise logs a
#   "completion cannot be used recursively" warning on every Up press.
# - It is instant (~1 ms), unlike `fzf-history-widget` (still bound to Ctrl-R)
#   which spawns fzf on every Up press.
bindkey '^[[A' .history-search-backward
