return {
  {
    "folke/which-key.nvim",
    opts = {
      -- Ignore mappings starting with 0 or 9 (e.g. the `00` / `99` terminal toggles).
      -- Otherwise which-key grabs `0` / `9` as prefix triggers and waits forever,
      -- which breaks the built-in `0` motion (go to start of line).
      filter = function(mapping)
        return not (mapping.lhs and mapping.lhs:match("^[09]"))
      end,
    },
  },
}
