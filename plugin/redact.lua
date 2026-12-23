vim.api.nvim_create_user_command("Redact", function()
    vim.notify("Use Visual mode and press <leader>r")
end, {})

vim.keymap.set("x", "<leader>r", function()
    local start_pos = vim.fn.getpos("v")
    local end_pos = vim.fn.getpos(".")
    local mode = vim.fn.visualmode()

    require("redact").redact(start_pos, end_pos, mode)
end, {
    desc = "Redact selection",
})
