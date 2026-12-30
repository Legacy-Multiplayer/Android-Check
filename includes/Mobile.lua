-- Tells you if a player is on a phone. Just require it; there is nothing to start.
--
--     local Mobile = require("Mobile")
--     if Mobile.isPlayerMobile(playerId) then ... end

local Mobile = {}

local VIEW = 64000             -- web view ID used for a moment while asking
local RETRY_MS = 10000         -- ask again this often until the player answers
local EVENT = "mobile:answer"
local ASSET = "web/mobile-check.html"

local answers = {}             -- [playerId] = true (phone) or false (PC)

---Is this player on a phone?
---@param playerId integer
---@return boolean|nil mobile true on a phone, false on PC, nil while not known yet
function Mobile.isPlayerMobile(playerId)
    return answers[playerId]
end

-- Opens a tiny page on the player's side. The page answers, then it is closed.
local function ask(playerId)
    if answers[playerId] == nil and not (isPlayerNPC and isPlayerNPC(playerId)) then
        destroyWebView(playerId, VIEW)
        createWebView(playerId, VIEW, "asset://" .. ASSET, 0, 0, 0.01, 0.01, true, 0)
    end
end

local function start()
    assert(registerAsset(ASSET, false) > 0, "Mobile: missing file assets/" .. ASSET)
    forEachPlayer(ask)         -- players who were here before a script reload
    createTimer(function() forEachPlayer(ask) end, RETRY_MS, true)
end

addEvent(EVENT, true)
addEventHandler(EVENT, function(playerId, mobile)
    if answers[playerId] == nil and type(mobile) == "boolean" then
        answers[playerId] = mobile
        destroyWebView(playerId, VIEW)
    end
end)

addEventHandler("onMainScriptInit", start)
addEventHandler("onScriptInit", start)
addEventHandler("onPlayerConnect", ask)
addEventHandler("onPlayerDisconnect", function(playerId)
    answers[playerId] = nil
end)

return Mobile
