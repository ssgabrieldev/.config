local M = require("lualine.component"):extend()

M.processing = false
M.spinner_index = 1

local spinner_symbols = {
  "·",
  "•",
  "●",
}

function M:init(options)
  M.super.init(self, options)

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

function M:update_status()
  local label = "AI"

  if self.processing then
    self.spinner_index = (self.spinner_index % #spinner_symbols) + 1
    label = label .. " " .. spinner_symbols[self.spinner_index]
  end

  return label
end

return M
