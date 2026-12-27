return {
  {
    "raihanmd/pdfreader.nvim",
    lazy = false,
    dependencies = {
      "folke/snacks.nvim",
      "nvim-telescope/telescope.nvim",
      {
        "3rd/image.nvim",
        opts = {
          backend = "ueberzug",
          processor = "magick_cli",
          max_width_window_percentage = 100,
          max_height_window_percentage = 90,
        },
      },
    },
    config = function()
      require("pdfreader").setup()
    end,
  },
}
