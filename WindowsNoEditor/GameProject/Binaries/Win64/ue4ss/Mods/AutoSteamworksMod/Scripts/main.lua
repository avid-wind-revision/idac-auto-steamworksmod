-- AutoSteamworksMod
--
-- Starts SteamworksMod after the game has finished booting, so its SteamAPI
-- initialisation runs after the game/Steam context is ready.  Loading the C++
-- mod at game startup deadlocks under Proton; starting it later via UE4SS's
-- RestartMod (the same thing Ctrl+R does) works and initialises as AppID 480.
--
-- Requirements:
--   * SteamworksMod is installed but DISABLED at startup
--     (no enabled.txt in Mods/SteamworksMod; keep it as enabled.txt.off)
--   * launch.bat sets SteamAppId=480 / SteamGameId=480
--   * steam_appid.txt next to the game exe contains 480
--
-- If F4 still reports "SteamAPI_Init failed", the game was not ready yet:
-- increase DELAY_MS (e.g. 60000) and relaunch.

local DELAY_MS = 45000

print(string.format("[AutoSteamworksMod] SteamworksMod will start in %d s\n", DELAY_MS // 1000))

ExecuteWithDelay(DELAY_MS, function()
    print("[AutoSteamworksMod] starting SteamworksMod now\n")
    RestartMod("SteamworksMod")
end)
