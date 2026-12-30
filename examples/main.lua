-- Type /device in the chat to see what you are playing on.
local Mobile = require("Mobile")

registerCommand("device", function(playerId)
    local mobile = Mobile.isPlayerMobile(playerId)
    if mobile == nil then
        sendMessage(playerId, 0xFFFFFFFF, "Still checking, try again in a moment.")
    elseif mobile then
        sendMessage(playerId, 0xFFFFFFFF, "You are on a phone.")
    else
        sendMessage(playerId, 0xFFFFFFFF, "You are on a PC.")
    end
end)
