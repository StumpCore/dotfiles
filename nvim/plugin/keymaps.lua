local wk = require("which-key") 
local harpoon = require("harpoon")
harpoon:setup()

wk.add({
	{ "<leader>w", proxy = "<c-w>", group = "Windows" },
	{ "<leader>c", proxy = "<c-x>", group = "Change" },
	{ "<leader>y", group = "Surround" },
	{ "<leader>yi", group = "Surround Insert" },
	{ "<leader>yd", group = "Surround Delete" },
	{ "<leader>yc", group = "Surround Change" },
	{ "<leader>g", proxy = "g", group = "Go-To" },
	{ "<leader>f", group = "File Search" },
	{ "<leader>r", group = "Recording" },
	{ "<leader>fg", desc = "Find Multi Grep" },
	{ "<leader><leader>", group = "Reset" },
	{ "<leader>b", group = "Buffers" },
	{ "<leader>d", group = "Debug" },
	{ "<leader>m", group = "Format" },
	{ "<leader>h", group = "Gitsigns" },
	{ "<leader>a", group = "Harpoon" },
	{ "<leader>e", group = "Python Env" },
	{ "s", group = "Leap" },
})

-- Setting Key-Maps Defaults
-- Navigation within Neovim
vim.keymap.set("n", "<esc><esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<c-k>", "<c-w>k", { desc = "Go to top window" })
vim.keymap.set("n", "<c-l>", "<c-w>l", { desc = "Go to right window" })
vim.keymap.set("n", "<c-h>", "<c-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<c-j>", "<c-w>j", { desc = "Go to bottom window" })

-- Navigate buffers
vim.keymap.set("n", "<S-h>", "[b", { desc = "Move to left buffer" })
vim.keymap.set("n", "<S-l>", "]b", { desc = "Move to right buffer" })

-- Navigate a Tab
vim.keymap.set("n", "<M-j>", "<cmd>cnext<CR>")
vim.keymap.set("n", "<M-k>", "<cmd>cprev<CR>")

-- Navigate to the next diagnostic
vim.keymap.set("n", "]g", vim.diagnostic.goto_next)
vim.keymap.set("n", "[g", vim.diagnostic.goto_prev)

-- Additional Movements
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")
vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap)", { desc = "Leap Plugin" })
vim.keymap.set("n", "S", "<Plug>(leap-from-window)", { desc = "Leap Plugin (Window)" })

-- Reloading Nvim Configuration
vim.keymap.set("n", "<space><space>s", "<cmd>source %<CR>", { desc = "Reload Nvim Config" })
vim.keymap.set("n", "<space><space>S", ":.lua<CR>", { desc = "Reload Nvim Config Line (Only in Nvim Config)" })
vim.keymap.set("v", "<space><space>T", ":lua<CR>", { desc = "Reload Multiple Nvim Config Lines (Only in Nvim Config)" })

vim.keymap.set("n", "<space>st", function()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 15)
end)

-- Go-To Definitions
vim.keymap.set("n", "<space>gd", vim.lsp.buf.definition, { desc = "Definition" })
vim.keymap.set("n", "<space>gD", vim.lsp.buf.declaration, { desc = "Declaration" })
vim.keymap.set("n", "<space>gE", vim.lsp.buf.type_definition, { desc = "Type-Definition" })

-- Surround
vim.keymap.set("n", "<space>yip", "ysiw)", { remap = true, desc = "Insert ()" })
vim.keymap.set("n", "<space>yib", "ysiw]", { remap = true, desc = "Insert []" })
vim.keymap.set("n", "<space>yic", "ysiw}", { remap = true, desc = "Insert {}" })
vim.keymap.set("n", "<space>yik", "ysiw>", { remap = true, desc = "Insert <>" })
vim.keymap.set("n", "<space>yid", 'ysiw"', { remap = true, desc = 'Insert ""' })

vim.keymap.set("n", "<space>ydp", "ds)", { remap = true, desc = "Delete ()" })
vim.keymap.set("n", "<space>ydb", "ds]", { remap = true, desc = "Delete []" })
vim.keymap.set("n", "<space>ydc", "ds}", { remap = true, desc = "Delete {}" })
vim.keymap.set("n", "<space>ydk", "ds>", { remap = true, desc = "Delete <>" })
vim.keymap.set("n", "<space>ydd", 'ds"', { remap = true, desc = 'Delete ""' })

vim.keymap.set("n", "<space>ycp", "cs)", { remap = true, desc = "Change ()" })
vim.keymap.set("n", "<space>ycb", "cs]", { remap = true, desc = "Change []" })
vim.keymap.set("n", "<space>ycc", "cs}", { remap = true, desc = "Change {}" })
vim.keymap.set("n", "<space>yck", "cs>", { remap = true, desc = "Change <>" })
vim.keymap.set("n", "<space>ycd", 'cs"', { remap = true, desc = 'Change ""' })

vim.keymap.set("v", "<space>yp", "<S-P>)", { remap = true, desc = "Visual Surround ()" })
vim.keymap.set("v", "<space>yb", "<S-B>]", { remap = true, desc = "Visual Surround []" })
vim.keymap.set("v", "<space>yc", "<S-C>}", { remap = true, desc = "Visual Surround {}" })
vim.keymap.set("v", "<space>yk", "<S-K>>", { remap = true, desc = "Visual Surround <>" })
vim.keymap.set("v", "<space>yd", '<S-D>"', { remap = true, desc = 'Visual Surround ""' })

-- File Navigation
vim.keymap.set("n", "<space>fh", require("telescope.builtin").help_tags, { desc = "Treesitter Help" })
vim.keymap.set("n", "<space>fd", require("telescope.builtin").find_files, { desc = "Find Files" })
vim.keymap.set("n", "<space>fb", require("telescope.builtin").buffers, { desc = "Buffers" })
vim.keymap.set("n", "<space>fo", require("telescope.builtin").oldfiles, { desc = "Search old Files" })
vim.keymap.set({"n", "v"}, "<space>fw", require("telescope.builtin").grep_string, { desc = "Search current Word" })
vim.keymap.set("n", "<space>fe", require("oil").open_float, { desc = "Open Floating File" })
vim.keymap.set("n", "<space>fn", function()
	require("telescope.builtin").find_files({
		cwd = vim.fn.stdpath("config"),
	})
end, { desc = "Find Files (Nvim Config)" })

vim.keymap.set("n", "<space>fp", function()
	require("telescope.builtin").find_files({
		cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy"),
	})
end, { desc = "Find Files lazy setup" })


vim.keymap.set('n', '<leader>/', function()
    -- You can pass additional configuration to Telescope to change the theme, layout, etc.
    require("telescope.builtin").current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      winblend = 10,
      previewer = false,
    })
end, { desc = '[/] Fuzzily search in current buffer' })

vim.keymap.set(
    'n',
    '<leader>s/',
    function()
      require("telescope.builtin").live_grep {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
      }
    end,
    { desc = '[S]earch [/] in Open Files' }
)

-- Recording Macro
-- 1. Define the keymap for recording the macro (e.g., <Leader>rm)
vim.keymap.set("n", "<Leader>rr", function()
	vim.cmd.normal("qq")
end, {
	noremap = true,
	silent = true,
	desc = "▶ Record Macro (Register 'q')",
})

-- 2. Define the keymap for playing the macro (e.g., <Leader>pm)
vim.keymap.set("n", "<Leader>rf", "@q", {
	noremap = true,
	silent = true,
	desc = "▶ Play Macro (Register 'q')",
})

-- Moving Faster around the files
vim.keymap.set("n", "<S-j>", "10j")
vim.keymap.set("n", "<S-k>", "10k")

-- Keep highlighted section after indentation
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- ============================================================
-- Debugger Keybinds (nvim-dap + nvim-dap-view)
-- Config is in lua/plugins/debug.lua
-- Each key calls a function, so dap loads only on first use.
-- ============================================================
local function dap() return require("dap") end

-- Session
vim.keymap.set("n", "<space>dn", function() dap().continue() end, { desc = "Start/Continue Debugging" })
vim.keymap.set("n", "<F5>", function() dap().continue() end, { desc = "Start/Continue Debugging" })
vim.keymap.set("n", "<space>dj", function() dap().run_to_cursor() end, { desc = "Run to Cursor" })
vim.keymap.set("n", "<space>dl", function() dap().run_last() end, { desc = "Run Last Session" })
vim.keymap.set("n", "<space>dt", function() dap().terminate() end, { desc = "Terminate Session" })

-- Stepping (F-keys + leader keys as backup)
vim.keymap.set("n", "<F10>", function() dap().step_over() end, { desc = "Step-Over" })
vim.keymap.set("n", "<F11>", function() dap().step_into() end, { desc = "Step-Into" })
vim.keymap.set("n", "<F12>", function() dap().step_out() end, { desc = "Step-Out" })
vim.keymap.set("n", "<space>ds", function() dap().step_over() end, { desc = "Step-Over" })
vim.keymap.set("n", "<space>di", function() dap().step_into() end, { desc = "Step-Into" })
vim.keymap.set("n", "<space>do", function() dap().step_out() end, { desc = "Step-Out" })

-- Breakpoints
vim.keymap.set("n", "<space>db", function() dap().toggle_breakpoint() end, { desc = "Toggle Breakpoint" })
vim.keymap.set("n", "<space>dB", function()
	dap().set_breakpoint(vim.fn.input("Condition: "))
end, { desc = "Conditional Breakpoint" })
vim.keymap.set("n", "<space>dc", function() dap().clear_breakpoints() end, { desc = "Clear all Breakpoints" })

-- Debug view (nvim-dap-view)
vim.keymap.set("n", "<space>dv", "<cmd>DapViewToggle<CR>", { desc = "Toggle Debug View" })
vim.keymap.set("n", "<space>dw", "<cmd>DapViewWatch<CR>", { desc = "Watch Word under Cursor" })
vim.keymap.set("n", "<space>dx", "<cmd>DapViewVirtualTextToggle<CR>", { desc = "Toggle Inline Values" })
vim.keymap.set("n", "<space>dh", function() require("dap.ui.widgets").hover() end, { desc = "Hover Value" })

-- REPL (separate window; also in Debug View, key R)
vim.keymap.set("n", "<space>dd", function() dap().repl.open() end, { desc = "Open Repl" })
vim.keymap.set("n", "<space>dD", function() dap().repl.close() end, { desc = "Close Repl" })

-- Python tests (nvim-dap-python)
vim.keymap.set("n", "<space>dT", function() require("dap-python").test_method() end, { desc = "Debug Test Method" })
vim.keymap.set("n", "<space>dC", function() require("dap-python").test_class() end, { desc = "Debug Test Class" })

-- Formatting
vim.keymap.set({ "n", "v" }, "<leader>mp", function()
	require("conform").format({
		lsp_fallback = true,
		async = false,
		timeout_ms = 500,
	})
end, { desc = "Format file or range (in visual mode)" })

-- Buffer Keybinds
vim.keymap.set("n", "<space>bl","<Cmd>BufferNext<CR>",{desc="Next Buffer"}) 
vim.keymap.set("n", "<space>bh","<Cmd>BufferPrevious<CR>",{desc="Previous Buffer"}) 
vim.keymap.set("n", "<space>bL","<Cmd>BufferMoveNext<CR>",{desc="Reorder To Next Buffer"}) 
vim.keymap.set("n", "<space>bH","<Cmd>BufferMovePrevious<CR>",{desc="Reorder To Previous Buffer"}) 
vim.keymap.set("n", "<space>bp","<Cmd>BufferPin<CR>",{desc="Pin Buffer"}) 
vim.keymap.set("n", "<space>bgp","<Cmd>BufferGotoPinned<CR>",{desc="Buffer-GoToPinned"}) 
vim.keymap.set("n", "<space>bgP","<Cmd>BufferGotoUnpinned<CR>",{desc="Buffer-GoToUnpinned"}) 
vim.keymap.set("n", "<space>bqq","<Cmd>BufferClose<CR>",{desc="Close Buffer"}) 
vim.keymap.set("n", "<space>bqQ","<Cmd>BufferCloseAllButCurrent<CR>",{desc="Close All Buffer but Current"}) 
vim.keymap.set("n", "<space>bqh","<Cmd>BufferCloseBuffersLeft<CR>",{desc="Close All Buffer to Left"}) 
vim.keymap.set("n", "<space>bql","<Cmd>BufferCloseBuffersRight<CR>",{desc="Close All Buffer to Right"}) 
vim.keymap.set("n", "<space>bu","<Cmd>BufferRestore<CR>",{desc="Restore Buffer"}) 
vim.keymap.set("n", "<space>bon","<Cmd>BufferOrderByBufferNumber<CR>",{desc="Order by Number"}) 
vim.keymap.set("n", "<space>boN","<Cmd>BufferOrderByName<CR>",{desc="Order by Name"}) 
vim.keymap.set("n", "<space>bod","<Cmd>BufferOrderByDirectory<CR>",{desc="Order by Name"}) 

-- Gitsigns
local gitsigns = require 'gitsigns'
vim.keymap.set('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal { ']c', bang = true }
        else
          gitsigns.nav_hunk 'next'
        end
      end, { desc = 'Jump to next git [c]hange', buf = bufnr })

vim.keymap.set('n', '[c', function()
		if vim.wo.diff then
			vim.cmd.normal { '[c', bang = true }
		else
			gitsigns.nav_hunk 'prev'
		end
end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

-- Visual mode actions
vim.keymap.set('v', '<leader>hs', function() 
	gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } 
end, { desc = 'git [s]tage hunk', buf = bufnr })

vim.keymap.set('v', '<leader>hr', function() 
	gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } 
end, { desc = 'git [r]eset hunk', buf = bufnr })

-- Normal mode actions
vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'git [s]tage hunk', buf = bufnr })
vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'git [r]eset hunk', buf = bufnr })
vim.keymap.set('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'git [S]tage buffer', buf = bufnr })
vim.keymap.set('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'git [R]eset buffer', buf = bufnr })
vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'git [p]review hunk', buf = bufnr })
vim.keymap.set('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'git preview hunk [i]nline', buf = bufnr })
vim.keymap.set('n', '<leader>hb', function() 
	gitsigns.blame_line { full = true } 
end, { desc = 'git [b]lame line', buf = bufnr })

vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { desc = 'git [d]iff against index', buf = bufnr })
vim.keymap.set('n', '<leader>hD', function() 
	gitsigns.diffthis '~' 
end, { desc = 'git [D]iff against last commit', buf = bufnr })

vim.keymap.set('n', '<leader>hQ', function() 
	gitsigns.setqflist 'all' 
end, { desc = 'git hunk [Q]uickfix list (all files in repo)', buf = bufnr })

vim.keymap.set('n', '<leader>hq', gitsigns.setqflist, { desc = 'git hunk [q]uickfix list (all changes in this file)', buf = bufnr })
-- Toggles
vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line', buf = bufnr })
vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff', buf = bufnr })
-- Text object
vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })

-- Harpoon

vim.keymap.set("n", "<leader>aa", function() harpoon:list():add() end)
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<C-t>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-n>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-s>", function() harpoon:list():select(3) end)

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end)
vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end)

-- Python Env
vim.keymap.set('n', '<leader>ev', function()
    require('swenv.api').pick_venv()
end, { desc = "Choose Python Virtual Env" })
