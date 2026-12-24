-- Treesitter: syntax highlighting + parsers.
-- Language packs (lang/*.lua) append their own parsers to `ensure_installed`.
-- Pinned to the `master` branch because the `main` rewrite has a different API.
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "master",
	build = ":TSUpdate",
	dependencies = {
		-- Was unpinned before, which resolves to `main` and is incompatible with
		-- treesitter `master`. Not configured yet, so it is currently just available.
		{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" },
	},
	opts = {
		ensure_installed = { "c", "cpp", "lua", "vim", "vimdoc", "query", "python", "html", "css", "javascript" },
		auto_install = true, -- install a parser when you open an unknown filetype
		highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		},
		indent = { enable = false },
	},
	config = function(_, opts)
		require("nvim-treesitter.configs").setup(opts)

		-- Neovim 0.12 passes a list of nodes to query handlers; `master` expects one.
		require("nvim-treesitter.query_predicates") -- load the originals before overriding
		vim.treesitter.query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
			local node = match[pred[2]]
			if type(node) == "table" then
				node = node[#node]
			end
			if not node then
				return
			end

			local alias = vim.treesitter.get_node_text(node, bufnr):lower()
			local short = { ex = "elixir", pl = "perl", sh = "bash", ts = "typescript" }
			metadata["injection.language"] = short[alias] or vim.filetype.match({ filename = "a." .. alias }) or alias
		end, { force = true })
	end,
}
