vim.loader.enable()
vim.g.mapleader = " "
vim.g.maplocalleader = " "
require("config.lazy")
require('swenv.api').auto_venv()

-- Changing the base options
local diag = vim.diagnostic
local set = vim.opt
local lsp = vim.lsp

-- Opt setings
set.updatetime = 250
set.timeoutlen = 300 
set.ignorecase = true
set.smartcase = true
set.undofile = true
set.clipboard = "unnamedplus"
set.swapfile = false
set.showbreak = "> "
set.showmatch = true
set.showmode = false
set.shiftround = true
set.shiftwidth = 4
set.tabstop = 4
set.softtabstop = 4
set.number = true
set.smarttab = true
set.smartindent = true
set.relativenumber = true
set.autoindent = true
set.breakindent = true
set.cursorline = true
set.expandtab = true
set.preserveindent = true
set.scrolloff = 10
set.sidescrolloff = 10
set.wrap = false
set.autoindent = true
set.hlsearch = true
set.incsearch = true
set.signcolumn = "yes"
set.colorcolumn = "100"
set.completeopt = "menuone,noinsert,noselect"
set.splitright = true
set.splitbelow=true
set.list = true
set.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
set.inccommand = 'split'
set.confirm = true
set.shell = "pwsh"

-- Performance
set.conceallevel = 0
set.concealcursor = ""
set.synmaxcol = 300
set.fillchars = { eob = " " }
set.selection = "inclusive"
set.modifiable = true
set.wildmenu = true
set.wildmode = "longest:full,full"

-- LSP Diagnostics Options Setup
diag.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = "󰋼 ",
			[vim.diagnostic.severity.HINT] = "󰌵 ",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "",
			[vim.diagnostic.severity.INFO] = "",
		},
	},
	virtual_lines = false,
	virtual_text = true,
	underline = true,
	update_in_insert = false,
	severity_sort = false,
	float = {
		border = "rounded",
		source = "always",
		header = "",
		prefix = "",
	},
})

-- LSP
lsp.inlay_hint.enable(true)

vim.cmd([[
  autocmd CursorHold * lua vim.diagnostic.open_float(nil, { focusable = false })
]])

local capabilities = require('blink.cmp').get_lsp_capabilities({
  textDocument = {
    foldingRange = {
      dynamicRegistration = false,
      lineFoldingOnly = true,
    },
  },
})

vim.lsp.config("basedpyright", {
  cmd = { "basedpyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", ".git" },
  capabilities = capabilities,
  flags = {
    debounce_text_changes = 500,
  },
  settings = {
    basedpyright = {
      analysis = {
        diagnosticMode = "openFilesOnly",
        indexing=true,
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        autoImportCompletions = true,
      },
    },
  },
})

lsp.enable("basedpyright")

-- High igh when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- NVIM Terminal
vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("custom-term-open", { clear = true }),
	callback = function()
		vim.opt.number = false
		vim.opt.relativenumber = false
	end,
})

-- For Barbar Highlighting
local function barbar_hl()
	local set = vim.api.nvim_set_hl
  set(0, "BufferCurrent",      { fg = "#dcd7ba", bg = "#2a2a37", bold = true })
  set(0, "BufferCurrentSign",  { fg = "#7e9cd8", bg = "#2a2a37" })
  set(0, "BufferCurrentMod",   { fg = "#e6c384", bg = "#2a2a37" })
  set(0, "BufferCurrentIcon",  { bg = "#2a2a37" })
  set(0, "BufferCurrentIndex", { fg = "#7e9cd8", bg = "#2a2a37" })

  set(0, "BufferInactive",     { fg = "#54546d", bg = "#16161d" })
  set(0, "BufferInactiveSign", { fg = "#252535", bg = "#16161d" })
  set(0, "BufferInactiveMod",  { fg = "#54546d", bg = "#16161d" })

  set(0, "BufferTabpageFill",  { bg = "#16161d" })
end

vim.api.nvim_create_autocmd("ColorScheme", { callback = barbar_hl })
barbar_hl()

 local parsers = { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
require('nvim-treesitter').install(parsers)

---@param buf integer
---@param language string
local function treesitter_try_attach(buf, language)
  -- Check if a parser exists and load it
  if not vim.treesitter.language.add(language) then return end

  -- Check if the buffer is valid (might not be after install completes)
  if not vim.api.nvim_buf_is_valid(buf) then return end

  -- Enable syntax highlighting and other treesitter features
  vim.treesitter.start(buf, language)

  -- Enable treesitter based folds
  -- For more info on folds see `:help folds`
  -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
  -- vim.wo.foldmethod = 'expr'

  -- Check if treesitter indentation is available for this language, and if so enable it
  -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
  local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

  -- Enable treesitter based indentation
  if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
end

local available_parsers = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local buf, filetype = args.buf, args.match

    local language = vim.treesitter.language.get_lang(filetype)
    if not language then return end

    local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

    if vim.tbl_contains(installed_parsers, language) then
      -- Enable the parser if it is already installed
      treesitter_try_attach(buf, language)
    elseif vim.tbl_contains(available_parsers, language) then
      -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
      require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
    else
      -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
      treesitter_try_attach(buf, language)
    end
  end,
})

