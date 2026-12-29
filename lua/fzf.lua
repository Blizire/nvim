-- Open files interactively with fzf, without requiring a Neovim plugin.
-- Requires fzf and find on PATH.

local function select_file()
  if vim.fn.executable('fzf') == 0 then
    vim.notify('fzf is not installed; install fzf to use <leader>ff', vim.log.levels.WARN)
    return
  end

  -- fzf prints the selection to the terminal, so save it separately for Neovim.
  local selection_file = vim.fn.tempname()
  local bind = 'enter:execute-silent(printf "%s\\n" {1} > '
    .. vim.fn.shellescape(selection_file) .. ')+accept'
  local command = 'find . -type f -not -path "./.git/*" | fzf --bind '
    .. vim.fn.shellescape(bind)

  local bufnr = vim.api.nvim_create_buf(false, true)
  local winid = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_buf(0, bufnr)

  vim.api.nvim_create_autocmd('TermClose', {
    buffer = bufnr,
    nested = true,
    callback = function()
      if vim.fn.filereadable(selection_file) == 0 then
        return
      end

      local selection = vim.fn.readfile(selection_file)[1]
      vim.fn.delete(selection_file)
      if not selection or selection == '' then
        return
      end

      local file_bufnr = vim.fn.bufadd(selection)
      vim.api.nvim_buf_call(file_bufnr, vim.cmd.edit)
      if vim.api.nvim_win_is_valid(winid) then
        vim.api.nvim_win_set_buf(winid, file_bufnr)
      else
        vim.api.nvim_win_set_buf(0, file_bufnr)
      end
    end,
  })

  local job = vim.fn.termopen(command)
  if job == 0 then
    vim.notify('Unable to start fzf', vim.log.levels.WARN)
    return
  end

  -- termopen leaves us in Normal mode; start in Terminal-mode immediately.
  vim.cmd('startinsert')
end

vim.keymap.set('n', '<leader>ff', select_file, { desc = 'Search files with fzf' })
