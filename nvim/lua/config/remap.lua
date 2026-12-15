local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ex", vim.cmd.Ex)


--- Telescope (Fuzzy Finding) ---

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

--- Copy-Pasting ---

vim.keymap.set("n", "<leader>y", "\"+y", {desc = "Copy to the system clipboard"})
vim.keymap.set("v", "<leader>y", "\"+y", {desc = "Copy to the system clipboard"})
vim.keymap.set("n", "<leader>Y", "\"+Y", {desc = "Copy to the end of line"})
vim.keymap.set("n", "<leader>Y", "\"+yy", {desc = "Copy the entire line"})
vim.keymap.set("v", "<leader>Y", "\"+yy", {desc = "Copy the entire line"})

--- Editor Remaps ---

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {desc = "Clear highlighted search"})


--- Auto Compile and Run Code ---

vim.keymap.set("n", "<F5>", function()
    vim.cmd("write")
    local file = vim.fn.expand("%")
    local ext = vim.fn.expand("%:e")
    local output = vim.fn.expand("%:r")

    local commands = {
        java = "javac " .. file .. " && java " .. output,
        py = "python3 " .. file,
        c = "gcc " .. file .. " -o " .. output .. " && ./" .. output,
        cpp = "g++ " .. file .. " -o " .. output .. " && ./" .. output
    }

    local cmd = commands[ext]
    
    if cmd then
        vim.cmd("split | terminal " .. cmd)
    else
        print("Unsupported file type: " .. ext)
    end

end, {desc = "Compile and Run the current file"})
