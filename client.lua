local Keys = {
  ["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
  ["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
  ["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
  ["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
  ["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
  ["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
  ["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
  ["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
  ["NENTER"] = 201, ["N4"] = 108, ["N5"] = 60, ["N6"] = 107, ["N+"] = 96, ["N-"] = 97, ["N7"] = 117, ["N8"] = 61, ["N9"] = 118
}

local ESX = exports['es_extended']:getSharedObject()
local plate = nil

RegisterCommand("kennzeichen", function()
    TriggerEvent("fg_kennzeichenmenu")
end)

RegisterNetEvent('fg_kennzeichenmenu')
AddEventHandler('fg_kennzeichenmenu', function()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = "open" })
end)

RegisterNetEvent('fg_kennzeichen:updateVehiclePlate')
AddEventHandler('fg_kennzeichen:updateVehiclePlate', function(newPlate)
    local playerPed = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(playerPed, false)
    if vehicle and vehicle ~= 0 then
        SetVehicleNumberPlateText(vehicle, newPlate)
    else
        TriggerEvent(Config.Notification, Config.NotificationError, Config.NotificationTitle, Config.Strings.no_vehicle)
    end
end)


RegisterNUICallback('plate', function(data, cb)
    local playerPed = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(playerPed, false)
    local oldplate = GetVehicleNumberPlateText(vehicle)
    local newPlate = data.number

    plate = newPlate
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "close" })

    ESX.TriggerServerCallback('fg_kennzeichen:update', function(cbResult)
        if cbResult == 'found' then
            SetVehicleNumberPlateText(vehicle, plate)
            TriggerEvent(Config.Notification, Config.NotificationSuccess, Config.NotificationTitle, Config.Strings.plate_changed)
        else
            TriggerEvent(Config.Notification, Config.NotificationError, Config.NotificationTitle, Config.Strings.plate_change_error)
        end
    end, oldplate, newPlate)

    cb('ok')
end)


RegisterNUICallback('fade', function(_, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = "close" })
    cb('ok')
end)
