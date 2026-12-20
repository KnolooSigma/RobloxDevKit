# RobloxDevKit

An early-stage collection of reusable Luau modules for Roblox experiences.

## Installation

Use Rojo with `default.project.json`, or manually create ModuleScripts named Inventory, Cooldown and UIAnimator in a RobloxDevKit folder in ReplicatedStorage. Put DataStore and PlayerStats in a RobloxDevKitServer folder in ServerScriptService. Copy the corresponding source into each ModuleScript.

## Inventory

```lua
local Inventory = require(game.ReplicatedStorage.RobloxDevKit.Inventory)
local bag = Inventory.new()
bag:Add("Potion", 3)
print(bag:Count("Potion"))
assert(bag:Remove("Potion", 1))
```

## Cooldown

```lua
local cooldown = require(game.ReplicatedStorage.RobloxDevKit.Cooldown).new()
if cooldown:Try("Dash", 2) then
    print("Dash allowed")
end
```

Use server-side instances for authoritative gameplay. Clear unused keys.

## UI animation

From a LocalScript, require UIAnimator and call `UIAnimator.Scale(button, 1.1, 0.2)` or `UIAnimator.Tween(button, {BackgroundTransparency = 0.5}, 0.2)`. Both return a Tween.

## Player statistics

From a server script, require PlayerStats from ServerScriptService.RobloxDevKitServer. Call `PlayerStats.Create(player, {Coins = 0})` and `PlayerStats.Add(player, "Coins", 5)`.

## Persistence

From a server script:

```lua
local store = require(game.ServerScriptService.RobloxDevKitServer.DataStore).new("PlayerData_v1")
local ok, data = store:Load(player.UserId)
if not ok then
    warn(data)
    return -- Never overwrite data after a failed load.
end
local saved, err = store:Update(player.UserId, function(old)
    old = old or {Coins = 0}
    old.Coins += 1
    return old
end)
if not saved then warn(err) end
```

Use a published test experience with API access enabled. This wrapper does not implement retries, session locking, autosaving or shutdown handling. Save replaces the entire record; prefer atomic Update for concurrent changes. Do not use this as a production persistence system without additional safeguards.

## Testing

Copy examples/SmokeTest.server.luau into a server Script in Studio and run the experience. The included smoke test covers basic inventory and cooldown operations. Studio execution has not yet been verified.

## Contributing

Bug reports, reproducible examples and small focused pull requests are welcome. Never include credentials or private player data.

## License

MIT (retain the LICENSE generated when creating your GitHub repository).
