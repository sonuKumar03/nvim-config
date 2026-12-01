return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local treesitter = require("nvim-treesitter")
			local languages = {
				"lua",
				"vim",
				"vimdoc",
				"query",
				"markdown",
				"markdown_inline",
				"typescript",
				"tsx",
				"javascript",
				"angular",
				"python",
				"go",
				"bash",
				"json",
				"yaml",
				"dockerfile",
				"html",
				"css",
				"scss",
				"c",
				"cpp",
			}

			treesitter.setup()
			treesitter.install(languages)

			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					local ok = pcall(vim.treesitter.start, args.buf)
					if ok then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		keys = {
			{
				"<CR>",
				function()
					local node = vim.treesitter.get_node()
					if not node then
						return
					end
					local sr, sc, er, ec = node:range()
					vim.fn.setpos("'<", { 0, sr + 1, sc + 1, 0 })
					vim.fn.setpos("'>", { 0, er + 1, ec, 0 })
					vim.cmd("normal! gv")
				end,
				mode = "n",
				desc = "Incremental selection: start",
			},
			{
				"<CR>",
				function()
					local node = vim.treesitter.get_node()
					if not node then
						return
					end
					local parent = node:parent()
					if not parent then
						return
					end
					local sr, sc, er, ec = parent:range()
					vim.fn.setpos("'<", { 0, sr + 1, sc + 1, 0 })
					vim.fn.setpos("'>", { 0, er + 1, ec, 0 })
					vim.cmd("normal! gv")
				end,
				mode = "x",
				desc = "Incremental selection: expand",
			},
			{
				"<BS>",
				function()
					local node = vim.treesitter.get_node()
					if not node then
						return
					end
					local child = node:child(0)
					local target = child or node
					local sr, sc, er, ec = target:range()
					vim.fn.setpos("'<", { 0, sr + 1, sc + 1, 0 })
					vim.fn.setpos("'>", { 0, er + 1, ec, 0 })
					vim.cmd("normal! gv")
				end,
				mode = "x",
				desc = "Incremental selection: shrink",
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			enable = true,
			max_lines = 3,
			min_window_height = 0,
			line_numbers = true,
			multiline_threshold = 20,
			trim_scope = "outer",
			mode = "cursor",
		},
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			local textobjects = require("nvim-treesitter-textobjects")

			textobjects.setup({
				select = {
					lookahead = true,
					selection_modes = {
						["@function.outer"] = "V",
						["@function.inner"] = "V",
						["@class.outer"] = "V",
						["@class.inner"] = "V",
						["@loop.outer"] = "V",
						["@loop.inner"] = "V",
						["@conditional.outer"] = "V",
						["@conditional.inner"] = "V",
					},
				},
			})

			-- Select
			local select = require("nvim-treesitter-textobjects.select").select_textobject
			vim.keymap.set({ "x", "o" }, "af", function()
				select("@function.outer", "textobjects")
			end, { desc = "Treesitter: Select function" })
			vim.keymap.set({ "x", "o" }, "if", function()
				select("@function.inner", "textobjects")
			end, { desc = "Treesitter: Select inside function" })
			vim.keymap.set({ "x", "o" }, "ac", function()
				select("@class.outer", "textobjects")
			end, { desc = "Treesitter: Select class" })
			vim.keymap.set({ "x", "o" }, "ic", function()
				select("@class.inner", "textobjects")
			end, { desc = "Treesitter: Select inside class" })
			vim.keymap.set({ "x", "o" }, "al", function()
				select("@loop.outer", "textobjects")
			end, { desc = "Treesitter: Select loop" })
			vim.keymap.set({ "x", "o" }, "il", function()
				select("@loop.inner", "textobjects")
			end, { desc = "Treesitter: Select inside loop" })
			vim.keymap.set({ "x", "o" }, "aa", function()
				select("@parameter.outer", "textobjects")
			end, { desc = "Treesitter: Select parameter" })
			vim.keymap.set({ "x", "o" }, "ia", function()
				select("@parameter.inner", "textobjects")
			end, { desc = "Treesitter: Select inside parameter" })
			vim.keymap.set({ "x", "o" }, "ai", function()
				select("@conditional.outer", "textobjects")
			end, { desc = "Treesitter: Select conditional" })
			vim.keymap.set({ "x", "o" }, "ii", function()
				select("@conditional.inner", "textobjects")
			end, { desc = "Treesitter: Select inside conditional" })
			vim.keymap.set({ "x", "o" }, "a=", function()
				select("@assignment.outer", "textobjects")
			end, { desc = "Treesitter: Select assignment" })
			vim.keymap.set({ "x", "o" }, "i=", function()
				select("@assignment.inner", "textobjects")
			end, { desc = "Treesitter: Select inside assignment" })
			vim.keymap.set({ "x", "o" }, "ar", function()
				select("@return.outer", "textobjects")
			end, { desc = "Treesitter: Select return" })
			vim.keymap.set({ "x", "o" }, "ir", function()
				select("@return.inner", "textobjects")
			end, { desc = "Treesitter: Select inside return" })

			-- Move: jump to next/previous text object (repeatable with ; and ,)
			local move = require("nvim-treesitter-textobjects.move")
			local rep = require("nvim-treesitter-textobjects.repeatable_move")

			vim.keymap.set({ "n", "x", "o" }, ";", rep.repeat_last_move_next, { desc = "Repeat last move forward" })
			vim.keymap.set({ "n", "x", "o" }, ",", rep.repeat_last_move_previous, { desc = "Repeat last move backward" })
			vim.keymap.set({ "n", "x", "o" }, "f", rep.builtin_f_expr, { expr = true, desc = "Find char forward" })
			vim.keymap.set({ "n", "x", "o" }, "F", rep.builtin_F_expr, { expr = true, desc = "Find char backward" })
			vim.keymap.set({ "n", "x", "o" }, "t", rep.builtin_t_expr, { expr = true, desc = "Till char forward" })
			vim.keymap.set({ "n", "x", "o" }, "T", rep.builtin_T_expr, { expr = true, desc = "Till char backward" })

			vim.keymap.set({ "n", "x", "o" }, "]f", function()
				move.goto_next_start("@function.outer", "textobjects")
			end, { desc = "Next function start" })
			vim.keymap.set({ "n", "x", "o" }, "]F", function()
				move.goto_next_end("@function.outer", "textobjects")
			end, { desc = "Next function end" })
			vim.keymap.set({ "n", "x", "o" }, "[f", function()
				move.goto_previous_start("@function.outer", "textobjects")
			end, { desc = "Prev function start" })
			vim.keymap.set({ "n", "x", "o" }, "[F", function()
				move.goto_previous_end("@function.outer", "textobjects")
			end, { desc = "Prev function end" })
			vim.keymap.set({ "n", "x", "o" }, "]c", function()
				move.goto_next_start("@class.outer", "textobjects")
			end, { desc = "Next class start" })
			vim.keymap.set({ "n", "x", "o" }, "[c", function()
				move.goto_previous_start("@class.outer", "textobjects")
			end, { desc = "Prev class start" })
			vim.keymap.set({ "n", "x", "o" }, "]l", function()
				move.goto_next_start("@loop.outer", "textobjects")
			end, { desc = "Next loop start" })
			vim.keymap.set({ "n", "x", "o" }, "[l", function()
				move.goto_previous_start("@loop.outer", "textobjects")
			end, { desc = "Prev loop start" })
			vim.keymap.set({ "n", "x", "o" }, "]i", function()
				move.goto_next_start("@conditional.outer", "textobjects")
			end, { desc = "Next conditional start" })
			vim.keymap.set({ "n", "x", "o" }, "[i", function()
				move.goto_previous_start("@conditional.outer", "textobjects")
			end, { desc = "Prev conditional start" })

			-- Swap: reorder parameters
			local swap = require("nvim-treesitter-textobjects.swap")
			vim.keymap.set("n", "<leader>a", function()
				swap.swap_next("@parameter.inner")
			end, { desc = "Swap parameter forward" })
			vim.keymap.set("n", "<leader>A", function()
				swap.swap_previous("@parameter.inner")
			end, { desc = "Swap parameter backward" })
		end,
	},
}
