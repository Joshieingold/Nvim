return {
	{
		"pablopunk/pi.nvim",
		config = function()
			local pi = require("pi")
			local context = require("pi.context")
			local config = require("pi.config")

			pi.setup({
				provider = "ollama",
				model = "qwen3.5-8k:latest",
				thinking = "off",
				ui = "statusline", -- no more floating window in the middle
				tools = {},
				skills = false,
				extensions = false,
				context = {
					max_bytes = 8000,
					ask = {
						surrounding_lines = 20,
					},
					selection = {
						surrounding_lines = 10,
					},
					diagnostics = {
						enabled = false,
					},
				},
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
                    - Always reply with a short summary of what you did.
                    - If asked a question, answer it without editing files.
                    - If a change would be large, describe it instead of making it.
                ]],
			})

			-- Response panel on the right
			local buf

			local function open_panel()
				if not (buf and vim.api.nvim_buf_is_valid(buf)) then
					buf = vim.api.nvim_create_buf(false, true)
					vim.bo[buf].filetype = "markdown"
					vim.api.nvim_buf_set_name(buf, "pi://response")
				end
				local win = vim.fn.bufwinid(buf)
				if win == -1 then
					win = vim.api.nvim_open_win(buf, false, {
						split = "right",
						win = -1,
						width = math.floor(vim.o.columns * 0.35),
					})
					vim.wo[win].wrap = true
					vim.wo[win].linebreak = true
					vim.wo[win].number = false
					vim.wo[win].relativenumber = false
				end
			end

			local function set_title(text)
				local win = vim.fn.bufwinid(buf)
				if win ~= -1 then
					vim.wo[win].winbar = " pi: " .. text:gsub("%%", "%%%%")
				end
			end

			local function append(text)
				if not vim.api.nvim_buf_is_valid(buf) then
					return
				end
				local row = vim.api.nvim_buf_line_count(buf) - 1
				local col = #vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1]
				vim.api.nvim_buf_set_text(buf, row, col, row, col, vim.split(text, "\n", { plain = true }))
				local win = vim.fn.bufwinid(buf)
				if win ~= -1 and win ~= vim.api.nvim_get_current_win() then
					vim.api.nvim_win_set_cursor(win, { vim.api.nvim_buf_line_count(buf), 0 })
				end
			end

			local function ask(range)
				local source = vim.api.nvim_get_current_buf()
				if not context.buffer_is_file_backed(source) then
					return vim.notify("pi needs a file", vim.log.levels.ERROR)
				end
				vim.ui.input({ prompt = context.format_prompt_label(source, range) }, function(input)
					if not input or input == "" then
						return
					end
					if pi.is_running() then
						return vim.notify("pi is already running", vim.log.levels.WARN)
					end
					open_panel()
					append("## " .. input .. "\n\n")

					pi.run({
						message = input,
						bufnr = source,
						build_context = function()
							if range then
								return context.get_visual_context(source, config.get(), range)
							end
							return context.get_buffer_context(source, config.get())
						end,
						on_text = append,
						on_done = function()
							append("\n\n")
						end,
					})

					-- Show progress at the top of the panel
					local timer = vim.uv.new_timer()
					timer:start(
						0,
						200,
						vim.schedule_wrap(function()
							if timer:is_closing() then
								return
							end
							if pi.is_running() then
								set_title(pi.statusline())
							else
								set_title("idle")
								timer:close()
							end
						end)
					)
				end)
			end

			vim.api.nvim_create_user_command("PiChat", function()
				ask(nil)
			end, {})

			vim.api.nvim_create_user_command("PiChatSelection", function(opts)
				ask(context.get_visual_selection_range(opts))
			end, { range = true })

			vim.keymap.set("n", "<leader>ai", ":PiChat<CR>", { desc = "Ask pi" })
			vim.keymap.set("v", "<leader>ai", ":PiChatSelection<CR>", { desc = "Ask pi (selection)" })
		end,
	},
}
