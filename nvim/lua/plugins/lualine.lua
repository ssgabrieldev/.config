return {
  "nvim-lualine/lualine.nvim",
  lazy = false,
  config = function()
    local lualine_companion = require("lualine.component"):extend()
    lualine_companion.processing = false
    lualine_companion.spinner_index = 1
    lualine_companion.spinner_symbols = {
      "·",
      "•",
      "●",
    }

    function lualine_companion:init(options)
      lualine_companion.super.init(self, options)

      local group = vim.api.nvim_create_augroup("CodeCompanionHooks", {})

      vim.api.nvim_create_autocmd({ "User" }, {
        pattern = "CodeCompanionRequest*",
        group = group,
        callback = function(request)
          if request.match == "CodeCompanionRequestStarted" then
            self.processing = true
          elseif request.match == "CodeCompanionRequestFinished" then
            self.processing = false
          end
        end,
      })
    end

    function lualine_companion:update_status()
      if self.processing then
        self.spinner_index = (self.spinner_index % #lualine_companion.spinner_symbols) + 1
        return "AI " .. lualine_companion.spinner_symbols[self.spinner_index]
      end

      return ""
    end

    lualine_companion:init()

    require("lualine").setup({
      options = {
        globalstatus = true,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        refresh = {
          refresh_time = 120,
          statusline = 120
        }
      },
      sections = {
        lualine_x = {
          "encoding",
          "fileformat",
          "filetype",
          function() return lualine_companion:update_status() end
        }
      }
    })
  end,
}
