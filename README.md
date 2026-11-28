# idac-auto-steamworksmod — out-of-tree FFB proxy for Initial D THE ARCADE

This is a small IDAC mod to hot reload the SteamworksMod in IDAC when running under Proton.

## Installation

### 1. Install SteamworksMod

Install [SteamworksMod](https://gitea.tendokyu.moe/puniru/SteamworksMod) as per the instructions of the repository. Delete the enabled.txt file, as this mod takes care of loading the mod for you.

### 2. Install AutoSteamworksMod

Download .zip archive from releases, drag and drop its contents into `IDAC/App/App/DAC`.

### 3. Ensure EnableHotReloadSystem is turned on

Navigate to `IDAC/App/App/DAC/WindowsNoEditor/GameProject/Binaries/Win64/ue4ss` and open up UE4SS-settings.ini. Under [General], make sure `EnableHotReloadSystem = 1`

### 3. Launch the game through Steam and Steam Proton

1. Launch Steam and the game with this mod enabled. The game will run as Spacewars (appid 480).
2. Press F4 when prompted.
3. Either create a lobby and invite other players. Or join to a lobby.
4. The game will automatically connect players when required players are connected.

## Uninstall

1. Remove `AutoSteamworksMod` from `IDAC/App/App/DAC/WindowsNoEditor/GameProject/Binaries/Win64/ue4ss/Mods`
2. Remove `steam_appid.txt` from `IDAC/App/App/DAC/AMDaemon`

## How it works

Loading the mod at game startup makes its `SteamInternal_SteamAPI_Init` run before the game/Steam context is ready. This mod waits 45 seconds after the game is launched before enabling the mod and hot reloading ue4ss to allow the mod to load. Setting the appid to 480 allows SteamInternal_SteamAPI_Init to actually recognize the game as a valid Steam game that can use the Steam Common Redistributables.
