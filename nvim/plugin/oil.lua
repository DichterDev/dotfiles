require("oil").setup({
	columns = {
		"icon",
	},
	view_options = {
		is_always_hidden = function(name, _)
			return name == ".." or name == ".git"
		end,
	},
	confirmation = {
		border = "bold",
	},
	skip_confirm_for_simple_edits = true,
	use_default_keymaps = false,
	keymaps = {
		["g."] = "actions.toggle_hidden",
		["gr"] = "actions.refresh",
		["g?"] = "actions.show_help",
		["<CR>"] = "actions.select",
		["h"] = { "actions.parent", mode = "n" },
		["l"] = { "actions.select", mode = "n" },
	},
})
