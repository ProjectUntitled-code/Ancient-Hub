-- GameChecker.lua
-- Detects current Roblox PlaceId
local function getPlaceId()
    return tostring(game.PlaceId)
end

return {
    getPlaceId = getPlaceId,
}
