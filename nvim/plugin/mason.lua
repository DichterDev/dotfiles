require("mason").setup({
	registries = {
		"github:Crashdummyy/mason-registry",
		"github:mason-org/mason-registry",
	},
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})

require("mason-tool-installer").setup({
	ensure_installed = {
		-- LUA
		"lua-language-server",
		"stylua",

		-- PRETTIER
		"prettierd",
		"eslint_d",
		"eslint-lsp",
		"oxlint",
		"oxfmt",

		"vtsls",
		"vue-language-server",

		-- GO
		"gopls",
		"gofumpt",
		"goimports",

		-- PYTHON
		"ty",
		"ruff",

		-- C/C++
		"clangd",
		"codelldb",

		-- JAVA
		"jdtls",
		"java-test",
		"java-debug-adapter",
		"vscode-spring-boot-tools",

		-- CSHARP
		"roslyn",

		-- HTML
		"html-lsp",

		-- CSS
		"css-lsp",
		"css-variables-language-server",
		"csskit",
		"tailwindcss-language-server",

		-- SHELL
		"fish-lsp",
		"bash-language-server",

		-- TYPST
		"tinymist",

		-- CONFIG
		"tombi",
		"json-lsp",
	},
})
