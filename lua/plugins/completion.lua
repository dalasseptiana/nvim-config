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
		["J"] = { "select_next", "fallback" },
		["K"] = { "select_prev", "fallback" },
	},
	fuzzy = {
		implementation = "rust",
	},
	completion = {
		ghost_text = {
			enabled = true,
		},
		menu = {
			auto_show = false,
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
