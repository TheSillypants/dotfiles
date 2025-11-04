return{
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      ensure_installed = { "vim", "bash", "lua", "python", "vimdoc", "markdown", "markdown-inline", "python" }
      auto_install = true
      highlight = {
	enable = true
      }
    end,
  }
}
