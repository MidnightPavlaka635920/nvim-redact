vim.api.nvim_create_user_command("Redact", function()
    require("redact").redact()
end, {})
