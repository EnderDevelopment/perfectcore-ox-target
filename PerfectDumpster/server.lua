local QBCore = exports['qb-core']:GetCoreObject()

local cooldowns = {}

local function onCooldown(netId)
    local now = os.time()
    if cooldowns[netId] and (now - cooldowns[netId]) < Config.Cooldown then
        return true
    end
    return false
end

RegisterNetEvent('PerfectDumpster:server:search', function(netId)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end

    if onCooldown(netId) then
        TriggerClientEvent('QBCore:Notify', src, 'This dumpster was already searched', 'error')
        return
    end

    cooldowns[netId] = os.time()

    local loot = {}

    for _, entry in ipairs(Config.Loot) do
        local roll = math.random(1, 100)
        if roll <= entry.chance then
            local amount = math.random(entry.min, entry.max)
            if Player.Functions.AddItem(entry.item, amount) then
                loot[#loot + 1] = {
                    item = entry.item,
                    label = entry.label,
                    amount = amount
                }
                TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[entry.item], 'add', amount)
            end
        end
    end

    if #loot == 0 then
        TriggerClientEvent('QBCore:Notify', src, 'You found nothing...', 'error')
        return
    end

    TriggerClientEvent('PerfectDumpster:client:openLoot', src, loot)
end)

AddEventHandler('onResourceStart', function(resource)
    if resource == GetCurrentResourceName() then
        cooldowns = {}
    end
end)
