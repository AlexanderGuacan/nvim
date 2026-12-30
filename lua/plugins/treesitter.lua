return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"bash",
			"c",
			"cmake",
			"cpp",
			"html",
			"javascript",
			"json",
			"jsx",
			"lua",
			"markdown",
			"markdown_inline",
			"regex",
			"tsx",
			"typescript",
		})
	end,
}
