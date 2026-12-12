return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function ()
      local langs = {
          "python",
          "lua",
          "json",
          "html",
          "vimdoc",
          "query",
          "markdown",
          "c",
          "cpp",
      }
      require("nvim-treesitter").install(langs)
      vim.api.nvim_create_autocmd('FileType', {
        pattern = langs,
        callback = function()
            vim.treesitter.start()
        end,
      })
  end
}
