local downloads_dir = vim.fs.normalize(vim.fn.expand("~/Downloads"))

local always_show = {
	[".gitignore"] = true,
	[".dockerignore"] = true,
	[".editorconfig"] = true,
	[".nvim.lua"] = true,
}

local always_show_with = {
	".env",
}

local always_hide = {
	[".."] = true,
	[".git"] = true,
}

require("oil").setup({
	columns = {
		"icon",
	},
	view_options = {
		is_always_hidden = function(name, _)
			return always_hide[name] == true
		end,
		is_hidden_file = function(name, _)
			if not vim.startswith(name, ".") then
				return false
			end

			if always_show[name] then
				return false
			end

			for _, v in ipairs(always_show_with) do
				if vim.startswith(name, v) then
					return false
				end
			end

			return true
		end,
	},
	confirmation = {
		border = "bold",
	},
	skip_confirm_for_simple_edits = true,
	use_default_keymaps = false,
	keymaps = {
		["~"] = "<cmd>edit $HOME<CR>",
		["g."] = "actions.toggle_hidden",
		["gr"] = "actions.refresh",
		["g?"] = "actions.show_help",
		["<CR>"] = "actions.select",
		["h"] = { "actions.parent", mode = "n" },
		["l"] = { "actions.select", mode = "n" },
	},
})

vim.api.nvim_create_autocmd("User", {
	pattern = "OilEnter",
	callback = function(args)
		local oil = require("oil")
		local dir = oil.get_current_dir(args.buf)
		if not dir then
			return
		end

		if vim.fs.normalize(dir) == downloads_dir then
			oil.set_sort({
				{ "mtime", "desc" },
			})
		end
	end,
})
