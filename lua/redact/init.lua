local M = {}

M.config = {
    char = "█",
}

function M.redact()
    local start_pos = vim.fn.getpos("'<")
    local end_pos = vim.fn.getpos("'>")

    local mode = vim.fn.visualmode()

    if mode ~= "v" and mode ~= "V" and mode ~= "\22" then
        vim.notify("Unsupported visual mode: " .. vim.inspect(mode))
        return
    end

    local lines = vim.fn.getregion(
        start_pos,
        end_pos,
        { type = mode }
    )

    for i, line in ipairs(lines) do
        lines[i] = string.rep(
            M.config.char,
            vim.fn.strchars(line)
        )
    end

    vim.api.nvim_buf_set_text(
        0,
        start_pos[2] - 1,
        start_pos[3] - 1,
        end_pos[2] - 1,
        end_pos[3],
        lines
    )
    return M;
end
