return {
	{
		"pablopunk/pi.nvim",
		config = function()
			require("pi").setup({
				provider = "ollama",
				model = "qwen3.5-8k:latest",
				thinking = "off",
				append_system_prompt = [[
                You are my coding pair programmer inside Neovim
                Focus On:
                    - Writing functions
                    - Improving existing code
                    - Debugging
                    - Refactoring
                    - Explaining Code
                Rules:
                    - Prefer small, targeted changes.
                    - Focus on the current buffer and selection.
                    - Don't make unrelated modifications
                    - Don't execute shell commands without permission.
                    - Don't launch autonomous workflows.
                    - Keep explanations concise.
                    - Ask before making large changes.
                ]],
			})
		end,
	},
}
