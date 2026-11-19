return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	opts = {
		options = {
			show_buffer_close_icons = false,
			sort_by = "insert_after_current",
			indicator = {
				style = "underline",
			},
			separator_style = "slant",
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(_, level)
				local icon = level:match("error") and "" or (level:match("warning") and "" or "")
				return icon
			end,
		},
	},
	config = function(_, opts)
		require("bufferline").setup(opts)
		vim.keymap.set("n", "[b", "<cmd>BufferLineCyclePrev<cr>")
		vim.keymap.set("n", "]b", "<cmd>BufferLineCycleNext<cr>")
	end,
}
