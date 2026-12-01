
return {
	-- Core debugger + Python adapter
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"mfussenegger/nvim-dap-python",
		},
		config = function()
			-- Signs in the sign column
			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
			vim.fn.sign_define("DapBreakpointRejected", { text = "○", texthl = "DiagnosticHint" })
			vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

			-- Python adapter
			-- 1. uv on PATH: uv gets debugpy itself. No extra venv needed.
			-- 2. No uv: use a separate debugpy venv (Windows path: Scripts\python.exe).
			-- Your project venv (.venv, venv, or VIRTUAL_ENV) is found automatically.
			local dap_python = require("dap-python")
			if vim.fn.executable("uv") == 1 then
				dap_python.setup("uv")
			else
				local debugpy = vim.fn.expand("~/.virtualenvs/debugpy/Scripts/python.exe")
				if vim.fn.executable(debugpy) == 0 then
					vim.notify(
						"debugpy not found. Install uv, or create the venv: " .. debugpy,
						vim.log.levels.WARN
					)
				end
				dap_python.setup(debugpy)
			end

			-- Windows: start the debug adapter without its own console window.
			-- Default is detached = true. On Windows this opens an empty cmd window,
			-- and closing it ends the debug session.
			if vim.fn.has("win32") == 1 then
				local dap = require("dap")
				local function no_window(adapter)
					adapter.options = vim.tbl_extend("force", adapter.options or {}, { detached = false })
					return adapter
				end
				for _, name in ipairs({ "python", "debugpy" }) do
					local adapter = dap.adapters[name]
					if type(adapter) == "function" then
						dap.adapters[name] = function(cb, config)
							adapter(function(resolved) cb(no_window(resolved)) end, config)
						end
					elseif type(adapter) == "table" then
						no_window(adapter)
					end
				end
			end
		end,
	},

	-- Debug UI
	{
		"igorlfs/nvim-dap-view",
		lazy = false, -- the plugin lazy-loads itself
		version = "1.*",
		dependencies = { "mfussenegger/nvim-dap" },
		---@module 'dap-view'
		---@type dapview.Config
		opts = {
			winbar = {
				-- Order of the tabs. Press the letter in the winbar to switch.
				sections = { "scopes", "watches", "repl", "breakpoints", "threads", "exceptions" },
				default_section = "scopes",
				-- Clickable buttons: play, step, stop
				controls = { enabled = true },
			},
			windows = {
				size = 0.3, -- 30 % of the screen height
				position = "below",
				terminal = {
					size = 0.4, -- program output on the left
					position = "left",
				},
			},
			-- Variable values inline in the code (Neovim 0.12+, needs treesitter)
			virtual_text = { enabled = true },
			-- Open on start. On end: close, but keep the program output.
			auto_toggle = "keep_terminal",
		},
	},
}
