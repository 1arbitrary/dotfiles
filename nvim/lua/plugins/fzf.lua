return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {},
	config = function()
		local keymap = vim.keymap.set
		keymap("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find files" })
		keymap("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "Live grep" })
		keymap("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { desc = "Buffers" })
		keymap("n", "<leader>fr", "<cmd>FzfLua oldfiles<CR>", { desc = "Recent files" })
		keymap("n", "<leader>fc", "<cmd>FzfLua grep_cword<CR>", { desc = "Word under cursor" })
		keymap("n", "<leader>fh", "<cmd>FzfLua helptags<CR>", { desc = "Help tags" })
		keymap("n", "<leader>fk", "<cmd>FzfLua keymaps<CR>", { desc = "Keymaps" })

		keymap("n", "<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", { desc = "Document symbols" })
		keymap("n", "<leader>fS", "<cmd>FzfLua lsp_workspace_symbols<CR>", { desc = "Workspace symbols" })

		keymap("n", "<leader>fd", "<cmd>FzfLua diagnostics_document<CR>", { desc = "Document diagnostics" })
		keymap("n", "<leader>fD", "<cmd>FzfLua diagnostics_workspace<CR>", { desc = "Workspace diagnostics" })

		keymap("n", "<leader>fo", "<cmd>FzfLua oldfiles<CR>", { desc = "Old files" })
		keymap("n", "<leader>fw", "<cmd>FzfLua grep<CR>", { desc = "Grep string" })
		keymap("n", "<leader>f/", "<cmd>FzfLua blines<CR>", { desc = "Search current buffer" })

		keymap("n", "<leader>fF", "<cmd>FzfLua files hidden=true<CR>", { desc = "Find hidden files" })
	end
}
