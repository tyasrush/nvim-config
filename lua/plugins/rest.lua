return {
  {
    "rest-nvim/rest.nvim",
    ft = "http",
    build = false,
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/nvim-nio",
      "j-hui/fidget.nvim",
      "lunarmodules/lua-mimetypes",
      {
        "manoelcampos/xml2lua",
        config = function(plugin)
          package.path = package.path .. ";" .. plugin.dir .. "/?.lua"
        end,
      },
    },
    keys = {
      { "<leader>rr", "<cmd>Rest run<cr>",        desc = "Run request under cursor" },
      { "<leader>rl", "<cmd>Rest last<cr>",       desc = "Re-run last request" },
      { "<leader>ro", "<cmd>Rest open<cr>",       desc = "Open results pane" },
      { "<leader>re", "<cmd>Rest env select<cr>", desc = "Select .env file" },
      { "<leader>rs", "<cmd>Rest env show<cr>",   desc = "Show active .env variables" },
      { "<leader>rc", "<cmd>Rest cookies<cr>",    desc = "Edit cookies file" },
      { "<leader>rg", "<cmd>Rest logs<cr>",       desc = "Open rest.nvim logs" },
    },
  }
}
