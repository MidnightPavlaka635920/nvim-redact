vim.api.nvim_create_user_command("Redact", function()
    require("redact").redact()
end, {})

vim.keymap.set("x", "<leader>r", function()
    local start_pos = vim.fn.getpos("v")
    local end_pos = vim.fn.getpos(".")

    require("redact").redact(start_pos, end_pos, vim.fn.mode())
end, {
    desc = "Redact selection",
})
