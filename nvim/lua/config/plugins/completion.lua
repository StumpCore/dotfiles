return {
	{
		"saghen/blink.cmp",
		dependencies = {
			"rafamadriz/friendly-snippets",
			"saghen/blink.lib",
		},
    version = '1.*',
    build = 'cargo build --release',
		---@module 'blink.cmp'
		---@type blink.cmp.Config
		opts = {
			keymap = {
				preset = "enter",
				["<S-Tab>"] = { "select_prev", "fallback" },
				["<Tab>"] = { "select_next", "fallback" },
				-- disable a keymap from the preset
				["<C-e>"] = false, -- or {}

				-- show with a list of providers
				["<C-space>"] = {
					function(cmp)
						cmp.show({ providers = { "snippets" } })
					end,
				},
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 300 },
				ghost_text = { enabled = true },
				trigger = { show_on_keyword = true },
				list = { selection = {
					preselect = true,
					auto_insert = true,
				} },
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},

			fuzzy = { implementation = "prefer_rust_with_warning" },
			snippets = { preset = "default" },
		},
		opts_extend = { "sources.default" },
  build = function()
		require("blink.cmp").build():pwait()
	end,
	},
}
