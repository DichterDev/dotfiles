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

ts.install({ "vim", "vimdoc", "lua", "markdown", "markdown_inline" })

Autocmd("FileType", "ts-hl-enable", {
	callback = function()
		pcall(vim.treesitter.start)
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
