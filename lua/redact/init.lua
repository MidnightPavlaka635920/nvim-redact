local M = {}

M.config = {
    char = "█",
}

function M.setup(opts)
    M.config = vim.tbl_deep_extend(
        "force",
        M.config,
        opts or {}
    )
end

function M.redact(start_pos, end_pos, mode)

    if mode ~= "v" and mode ~= "V" and mode ~= "\22" then
        vim.notify("Unsupported mode: " .. vim.inspect(mode))
        return
    end

    local lines = vim.fn.getregion(
        start_pos,
        end_pos,
        { type = mode }
    )

    if #lines == 0 then return end

    local first = start_pos
    local last = end_pos

    if first[2] > last[2] or
       (first[2] == last[2] and first[3] > last[3]) then
        first, last = last, first
    end

    for i, line in ipairs(lines) do
        lines[i] = string.rep(
            M.config.char,
            vim.fn.strchars(line)
        )
    end

    vim.api.nvim_buf_set_text(
        0,
        first[2] - 1,
        first[3] - 1,
        last[2] - 1,
        last[3],
        lines
    )
end

return M
