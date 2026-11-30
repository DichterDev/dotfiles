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

require("nvim-ts-autotag").setup({})

require("treesitter-context").setup({
	mode = "topline",
})

Autocmd("ColorScheme", "ts-context-remove-bg", {
	callback = function()
		vim.api.nvim_set_hl(0, "TreesitterContext", { bg = "NONE", update = true })
		vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { bg = "NONE", update = true })
	end,
})
