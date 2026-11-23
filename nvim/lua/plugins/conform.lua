return {
	"stevearc/conform.nvim",

	lazy = false,

	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "black" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			json = { "prettier" },
			html = { "prettier" },
			css = { "prettier" },
			c = { "clang_format" },
			cpp = { "clang_format" },
			rust = { "rustfmt" },
		},

		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},
	},
}
