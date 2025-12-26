return {
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    opts = {
      default_view = "body",
      display_mode = "split",
      split_direction = "vertical",
      lsp = {
        filetypes = { "http", "rest", "json", "yaml", "bruno", "javascript", "lua" },
      },
      icons = {
        inlay = "",
      },
    },
    keys = {
      { "<leader>kr", function() require("kulala").run() end, desc = "Kulala: Run request" },
      { "<leader>kR", function() require("kulala").run_all() end, desc = "Kulala: Run all requests" },
      { "<leader>kc", function() require("kulala").copy() end, desc = "Kulala: Copy as cURL" },
      { "<leader>ke", function() require("kulala").set_selected_env() end, desc = "Kulala: Select env" },
      { "<leader>kt", function() require("kulala").toggle_view() end, desc = "Kulala: Toggle view" },
      {
        "<leader>kh",
        function()
          local ui = require("kulala.ui")
          if ui.get_kulala_window() then
            require("kulala").close()
          else
            require("kulala").open()
          end
        end,
        desc = "Kulala: Toggle UI",
      },
    },
  },
}
