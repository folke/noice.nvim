---@module 'luassert'

local Config = require("noice.config")
local Msg = require("noice.ui.msg")

describe("showcmd status", function()
  it("shows pending keys and clears when the command completes", function()
    Config.setup()
    local status = require("noice").api.status.command

    Msg.on_showcmd("msg_showcmd", { { 0, "1", 0 } })
    assert.equals("1", status.get())
    assert.is_true(status.has())

    Msg.on_showcmd("msg_showcmd", { { 0, "12", 0 } })
    assert.equals("12", status.get())

    Msg.on_showcmd("msg_showcmd", {})
    assert.is_nil(status.get())
    assert.is_false(status.has())
  end)
end)
