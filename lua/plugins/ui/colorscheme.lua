local active = "matcha" -- "nordic_custom" | "blossom" | "nordic" | "rose_pine" | "matcha"

return {
	"AlexvZyl/nordic.nvim",
	name = "nordic",
	lazy = false,
	priority = 1000,
	config = function()
		vim.cmd.colorscheme(active)
	end,
}
