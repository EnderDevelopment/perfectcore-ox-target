local QBCore = exports['qb-core']:GetCoreObject()
local searching = false

local function startSearch(entity)
    if searching then return end
    searching = true

    local ped = PlayerPedId()

    -- Progress bar via qb-core or fallback
    local success = true
    if QBCore and QBCore.Functions.Progressbar then
        QBCore.Functions.Progressbar('dumpster_search', 'Searching dumpster...', Config.SearchTime / 1000, false, true, {
            disableMovement = true,
            disableCarMovement = true,
            disableMouse = false,
            disableCombat = true,
        }, {
            animDict = Config.AnimDict,
            anim = Config.AnimName,
            flags = 1,
        }, {}, {}, function()
            -- done
        end, function()
            success = false
        end)
    else
        Wait(Config.SearchTime)
    end

    if not success then
        searching = false
        return
    end

    local netId = NetworkGetEntityIsNetworked(entity) and NetworkGetNetworkIdFromEntity(entity) or nil
    if not netId then
        searching = false
        return
    end

    TriggerServerEvent('PerfectDumpster:server:search', netId)
    searching = false
end

CreateThread(function()
    if not GetResourceState('ox_target') or GetResourceState('ox_target') == 'missing' then
        print('^1[PerfectDumpster] ox_target is not started!^0')
        return
    end

    exports['ox_target']:addModel({
        models = {
            `prop_dumpster_3a`,
            `prop_dumpster_4a`,
            `prop_dumpster_4b`,
            `prop_dumpster_01a`,
            `prop_dumpster_02a`,
            `prop_dumpster_4a_s`,
        },
        options = {
            {
                name = 'perfect_dumpster_search',
                icon = 'fa-solid fa-magnifying-glass',
                label = 'Search Dumpster',
                distance = Config.TargetDistance,
                onSelect = function(data)
                    startSearch(data.entity)
                end,
            }
        }
    })
end)

RegisterNetEvent('PerfectDumpster:client:openLoot', function(loot)
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        loot = loot
    })
end)

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)
