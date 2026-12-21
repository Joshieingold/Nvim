-- JSP (JavaServer Pages) filetype support
-- Comment: <%-- ... --%> (not sent to browser, unlike <!-- -->)

local M = {}

-- Set comment string for JSP comments
vim.bo.commentstring = "<%-- %s --%>"

-- Add matchpairs for angle brackets (%)
vim.opt_local.matchpairs:append("<:>")

-- Optional: Configure indentation for JSP files
-- Using 2-space indent, align body with opening tag
-- See https://github.com/neovim/nvim-lspconfig/blob/master/doc/lsp.md#indentation
M.indent = function(mode)
	mode = mode or ""

	local lines = {}
	local comment_line
	for i, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, -1, false)) do
		if string.match(line, "<%-%-") then
			comment_line = i
		end

		-- Indent content between < and >, but not inside comments
		local indent_str = ""
		if #line > 0 and not string.match(line, ".*--%>") and (not comment_line or i >= comment_line) then
			-- Simple indentation for lines with code (no comment marker)
			indent_str = string.rep(" ", 4)
		end

		table.insert(lines, line)
	end

	return vim.tbl_map(function(l)
		l = string.match(l, ".*") .. l:sub(1, -#l) -- strip trailing newline if any
		return indent_str .. l
	end, lines)
end

-- Set commentstring globally for buffer
vim.api.nvim_buf_set_var(0, "commentstring", "<%-- %s --%>")

return M
