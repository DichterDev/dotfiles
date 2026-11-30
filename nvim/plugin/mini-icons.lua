require("mini.icons").setup({
	lsp = {
		["function"] = { glyph = "󰊕", hl = "MiniIconsAzure" },
	},
	filetype = {
		["env"] = { glyph = "", hl = "MiniIconsOrange" },
		["quadlet"] = { glyph = "", hl = "MiniIconsPurple" },
		["go"] = { glyph = "", hl = "MiniIconsAzure" },
		["gosum"] = { glyph = "", hl = "MiniIconsCyan" },
		["cpp"] = { glyph = "", hl = "MiniIconsAzure" },
	},
	file = {
		[".nvim.lua"] = { glyph = "", hl = "MiniIconsGreen" },
	},
	extension = {
		db = { glyph = "", hl = "MiniIconsAzure" },
	},
})
