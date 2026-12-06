return {
  -- Option 1: Install the colorscheme plugin
  -- { "Senal-D-A-Gunaratna/matugen.nvim" },
  -- lazy = false,
  -- priority = 1000,

  -- Configure LazyVim to load it on startup
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
