# PerfectDumpster

PerfectDumpster is a FiveM dumpster diving resource built for qb-core with ox_target integration, letting players search dumpsters across the map for recyclable materials and rare tools. It features a configurable loot table with chance and amount ranges, server-side per-dumpster cooldowns, a qb-core progress bar with animation, and a sleek red-themed NUI that displays loot results with smooth animations.

## Install

1. Drop the `PerfectDumpster` folder into your server's `resources` directory.
2. Make sure `qb-core` and `ox_target` are installed and started before this resource.
3. Add `ensure PerfectDumpster` to your `server.cfg`.

## Use

1. Restart your server or run `refresh` and `ensure PerfectDumpster`.
2. In game, walk up to any dumpster and use the ox_target interaction "Search Dumpster".
3. Your character plays a searching animation while a progress bar fills.
4. When the search finishes, the red-themed loot UI opens showing everything you found; items are added to your inventory automatically.
5. Close the UI with the X button or the Escape key.
6. Each dumpster has a cooldown (default 120 seconds) before it can be searched again.

## Configuration

Edit `config.lua` to customize:

- `SearchTime` - duration of the search in milliseconds
- `TargetDistance` - interaction distance for the target option
- `AnimDict` / `AnimName` - search animation
- `Loot` - items with chance percentage and min/max amounts
- `Cooldown` - seconds before a dumpster can be searched again
- `XpPerSearch` - XP awarded per search (stored server side)

---

More FiveM resource projects by EnderDevelopment: https://github.com/EnderDevelopment

Project page: https://dash.enderdevelopment.com/community/ac998594-01e8-42f5-ab71-ee40fe37139f?utm_source=github&utm_medium=readme&utm_campaign=auto_publish&utm_content=ac998594-01e8-42f5-ab71-ee40fe37139f
