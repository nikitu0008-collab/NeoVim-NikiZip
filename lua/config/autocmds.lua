local group = vim.api.nvim_create_augroup("NikiZip", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- Reopen files at the last edit position
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(args)
    local buf = args.buf
    if vim.bo[buf].buftype ~= "" then
      return
    end

    local ft = vim.bo[buf].filetype
    if ft == "gitcommit" or ft == "gitrebase" or ft == "help" then
      return
    end

    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local line_count = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
