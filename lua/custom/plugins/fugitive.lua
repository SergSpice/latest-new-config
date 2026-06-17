return {
  'tpope/vim-fugitive',
  config = function()
    vim.keymap.set('n', '<leader>gs', vim.cmd.Git)
    vim.keymap.set('n', 'gu', '<cmd>diffget //2<CR>')
    vim.keymap.set('n', 'gh', '<cmd>diffget //3<CR>')

    -- Override fugitive's <leader>ca to use gitmoji instead
    vim.keymap.set('n', '<leader>ca', function()
      require('telescope').extensions.gitmoji.gitmoji()
    end, { desc = '[C]ommit with gitmoji' })
  end,
}
