return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local harpoon = require("harpoon")
		harpoon:setup()
		local keymap = vim.keymap.set

		keymap("n", "<leader>ha", function()
			harpoon:list():add()
		end, { desc = "Harpoon: Add file" })

		keymap("n", "<leader>hh", function()
			harpoon.ui:toggle_quick_menu(harpoon:list())
		end, { desc = "Harpoon: Quick menu" })

		for i = 1, 4 do
			keymap("n", "<M-" .. i .. ">", function()
				harpoon:list():select(i)
			end, { desc = "Harpoon: File " .. i })
		end
	end
}
