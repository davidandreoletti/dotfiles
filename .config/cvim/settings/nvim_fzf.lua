-- Run `fn` with NaN values temporarily removed from the standard library
-- tables.
--
-- `cmp-rpncalc` sets `math.nan = 0/0` when it loads. fzf-lua's vendored
-- `serpent` module builds a reverse map of the standard libraries at require
-- time and dies with "table index is NaN" when it sees such a value. Because
-- fzf-lua is lazy-loaded, this only happens once cmp-rpncalc has already been
-- loaded (e.g. after entering insert mode), which makes `:Buffers` fail with
-- "Command `Buffers` not found after loading `fzf-lua`".
--
-- Hide the offending values only while fzf-lua initializes, then restore them
-- so plugins relying on them (cmp-rpncalc) keep working.
local function without_nan_lib_values(fn)
    local libs = { math, string, table, os, io, debug, coroutine }
    local hidden = {}

    for _, lib in ipairs(libs) do
        for key, value in pairs(lib) do
            if type(value) == "number" and value ~= value then
                hidden[#hidden + 1] = { lib = lib, key = key, value = value }
                lib[key] = nil
            end
        end
    end

    local ok, err = pcall(fn)

    for _, item in ipairs(hidden) do
        item.lib[item.key] = item.value
    end

    if not ok then
        error(err)
    end
end

local function config()
    without_nan_lib_values(function()
        -- fzf-lua default UI/behaviour
        require("fzf-lua").setup()

        -- Register fzf.vim-style user commands (:Buffers, :Files, :Rg, ...)
        -- needed because the plugin is lazy-loaded via the 'cmd' list and
        -- setup() alone does not create these commands.
        require("fzf-lua").setup_fzfvim_cmds()
    end)
end

return {config = config}
