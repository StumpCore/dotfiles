return {
	{
		"stevearc/conform.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					-- Conform will run multiple formatters sequentially
					python = {  "ruff_format", "ruff_organize_imports" },
					-- You can customize some of the format options for the filetype (:help conform.format)
					rust = { "rustfmt", lsp_format = "fallback" },
        ["_"] = { "trim_whitespace" },
				},
				format_after_save = {
          lsp_format="lsp_fallback",
          async=true,
          lsp_fallback=true,
					timeout_ms = 3000,
				},
			})
		end,
	},
}
