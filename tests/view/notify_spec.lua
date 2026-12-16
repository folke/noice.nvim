---@module 'luassert'

local Config = require("noice.config")
local NotifyView = require("noice.view.backend.notify")

describe("notify backend", function()
  it("sizes notifications without deprecated vim.str_utfindex", function()
    Config.setup()
    local buf = vim.api.nvim_create_buf(false, true)
    local win = vim.api.nvim_open_win(buf, false, {
      relative = "editor",
      width = 10,
      height = 2,
      row = 0,
      col = 0,
      style = "minimal",
    })
    local view = NotifyView({ title = "Notification" })
    view.get_render = function()
      return function(b)
        vim.api.nvim_buf_set_lines(b, 0, -1, false, { "hello", "世界" })
      end
    end

    local str_utfindex = vim.str_utfindex
    vim.str_utfindex = function()
      error("vim.str_utfindex is deprecated")
    end
    local ok, err = pcall(function()
      view:notify_render({}, nil, nil)(buf, {}, {}, {
        minimum_width = function()
          return 1
        end,
        max_width = function()
          return 100
        end,
        max_height = function()
          return 100
        end,
      })
    end)
    vim.str_utfindex = str_utfindex
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
    if vim.api.nvim_buf_is_valid(buf) then
      vim.api.nvim_buf_delete(buf, { force = true })
    end
    assert(ok, err)
  end)
end)
