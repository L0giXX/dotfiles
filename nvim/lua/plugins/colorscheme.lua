
return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        lazy = false,

        opts = {
            flavour = "mocha",

            transparent_background = false,

            integrations = {
                native_lsp = {
                    enabled = true,
                },
                dap = true,
                dap_ui = true,
            },
        },

        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end,
    },
}

