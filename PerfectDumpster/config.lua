Config = {}

-- Time in ms to search a dumpster
Config.SearchTime = 8000

-- Distance to show the target option
Config.TargetDistance = 2.0

-- Animation name
Config.AnimDict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@'
Config.AnimName = 'machinic_loop_mechandplayer'

-- Loot table: chance is a percentage, min/max amount
Config.Loot = {
    { item = 'plastic',           label = 'Plastic',        chance = 45, min = 1, max = 3 },
    { item = 'metalscrap',        label = 'Metal Scrap',    chance = 35, min = 1, max = 4 },
    { item = 'copper',            label = 'Copper',         chance = 25, min = 1, max = 2 },
    { item = 'glass',             label = 'Glass',          chance = 20, min = 1, max = 2 },
    { item = 'rubber',            label = 'Rubber',         chance = 18, min = 1, max = 3 },
    { item = 'iron',              label = 'Iron',           chance = 15, min = 1, max = 2 },
    { item = 'steel',             label = 'Steel',          chance = 12, min = 1, max = 2 },
    { item = 'lockpick',          label = 'Lockpick',       chance = 4,  min = 1, max = 1 },
    { item = 'screwdriverset',    label = 'Screwdriver Set', chance = 3, min = 1, max = 1 },
}

-- Cooldown per dumpster (seconds)
Config.Cooldown = 120

-- XP given per search (stored server side, can be used for progression)
Config.XpPerSearch = 10
