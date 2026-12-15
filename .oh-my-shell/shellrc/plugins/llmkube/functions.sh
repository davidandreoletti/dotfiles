function f_llmkube_metal_agent_restart() {
    launchctl bootout gui/$(id -u)/com.llmkube.metal-agent
    while launchctl print gui/$(id -u)/com.llmkube.metal-agent >/dev/null 2>&1; do sleep 1; done
    launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.llmkube.metal-agent.plist
    timeout 10 tail -F $HOME/Library/Logs/llmkube/metal-agent.log
}

