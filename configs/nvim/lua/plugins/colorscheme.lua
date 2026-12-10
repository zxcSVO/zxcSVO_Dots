return {
  -- 1. Установка Everforest (активная тема)
  {
    "neanias/everforest-nvim",
    name = "everforest",
    lazy = false,
    priority = 1000,
    config = function()
      require("everforest").setup({ background = "hard" })
    end,
  },

  -- 2. Установка Gruvbox (выключена, но лежит про запас)
  {
    "ellisonleao/gruvbox.nvim",
    enabled = false, -- Отключена, чтобы не мешала Everforest
    lazy = false,
    priority = 1000,
    opts = { ... }, -- сюда можете скопировать настройки из example.lua
  },

  -- 3. Указываем LazyVim, какую тему использовать
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "everforest", -- Явно говорим использовать Everforest
    },
  },
}
