local Config = require("noice.config")
local Nui = require("noice.ui.popupmenu.nui")

describe("popupmenu nui", function()
  before_each(function()
    Config.setup()
  end)

  after_each(function()
    Nui.on_hide()
  end)

  it("updates the scrollbar when the menu shrinks", function()
    local function state(count)
      local items = {}
      for i = 1, count do
        items[i] = { word = "item" .. i }
      end
      return {
        items = items,
        selected = -1,
        grid = 1,
        row = 1,
        col = 1,
      }
    end

    Nui.show(state(25))
    local big = vim.api.nvim_win_get_height(Nui.menu.winid)
    assert.is_true(Nui.scroll.visible)

    Nui.show(state(2))
    local small = vim.api.nvim_win_get_height(Nui.menu.winid)
    assert.is_true(small < big)
    assert.is_false(Nui.scroll.visible)
  end)
end)
