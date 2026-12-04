vim.pack.add({
	{ src = "https://github.com/tinted-theming/tinted-nvim" },
})

---@diagnostic disable-next-line: missing-fields
require("tinted-nvim").setup({
	default_scheme = "base24-vague-custom",
	apply_scheme_on_startup = true,

	schemes = {
		["base24-vague-custom"] = {
			variant = "dark",

			-- Base16 grayscale & UI surfaces
			base00 = "#141415", -- Primary background
			base01 = "#1c1c24", -- Secondary background (statusline, cursorline)
			base02 = "#252530", -- Selection background and borders
			base03 = "#606079", -- Comments and inactive line numbers
			base04 = "#878787", -- Dark foreground (icons, active line numbers)
			base05 = "#cdcdcd", -- Default foreground text
			base06 = "#c3c3d5", -- Light foreground text
			base07 = "#d7d7d7", -- Lightest foreground text

			-- Base16 syntax accents
			base08 = "#d8647e", -- Variables, XML/HTML tags, and errors
			base09 = "#e8b589", -- Numbers, booleans, and constants
			base0A = "#f3be7c", -- Classes, data types, and search highlights
			base0B = "#7fa563", -- Strings and diff insertions
			base0C = "#aeaed1", -- Support, regex, and escape sequences
			base0D = "#6e94b2", -- Functions, methods, and headings
			base0E = "#bb9dbd", -- Keywords, storage modifiers, and selectors
			base0F = "#c48282", -- Deprecated items and special delimiters

			-- Base24 extended background and bright accents
			base10 = "#18181f", -- Darker surface for floating windows and sidebars
			base11 = "#141415", -- Deepest background layer
			base12 = "#e08398", -- Bright red
			base13 = "#f5cb96", -- Bright yellow
			base14 = "#99b782", -- Bright green
			base15 = "#b4d4cf", -- Aqua accent
			base16 = "#7e98e8", -- Iris accent
			base17 = "#c9b1ca", -- Bright magenta
		},
	},

	-- Custom highlight group overrides for diff blocks and floating windows
	---@diagnostic disable-next-line: missing-fields
	highlights = {
		overrides = function(palette)
			return {
				DiffAdd = { bg = "#293125" },
				DiffChange = { bg = "#41362a" },
				DiffDelete = { bg = "#3b242a", fg = "#d8647e" },
				DiffText = { bg = "#6d583e" },
				NormalFloat = { bg = palette.base11 },
				FloatBorder = { fg = palette.base02, bg = palette.base11 },
			}
		end,
	},
})
