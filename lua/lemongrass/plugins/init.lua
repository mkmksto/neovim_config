-- for plugins without any need for configuration
return {
    "catppuccin/nvim",
    "tpope/vim-surround",
    {
        "JoosepAlviste/nvim-ts-context-commentstring",
        init = function()
            vim.g.skip_ts_context_commentstring_module = true
        end,
        opts = {
            enable_autocmd = false,
        },
    },       
    "moll/vim-bbye",
    "windwp/nvim-ts-autotag",
    "dstein64/nvim-scrollview",
    "hrsh7th/cmp-nvim-lsp-signature-help",
    "ThePrimeagen/vim-be-good",
}
