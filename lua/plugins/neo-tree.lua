return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.picker = opts.picker or {}
      opts.picker.sources = opts.picker.sources or {}

      opts.picker.sources.explorer = vim.tbl_deep_extend(
        "force",
        opts.picker.sources.explorer or {},
        {
          layout = {
            preset = "sidebar",
            preview = false,
            layout = {
              width = 80,
              min_width = 80,
            },
          },
          auto_close = true,
          hidden = true,
          ignored = true,
        }
      )
    end,
  },
}
