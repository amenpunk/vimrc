return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local colors = require("material.colors")
      local e, m = colors.editor, colors.main

      local fg_dark = "#1a1a1a"
      local bg_b = "#323232"
      local bg_c = "#212121"

      -- Igualar StatusLine al fondo de lualine_c para evitar cuadros #323232 tras resets (%*) de plugins como trouble.nvim
      local function sync_statusline_hl()
        vim.api.nvim_set_hl(0, "StatusLine", { fg = e.fg, bg = bg_c })
        vim.api.nvim_set_hl(0, "StatusLineNC", { fg = e.disabled, bg = bg_c })
      end
      sync_statusline_hl()
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("lualine_material_statusline_bg", { clear = true }),
        callback = sync_statusline_hl,
      })

      opts.options = opts.options or {}
      opts.options.globalstatus = true
      opts.options.theme = {
        normal = {
          a = { fg = fg_dark, bg = e.accent, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        insert = {
          a = { fg = fg_dark, bg = m.green, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        visual = {
          a = { fg = fg_dark, bg = m.purple, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        replace = {
          a = { fg = fg_dark, bg = m.red, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        command = {
          a = { fg = fg_dark, bg = m.yellow, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        terminal = {
          a = { fg = fg_dark, bg = m.cyan, gui = "bold" },
          b = { fg = e.title, bg = bg_b },
          c = { fg = e.fg, bg = bg_c },
        },
        inactive = {
          a = { fg = e.disabled, bg = bg_c },
          b = { fg = e.disabled, bg = bg_c },
          c = { fg = e.disabled, bg = bg_c },
        },
      }

      opts.tabline = nil
    end,
  },
}
