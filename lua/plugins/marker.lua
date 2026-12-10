vim.pack.add({
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },
})

local harpoon = require("harpoon")
harpoon:setup()

vim.keymap.set("n", "<leader>a", function()
	harpoon:list():add()
end)

local function toggle_telescope(harpoon_files)
	local conf = require("telescope.config").values

	local make_finder = function()
		local paths = {}
		for _, item in ipairs(harpoon_files.items) do
			table.insert(paths, item.value)
		end

		return require("telescope.finders").new_table({
			results = paths,
		})
	end

	require("telescope.pickers")
		.new({}, {
			prompt_title = "",
			results_title = "",
			preview_title = "",
			finder = make_finder(),
			previewer = conf.file_previewer({}),
			sorter = conf.generic_sorter({}),
			attach_mappings = function(prompt_bufnr, map)
				map("i", "<C-d>", function()
					local state = require("telescope.actions.state")
					local selected_entry = state.get_selected_entry()
					local current_picker = state.get_current_picker(prompt_bufnr)

					table.remove(harpoon_files.items, selected_entry.index)
					current_picker:refresh(make_finder())
				end)
				return true
			end,
		})
		:find()
end

vim.keymap.set("n", "<leader>fm", function()
	toggle_telescope(harpoon:list())
end)

for i = 1, 9 do
	vim.keymap.set("n", "<C-" .. i .. ">", function()
		harpoon:list():select(i)
	end)
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = "harpoon",
	callback = function()
		vim.wo.winhl = "NormalFloat:Normal,FloatBorder:Normal"
	end,
})
