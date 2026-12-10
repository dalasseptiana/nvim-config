vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
})

local lualine = require("lualine")

local colors = {
	bg = "#090e13",
	fg = "#c5c9c7",
	yellow = "#c4b28a",
	grey = "#5c6066",
	green = "#8a9a7b",
	blue = "#8ba4b0",
	red = "#c4746e",
}

local conditions = {
	buffer_not_empty = function()
		return vim.fn.empty(vim.fn.expand("%:t")) ~= 1
	end,
	hide_in_width = function()
		return vim.fn.winwidth(0) > 80
	end,
	check_git_workspace = function()
		local filepath = vim.fn.expand("%:p:h")
		local gitdir = vim.fn.finddir(".git", filepath .. ";")
		return gitdir and #gitdir > 0 and #gitdir < #filepath
	end,
}

local config = {
	options = {
		component_separators = "",
		section_separators = "",
		theme = {
			normal = { c = { fg = colors.fg, bg = colors.bg } },
			inactive = { c = { fg = colors.fg, bg = colors.bg } },
		},
	},
	sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_y = {},
		lualine_z = {},
		lualine_c = {},
		lualine_x = {},
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_y = {},
		lualine_z = {},
		lualine_c = {},
		lualine_x = {},
	},
}

local function ins_left(component)
	table.insert(config.sections.lualine_c, component)
end

local function ins_right(component)
	table.insert(config.sections.lualine_x, component)
end

ins_left({
	function()
		local mode = vim.fn.mode()

		local mode_map = {
			n = "NORMAL",
			i = "INSERT",
			v = "VISUAL",
			V = "V-LINE",
			["\22"] = "V-BLOCK",
			c = "COMMAND",
			R = "REPLACE",
			t = "TERMINAL",
		}

		return mode_map[mode] or mode
	end,

	color = function()
		local mode_color = {
			n = colors.grey,
			i = colors.green,
			v = colors.blue,
			V = colors.blue,
			["\22"] = colors.blue,
			c = colors.red,
			R = colors.yellow,
			t = colors.red,
		}

		return { fg = mode_color[vim.fn.mode()], gui = "bold" }
	end,
})

ins_left({
	"filename",
	path = 1,
	cond = conditions.buffer_not_empty,
	color = { fg = colors.fg },
})

ins_left({
	"branch",
	icon = "",
	color = { fg = colors.grey },
})

ins_left({
	"diff",
	symbols = { added = " ", modified = " ", removed = " " },
	diff_color = {
		added = { fg = colors.grey },
		modified = { fg = colors.grey },
		removed = { fg = colors.grey },
	},
	cond = conditions.hide_in_width,
})

ins_left({
	function()
		return "%="
	end,
})

ins_right({
	function()
		local client_name

		for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
			client_name = client.name
			break
		end

		if not client_name then
			return ""
		end

		local ft = vim.bo.filetype
		local icon = ""

		if _G.MiniIcons then
			icon = _G.MiniIcons.get("filetype", ft)
		else
			local ok, mini_icons = pcall(require, "mini.icons")
			if ok then
				icon = mini_icons.get("filetype", ft)
			end
		end

		return string.format("%s %s", icon, client_name)
	end,
	color = { fg = colors.fg },
})

ins_right({
	function()
		local line = vim.fn.line(".")
		local col = vim.fn.virtcol(".")
		return string.format("Ln %d, Col %d", line, col)
	end,
	color = { fg = colors.grey },
})

ins_right({
	"diagnostics",
	sources = { "nvim_diagnostic" },
	symbols = { error = " ", warn = " ", info = " " },
	diagnostics_color = {
		error = { fg = colors.red },
		warn = { fg = colors.yellow },
		info = { fg = colors.blue },
	},
})

lualine.setup(config)
