return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "fish", "bash", "lua", "json", "vim", "go", "rust", "python",
        "html", "css", "javascript", "toml", "htmldjango",
      })
    end,
  },
}
