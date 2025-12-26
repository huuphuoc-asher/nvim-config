
return {
  {
    "javiorfo/nvim-soil",
    ft = "plantuml", -- lazy-load only for PlantUML files
    dependencies = { "javiorfo/nvim-nyctophilia" }, -- optional syntax/colors
    opts = {
      actions = {
        redraw = false,
      },
      -- optional: use PlantUML jar instead of system plantuml
      -- puml_jar = "/path/to/plantuml.jar",

      image = {
        darkmode = false,
        format = "png", -- "png" or "svg"
        execute_to_open = function(img)
          return "nsxiv -b " .. img -- change this if you don't use nsxiv
          -- examples:
          -- return "xdg-open " .. img
          -- return "feh " .. img
        end,
      },
    },
  },
}
