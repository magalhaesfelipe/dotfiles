return {
  "saghen/blink.cmp",
  version = "1.*",
  dependencies = {
    { "Kaiser-Yang/blink-cmp-dictionary", dependencies = { "nvim-lua/plenary.nvim" } },
  },
  opts = function(_, opts)
    -- Disable completion on non-code / notes files (.txt, .log, .raw, .todo)
    opts.enabled = function()
      if vim.bo.buftype == "prompt" or vim.b.completion == false then
        return false
      end

      local disabled_filetypes = { "text", "plaintext", "log", "raw", "todo" }
      if vim.tbl_contains(disabled_filetypes, vim.bo.filetype) then
        return false
      end

      local bufname = vim.api.nvim_buf_get_name(0)
      local ext = vim.fn.fnamemodify(bufname, ":e"):lower()
      local disabled_extensions = { "txt", "log", "raw", "todo" }
      if vim.tbl_contains(disabled_extensions, ext) then
        return false
      end

      return true
    end

    opts.keymap = vim.tbl_deep_extend("force", opts.keymap or {}, {
      preset = "default",
      ["<CR>"] = { "select_and_accept", "fallback" },
      ["<Tab>"] = { "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "snippet_backward", "fallback" },
      ["<C-y>"] = { "select_and_accept" },
    })

    opts.sources = opts.sources or {}
    -- Replace LazyVim's default list (using opts as a function prevents opts_extend from re-adding "buffer")
    opts.sources.default = { "lsp", "path", "snippets" }
    opts.sources.per_filetype = vim.tbl_deep_extend("force", opts.sources.per_filetype or {}, {
      text = {},
      plaintext = {},
      log = {},
      raw = {},
      todo = {},
      kitty = { "dictionary", "kitty_values" },
    })
    opts.sources.providers = vim.tbl_deep_extend("force", opts.sources.providers or {}, {
      lsp = {
        fallbacks = {},
        -- Filter out plain-text word suggestions (`abc` / CompletionItemKind.Text) from LSPs like vtsls
        transform_items = function(_, items)
          return vim.tbl_filter(function(item)
            return item.kind ~= require("blink.cmp.types").CompletionItemKind.Text
          end, items)
        end,
      },
      path = { fallbacks = {} },
      buffer = { enabled = false },
      kitty_values = { name = "Kitty", module = "kitty.kitty_values", score_offset = 10 },
      dictionary = {
        module = "blink-cmp-dictionary",
        name = "Dict",
        min_keyword_length = 2,
        opts = {
          dictionary_files = function()
            if vim.bo.filetype == "kitty" then
              return { vim.fn.expand("~/.config/nvim/dict/kitty.txt") }
            end
            return {}
          end,
        },
      },
    })
  end,
}
