-- ==========================================
-- GameChecker.lua
-- Returns a function to get the PlaceId
-- ==========================================
return {
    getPlaceId = function()
        return tostring(game.PlaceId)
    end
}
