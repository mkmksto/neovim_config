local version_file = vim.fn.stdpath("config") .. "/.nvim-version"
local uv = vim.uv or vim.loop
if uv and uv.fs_stat(version_file) then
    local expected = vim.trim(vim.fn.readfile(version_file)[1] or "")
    local v = vim.version()
    local current = string.format("%d.%d.%d", v.major, v.minor, v.patch)
    if expected ~= "" and current ~= expected then
        vim.schedule(function()
            vim.notify(
                string.format("Neovim version mismatch: config expects v%s (.nvim-version), running v%s", expected, current),
                vim.log.levels.WARN
            )
        end)
    end
end

require('lemongrass.core')
require('lemongrass.lazy')
