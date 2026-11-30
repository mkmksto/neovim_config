return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        dependencies = {
            { "windwp/nvim-ts-autotag", opts = {} },
        },
        config = function()
            local ts = require("nvim-treesitter")
            ts.setup({})

            local ensure_installed = {
                "javascript",
                "typescript",
                "python",
                "lua",
                "json",
                "toml",
                "markdown",
                "markdown_inline",
                "svelte",
                "vue",
                "bash",
                "vim",
                "vimdoc",
                "css",
                "html",
                "yaml",
                "sql",
                "tsx",
            }

            if vim.fn.executable("tree-sitter") == 1 then
                local installed = ts.get_installed()
                local missing = vim.tbl_filter(function(lang)
                    return not vim.tbl_contains(installed, lang)
                end, ensure_installed)
                if #missing > 0 then
                    ts.install(missing)
                end
            end

            local disabled_filetypes = { latex = true, tex = true }
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("lemongrass_treesitter", { clear = true }),
                callback = function(args)
                    if disabled_filetypes[args.match] then
                        return
                    end
                    if pcall(vim.treesitter.start, args.buf) then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
}
