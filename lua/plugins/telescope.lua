local function build_fzf_native(path)
	vim.notify("Building telescope-fzf-native...", vim.log.levels.INFO)
	local res = vim.system({ "make" }, { cwd = path }):wait()
	if res.code ~= 0 then
		vim.notify("telescope-fzf-native build failed:\n" .. (res.stderr or ""), vim.log.levels.ERROR)
		return false
	end
	return true
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "telescope-fzf-native.nvim" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("telescope-fzf-native.nvim")
			end
			build_fzf_native(ev.data.path)
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope-frecency.nvim" },
})

local no_title = {
	prompt_title = "",
	results_title = "",
	preview_title = "",
}

require("telescope").setup({
	defaults = {
		layout_strategy = "bottom_pane",
		layout_config = {
			bottom_pane = {
				height = 0.3,
				preview_width = 0.5,
				prompt_position = "top",
			},
		},
		border = true,
		borderchars = {
			prompt = { "─", " ", " ", " ", "─", "─", " ", " " },
			results = { "─", " ", " ", " ", "─", "─", " ", " " },
			preview = { " ", " ", " ", "│", "|", " ", " ", " " },
		},
		path_display = { "filename_first" },
		sorting_strategy = "ascending",
		prompt_prefix = " ",
		entry_prefix = "  ",
		prompt_title = "",
		results_title = "",
		preview_title = "",
	},
	pickers = {
		find_files = no_title,
		live_grep = no_title,
		buffers = no_title,
		help_tags = no_title,
		git_status = no_title,
		diagnostics = no_title,
	},
	extensions = {
		fzf = {
			fuzzy = true,
			override_generic_sorter = true,
			override_file_sorter = true,
			case_mode = "smart_case",
		},
		["ui-select"] = {
			require("telescope.themes").get_ivy({}),
		},
		frecency = {
			show_filter_column = false,
			hide_current_buffer = true,
			preceding = "opened",
			prompt_title = false,
			results_title = false,
			preview_title = false,
		},
	},
})

-- PackChanged only fires on install/update, so rebuild here if a build was ever missed
local fzf_path = vim.fn.stdpath("data") .. "/site/pack/core/opt/telescope-fzf-native.nvim"
local fzf_ok = vim.uv.fs_stat(fzf_path .. "/build/libfzf.so") ~= nil or build_fzf_native(fzf_path)
if fzf_ok then
	require("telescope").load_extension("fzf")
end
require("telescope").load_extension("ui-select")
require("telescope").load_extension("frecency")

vim.api.nvim_set_hl(0, "TelescopeBorder", { link = "FloatBorder" })
vim.api.nvim_set_hl(0, "TelescopePromptBorder", { link = "FloatBorder" })
vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { link = "FloatBorder" })
vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { link = "FloatBorder" })

vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { silent = true })
vim.keymap.set(
	"n",
	"<leader>fp",
	'<cmd>Telescope find_files cwd=~/.config/nvim path_display={"filename_first"}<cr>',
	{ silent = true }
)
vim.keymap.set(
	"n",
	"<leader>fr",
	'<cmd>Telescope frecency workspace=CWD path_display={"filename_first"}<cr>',
	{ silent = true }
)
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { silent = true })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { silent = true })
vim.keymap.set("n", "<leader>fd", "<cmd>Telescope diagnostics<cr>", { silent = true })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { silent = true })
vim.keymap.set("n", "<leader>fu", "<cmd>Telescope git_status<cr>", { silent = true })
vim.keymap.set("n", "<leader>f.", "<cmd>Telescope resume<cr>", { silent = true })
