vim.pack.add({
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },
})

local harpoon = require("harpoon")
harpoon:setup()
vim.keymap.set("n", "<leader>a", function()
	harpoon:list():add()
end)
vim.keymap.set("n", "<leader>fm", function()
	harpoon.ui:toggle_quick_menu(harpoon:list(), {
		title = "",
	})
end)
for i = 1, 9 do
	vim.keymap.set("n", "<M-" .. i .. ">", function()
		harpoon:list():select(i)
	end)
end
vim.api.nvim_create_autocmd("FileType", {
	pattern = "harpoon",
	callback = function()
		vim.wo.winhl = "NormalFloat:Normal,FloatBorder:Normal"
	end,
})
