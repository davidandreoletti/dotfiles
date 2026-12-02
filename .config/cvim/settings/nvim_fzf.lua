local function config()
    -- fzf-lua default UI/behaviour
    require("fzf-lua").setup()

    -- Register fzf.vim-style user commands (:Buffers, :Files, :Rg, ...)
    -- needed because the plugin is lazy-loaded via the 'cmd' list and
    -- setup() alone does not create these commands.
    require("fzf-lua").setup_fzfvim_cmds()
end

return {config = config}
