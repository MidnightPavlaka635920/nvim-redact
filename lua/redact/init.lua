local M = {}

M.config = {
    char = "█",
}

function M.redact()
    local start_pos = vim.fn.getpos("'<")
    local end_pos = vim.fn.getpos("'>")

    local lines = vim.fn.getregion(
        start_pos,
        end_pos,
        { type = vim.fn.visualmode() }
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
end

function M.setup(opts)
    M.config = vim.tbl_deep_extend(
        "force",
        M.config,
        opts or {}
    )
end

return M
