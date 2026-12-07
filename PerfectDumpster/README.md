# PerfectDumpster

Dumpster diving resource for FiveM with **qb-core** and **ox_target**, featuring a red-themed NUI.

## Features
- Search dumpsters via ox_target
- Configurable loot table with chances and amounts
- Per-dumpster cooldown (server side)
- qb-core progress bar + animation
- Sleek red-themed loot results UI
- Escape key or X button to close the UI

## Installation
1. Drop `PerfectDumpster` into your `resources` folder
2. Make sure `qb-core` and `ox_target` are started
3. Add `ensure PerfectDumpster` to your `server.cfg`

## Configuration
Edit `config.lua` to change:
- `SearchTime` - how long a search takes
- `Loot` - items, chances and amounts
- `Cooldown` - seconds before a dumpster can be searched again

## Items used
plastic, metalscrap, copper, glass, rubber, iron, steel, lockpick, screwdriverset
