-- Matcha: a soft, tea-green dark colorscheme for Neovim.
-- Edit this file and use :Lushify for live preview.
-- Background transparency follows vim.g.transparent_background (true by default).

local lush = require("lush")
local hsl = lush.hsl

local transparent = vim.g.transparent_background ~= false

-- Matcha palette
local bg = hsl("#1B1F17") -- steeped leaf
local bg_alt = hsl("#242A1F") -- surface
local bg_highlight = hsl("#3D4733") -- selection
local fg = hsl("#E8EAD9") -- milk foam
local fg_dim = hsl("#A6B092") -- subtle
local muted = hsl("#78826A") -- dried leaf
local sakura = hsl("#E5B9B5") -- sakura
local bright = hsl("#C5E063") -- fresh matcha (bright accent)
local hojicha = hsl("#DDA876") -- roasted tea
local matcha = hsl("#A9C76C") -- matcha
local jade = hsl("#6FBF9A") -- jade
local mint = hsl("#A8D8C4") -- mint
local oat = hsl("#D9CFA3") -- oat milk
local honey = hsl("#E8C66E") -- honey
local azuki = hsl("#DE7C72") -- red bean
local none = "NONE"
local editor_bg = transparent and none or bg
local float_bg = transparent and none or bg_alt
local selection_bg = bg_highlight

---@diagnostic disable: undefined-global
return lush(function(injected)
	local sym = injected.sym

	return {
		-- Core editor ---------------------------------------------------------
		Normal({ fg = fg, bg = editor_bg }),
		NormalNC({ fg = fg, bg = editor_bg }),
		NormalFloat({ fg = fg, bg = float_bg }),
		FloatBorder({ fg = muted, bg = float_bg }),
		FloatTitle({ fg = bright, bg = float_bg, gui = "bold" }),
		SignColumn({ fg = muted, bg = editor_bg }),
		FoldColumn({ fg = muted, bg = editor_bg }),
		EndOfBuffer({ fg = transparent and muted or bg_alt }),
		NonText({ fg = muted }),
		Whitespace({ fg = bg_highlight }),
		Conceal({ fg = muted }),
		Directory({ fg = matcha, gui = "bold" }),
		Title({ fg = bright, gui = "bold" }),
		MatchParen({ fg = bright, bg = bg_highlight, gui = "bold" }),
		Search({ fg = bg, bg = honey }),
		IncSearch({ fg = bg, bg = sakura, gui = "bold" }),
		CurSearch({ IncSearch }),
		Visual({ bg = selection_bg }),
		VisualNOS({ Visual }),
		Cursor({ fg = bg, bg = bright }),
		lCursor({ Cursor }),
		CursorLine({ bg = transparent and none or bg_alt }),
		CursorColumn({ CursorLine }),
		ColorColumn({ bg = transparent and none or bg_alt }),
		LineNr({ fg = muted }),
		CursorLineNr({ fg = bright, gui = "bold" }),
		WinSeparator({ fg = bg_highlight }),
		VertSplit({ WinSeparator }),
		StatusLine({ fg = fg, bg = transparent and none or bg_alt }),
		StatusLineNC({ fg = muted, bg = transparent and none or bg_alt }),
		TabLine({ fg = fg_dim, bg = transparent and none or bg_alt }),
		TabLineSel({ fg = bright, bg = bg_highlight, gui = "bold" }),
		TabLineFill({ bg = editor_bg }),
		Pmenu({ fg = fg, bg = bg_alt }),
		PmenuSel({ fg = bg, bg = bright, gui = "bold" }),
		PmenuSbar({ bg = bg_highlight }),
		PmenuThumb({ bg = matcha }),
		WildMenu({ fg = bg, bg = bright }),
		QuickFixLine({ bg = bg_highlight }),
		Folded({ fg = muted, bg = transparent and none or bg_alt }),
		WinBar({ fg = fg_dim, bg = editor_bg }),
		WinBarNC({ fg = muted, bg = editor_bg }),
		MsgArea({ fg = fg, bg = editor_bg }),
		ModeMsg({ fg = mint, gui = "bold" }),
		MoreMsg({ fg = mint }),
		Question({ fg = mint, gui = "bold" }),
		ErrorMsg({ fg = azuki, gui = "bold" }),
		WarningMsg({ fg = honey }),

		-- Syntax --------------------------------------------------------------
		Comment({ fg = muted, gui = "italic" }),
		Constant({ fg = hojicha }),
		String({ fg = oat }),
		Character({ String }),
		Number({ fg = hojicha }),
		Boolean({ fg = hojicha, gui = "bold" }),
		Float({ Number }),
		Identifier({ fg = fg }),
		Function({ fg = jade }),
		Statement({ fg = sakura }),
		Conditional({ fg = sakura }),
		Repeat({ fg = sakura }),
		Label({ fg = matcha }),
		Operator({ fg = bright }),
		Keyword({ fg = matcha }),
		Exception({ fg = azuki }),
		PreProc({ fg = matcha }),
		Include({ fg = matcha }),
		Define({ fg = matcha }),
		Macro({ fg = hojicha }),
		PreCondit({ fg = matcha }),
		Type({ fg = mint }),
		StorageClass({ fg = matcha }),
		Structure({ fg = mint }),
		Typedef({ fg = mint }),
		Special({ fg = hojicha }),
		SpecialChar({ fg = hojicha }),
		Tag({ fg = sakura }),
		Delimiter({ fg = fg_dim }),
		SpecialComment({ fg = muted, gui = "italic" }),
		Debug({ fg = azuki }),
		Underlined({ fg = jade, gui = "underline" }),
		Ignore({ fg = muted }),
		Error({ fg = azuki, gui = "bold,underline" }),
		Todo({ fg = bg, bg = honey, gui = "bold" }),

		-- Tree-sitter captures -------------------------------------------------
		sym("@comment")({ Comment }),
		sym("@comment.documentation")({ fg = muted, gui = "italic" }),
		sym("@constant")({ Constant }),
		sym("@constant.builtin")({ fg = hojicha, gui = "italic" }),
		sym("@constant.macro")({ Macro }),
		sym("@string")({ String }),
		sym("@string.escape")({ fg = bright, gui = "bold" }),
		sym("@string.regex")({ fg = honey }),
		sym("@character")({ Character }),
		sym("@number")({ Number }),
		sym("@boolean")({ Boolean }),
		sym("@function")({ Function }),
		sym("@function.call")({ Function }),
		sym("@function.builtin")({ fg = jade, gui = "italic" }),
		sym("@function.method")({ Function }),
		sym("@function.method.call")({ Function }),
		sym("@constructor")({ fg = mint }),
		sym("@parameter")({ fg = fg_dim }),
		sym("@variable")({ fg = fg }),
		sym("@variable.builtin")({ fg = sakura, gui = "italic" }),
		sym("@property")({ fg = mint }),
		sym("@field")({ fg = mint }),
		sym("@type")({ Type }),
		sym("@type.builtin")({ fg = mint, gui = "italic" }),
		sym("@attribute")({ fg = honey }),
		sym("@keyword")({ Keyword }),
		sym("@keyword.function")({ fg = matcha }),
		sym("@keyword.return")({ fg = sakura, gui = "bold" }),
		sym("@keyword.operator")({ fg = bright }),
		sym("@operator")({ Operator }),
		sym("@punctuation.delimiter")({ fg = fg_dim }),
		sym("@punctuation.bracket")({ fg = fg_dim }),
		sym("@punctuation.special")({ fg = sakura }),
		sym("@tag")({ fg = sakura }),
		sym("@tag.attribute")({ fg = mint }),
		sym("@tag.delimiter")({ fg = muted }),

		-- Diagnostics and LSP -------------------------------------------------
		DiagnosticError({ fg = azuki }),
		DiagnosticWarn({ fg = honey }),
		DiagnosticInfo({ fg = jade }),
		DiagnosticHint({ fg = mint }),
		DiagnosticOk({ fg = matcha }),
		DiagnosticUnderlineError({ gui = "undercurl", sp = azuki }),
		DiagnosticUnderlineWarn({ gui = "undercurl", sp = honey }),
		DiagnosticUnderlineInfo({ gui = "undercurl", sp = jade }),
		DiagnosticUnderlineHint({ gui = "undercurl", sp = mint }),
		DiagnosticVirtualTextError({ fg = azuki, bg = transparent and none or bg_alt }),
		DiagnosticVirtualTextWarn({ fg = honey, bg = transparent and none or bg_alt }),
		DiagnosticVirtualTextInfo({ fg = jade, bg = transparent and none or bg_alt }),
		DiagnosticVirtualTextHint({ fg = mint, bg = transparent and none or bg_alt }),
		LspReferenceText({ bg = bg_highlight }),
		LspReferenceRead({ bg = bg_highlight }),
		LspReferenceWrite({ bg = bg_highlight }),
		LspInlayHint({ fg = muted, gui = "italic" }),

		-- Git signs ------------------------------------------------------------
		GitSignsAdd({ fg = matcha }),
		GitSignsChange({ fg = honey }),
		GitSignsDelete({ fg = azuki }),

		-- Common plugin groups ------------------------------------------------
		WhichKey({ fg = bright, gui = "bold" }),
		WhichKeyGroup({ fg = matcha }),
		WhichKeyDesc({ fg = fg }),
		TelescopeNormal({ fg = fg, bg = float_bg }),
		TelescopeBorder({ fg = muted, bg = float_bg }),
		TelescopeSelection({ fg = bright, bg = bg_highlight, gui = "bold" }),
		TelescopeMatching({ fg = mint, gui = "bold" }),
		SnacksPickerMatch({ fg = mint, gui = "bold" }),
		SnacksPickerSelected({ fg = bright, bg = bg_highlight }),
		SnacksPickerDir({ fg = muted }),
		SnacksPickerGitStatusUntracked({ fg = mint }),
		SnacksPickerGitStatusAdded({ fg = matcha }),
		SnacksPickerGitStatusModified({ fg = honey }),
		SnacksPickerGitStatusDeleted({ fg = azuki }),
		CmpItemAbbr({ fg = fg }),
		CmpItemAbbrMatch({ fg = bright, gui = "bold" }),
		CmpItemKind({ fg = matcha }),
		CmpItemMenu({ fg = muted, gui = "italic" }),
	}
end)
