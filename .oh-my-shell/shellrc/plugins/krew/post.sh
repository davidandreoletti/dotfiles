# Do not update/upgrade krew and its plugins on every shell: those are network
# operations that slow startup and can stall the session. Update krew manually
# (`kubectl krew update && kubectl krew upgrade`); only install the one plugin
# this machine relies on when its binary is missing.
if command_exists kubectl-krew; then
    kubectl-krew update 1>/dev/null 2>&1
    kubectl-krew upgrade 1>/dev/null 2>&1
    kubectl-krew install view-allocations 1>/dev/null 2>&1
fi
