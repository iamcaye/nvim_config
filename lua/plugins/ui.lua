vim.cmd.colorscheme("ayu")

require("which-key").setup({
	delay = 0,
	spec = {
		{ "<leader>a", group = "AI" },
		{ "<leader>c", group = "Code", mode = { "n", "x" } },
		{ "<leader>d", group = "Document" },
		{ "<leader>g", group = "Git" },
		{ "<leader>h", group = "Hunk/Harpoon" },
		{ "<leader>s", group = "Search" },
		{ "<leader>t", group = "Terminal" },
		{ "<leader>u", group = "UI toggles" },
		{ "<leader>w", group = "Workspace" },
	},
})

require("snacks").setup({
	bigfile = { enabled = true },
	lazygit = { enabled = true },
	indent = { enabled = true },
	input = { enabled = true },
	notifier = { enabled = true },
	quickfile = { enabled = true },
	statuscolumn = { enabled = true },
	words = { enabled = true },
	explorer = { enabled = true },
	picker = { enabled = true },
})

Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.line_number():map("<leader>ul")
Snacks.toggle
	.option("conceallevel", {
		off = 0,
		on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
		name = "Conceal Level",
	})
	:map("<leader>uc")
Snacks.toggle.inlay_hints():map("<leader>uh")
Snacks.toggle.indent():map("<leader>ug")
Snacks.toggle.dim():map("<leader>uD")
Snacks.toggle({
	name = "Treesitter Context",
	get = function()
		return require("treesitter-context").enabled()
	end,
	set = function(state)
		require("treesitter-context")[state and "enable" or "disable"]()
	end,
}):map("<leader>ut")

vim.keymap.set("n", "<leader>z", function()
	Snacks.zen()
end, { desc = "Toggle Zen Mode" })
vim.keymap.set("n", "<leader>Z", function()
	Snacks.zen.zoom()
end, { desc = "Toggle Zoom" })
vim.keymap.set("n", "<leader>.", function()
	Snacks.scratch()
end, { desc = "Toggle Scratch Buffer" })
vim.keymap.set("n", "<leader>S", function()
	Snacks.scratch.select()
end, { desc = "Select Scratch Buffer" })
vim.keymap.set("n", "<leader>n", function()
	Snacks.notifier.show_history()
end, { desc = "Notification History" })
vim.keymap.set("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Delete Buffer" })

vim.keymap.set("n", "<leader>gg", function()
	Snacks.lazygit()
end, { desc = "Lazygit" })

vim.keymap.set("n", "<leader>gk", function()
	Snacks.terminal("kommit")
end, { desc = "Kommit" })

vim.keymap.set("n", "<leader>gd", function()
	Snacks.terminal("hunk diff")
end, { desc = "Hunk" })

vim.keymap.set("n", "<leader>gbc", function()
	local branch = vim.trim(vim.fn.system("git rev-parse --abbrev-ref HEAD"))
	if vim.v.shell_error ~= 0 then
		vim.notify("Not a git repository", vim.log.levels.ERROR)
		return
	end
	vim.fn.setreg("+", branch)
	vim.notify("Copied branch: " .. branch)
end, { desc = "Copy Branch Name" })

vim.keymap.set("n", "<leader>\\", function()
	Snacks.explorer()
end, { desc = "Toggle Explorer" })

vim.keymap.set("n", "<leader>ep", function()
	Snacks.picker()
end, { desc = "Toggle Picker" })
