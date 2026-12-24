-- Loader for :colorscheme rose_pine
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "matcha"
require("lush")(require("lush_theme.matcha"))
