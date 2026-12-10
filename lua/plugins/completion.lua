vim.pack.add({
	{ src = "https://github.com/saghen/blink.lib" },
	{ src = "https://github.com/saghen/blink.cmp" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
})

local cmp = require("blink.cmp")
cmp.build():pwait()

cmp.setup({
	signature = {
		enabled = true,
	},
	keymap = {
		preset = "default",
		["<C-Space>"] = { "show" },
	},
	fuzzy = {
		implementation = "rust",
	},
	completion = {
		ghost_text = {
			enabled = false,
		},
		menu = {
			auto_show = true,
		},
		documentation = {
			auto_show = true,
		},
	},
	cmdline = {
		keymap = {
			preset = "inherit",
		},
		completion = {
			menu = {
				auto_show = true,
			},
		},
	},
})

local existing_caps = vim.lsp.config["*"] and vim.lsp.config["*"].capabilities or {}

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(existing_caps),
})
