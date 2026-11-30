Autocmd("PackChanged", "ts-update", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind

		if name == "nvim-treesitter" and kind == "update" then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

local ts = require("nvim-treesitter")

ts.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

local pre_installed_parsers = {
	"c",
	"lua",
	"markdown",
	"markdown_inline",
	"query",
	"vim",
	"vimdoc",
}

-- From https://github.com/nvim-treesitter/nvim-treesitter/issues/8221#issuecomment-3436658280
Autocmd("FileType", "ts-setup", {
	callback = function(args)
		local ts = require("nvim-treesitter")
		local lang = vim.treesitter.language.get_lang(args.match)

		if vim.list_contains(ts.get_available(), lang) then
			if
				not vim.list_contains(ts.get_installed(), lang)
				and not vim.list_contains(pre_installed_parsers, lang)
			then
				ts.install(lang):wait()
			end
			vim.treesitter.start(args.buf)
		end
	end,
})

require("nvim-ts-autotag").setup({})

require("treesitter-context").setup({
	mode = "cursor",
})

Autocmd("ColorScheme", "ts-context-remove-bg", {
	callback = function()
		local bg = require("util.highlight").get_prop("TablineSel", "bg")

		vim.api.nvim_set_hl(0, "TreesitterContext", { fg = "NONE", bg = bg, update = true })
		vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { link = "TablineSel", update = true })
	end,
})
