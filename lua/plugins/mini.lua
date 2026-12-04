vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.ai" },
	{ src = "https://github.com/nvim-mini/mini.pairs" },
	{ src = "https://github.com/nvim-mini/mini.surround" },
	{ src = "https://github.com/nvim-mini/mini.icons" },
	{ src = "https://github.com/nvim-mini/mini.jump" },
	{ src = "https://github.com/nvim-mini/mini.indentscope" },
	{ src = "https://github.com/nvim-mini/mini.splitjoin" },
	{ src = "https://github.com/nvim-mini/mini.align" },
	{ src = "https://github.com/nvim-mini/mini.hipatterns" },
})

require("mini.ai").setup({})

-- auto pairs
require("mini.pairs").setup()

-- access to surround keymaps sa,sd,sc etc
require("mini.surround").setup()

-- icons, replace nvim_web_devicons
require("mini.icons").setup()
---@diagnostic disable-next-line: undefined-global
MiniIcons.mock_nvim_web_devicons()

-- better jump capabilities
require("mini.jump").setup()

-- indent indicator
require("mini.indentscope").setup({
	symbol = "│",
	draw = {
		animation = require("mini.indentscope").gen_animation.none(),
	},
})

-- toggle formatting of brackets
require("mini.splitjoin").setup({
	mappings = {
		toggle = "<leader>m",
	},
})

-- align =, :, ,,
require("mini.jump").setup()

-- highlight colors hex, rgb, rgba etc
local hipatterns = require("mini.hipatterns")

local function rgb_color(_, match)
	local r, g, b = match:match("rgba?%(%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)")
	if not (r and g and b) then
		return nil
	end
	r, g, b = tonumber(r), tonumber(g), tonumber(b)
	if r > 255 or g > 255 or b > 255 then
		return nil
	end
	local hex = string.format("#%02x%02x%02x", r, g, b)
	return hipatterns.compute_hex_color_group(hex, "bg")
end

local function short_hex_color(_, match)
	local r, g, b = match:sub(2, 2), match:sub(3, 3), match:sub(4, 4)
	local hex = "#" .. r .. r .. g .. g .. b .. b
	return hipatterns.compute_hex_color_group(hex, "bg")
end

hipatterns.setup({
	highlighters = {
		hex_color = hipatterns.gen_highlighter.hex_color(),
		fixme = { pattern = "FIXME", group = "MiniHipatternsFixme" },
		hack = { pattern = "HACK", group = "MiniHipatternsHack" },
		todo = { pattern = "TODO", group = "MiniHipatternsTodo" },
		note = { pattern = "NOTE", group = "MiniHipatternsNote" },
		short_hex = {
			pattern = "#%x%x%x%f[^%x%w]",
			group = short_hex_color,
		},
		rgb_color = {
			pattern = "rgba?%(%s*%d+%s*,%s*%d+%s*,%s*%d+[^%)]*%)",
			group = rgb_color,
		},
	},
})
