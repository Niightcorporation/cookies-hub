local games = {
    [101051454784523]  = "https://raw.githubusercontent.com/Niightcorporation/cookies-hub/main/malambersamaopah.lua",
    [86291575339764]  = "https://raw.githubusercontent.com/Niightcorporation/cookies-hub/refs/heads/main/doom-mountain.lua",
   [125289832258417]  = "https://raw.githubusercontent.com/Niightcorporation/cookies-hub/main/luckybloxfreeugc.lua",
   [118697556586883]  = "https://raw.githubusercontent.com/Niightcorporation/cookies-hub/refs/heads/main/homeless-simulator.lua",
   [106267220422944]  = "https://raw.githubusercontent.com/Niightcorporation/cookies-hub/refs/heads/main/warnet-topia.lua"
}

local universeId = game.GameId
local placeId    = game.PlaceId
local scriptURL  = games[universeId]

print(string.format("[CookiesHub] PlaceId: %d | UniverseId: %d", placeId, universeId))

if scriptURL then
    print(string.format("[CookiesHub] Game supported! UniverseId: %d", universeId))
    print("[CookiesHub] Loading script...")

    local ok, err = pcall(function()
        local fn, loadErr = loadstring(game:HttpGet(scriptURL))
        if not fn then error(loadErr) end
        fn()
    end)

    if not ok then
        warn(string.format("[CookiesHub] Gagal load script: %s", tostring(err)))
    end
else
    warn(string.format(
        "\n[CookiesHub] Game belum didukung!\nPlaceId: %d\nUniverseId: %d!",
        placeId, universeId
    ))
end