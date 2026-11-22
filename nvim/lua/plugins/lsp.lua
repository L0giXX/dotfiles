
return {
    {
        "neovim/nvim-lspconfig",

        config = function()
            local clangd =
                vim.fn.system("brew --prefix llvm")
                    :gsub("%s+$", "")
                .. "/bin/clangd"

            vim.lsp.config("clangd", {
                cmd = { clangd },
                filetypes = { "c", "cpp" },
                root_markers = {
                    "compile_commands.json",
                    "compile_flags.txt",
                    ".git",
                },

                on_attach = function(client, bufnr)
                    local opts = { buffer = bufnr }

                    vim.keymap.set(
                        "n", "gd",
                        vim.lsp.buf.definition, opts
                    )

                    vim.keymap.set(
                        "n", "K",
                        vim.lsp.buf.hover, opts
                    )

                    vim.keymap.set(
                        "n", "<leader>f",
                        vim.lsp.buf.format, opts
                    )

                    if client:supports_method(
                        "textDocument/completion"
                    ) then
                        vim.lsp.completion.enable(
                            true,
                            client.id,
                            bufnr,
                            {
                                autotrigger = true,
                            }
                        )
                    end
                end,
            })

            vim.lsp.enable("clangd")

            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
            })
        end,
    },
}


