local addonName, addon = ...

local lib = LibStub:GetLibrary("EditModeExpanded-1.0")
local L = LibStub("AceLocale-3.0"):GetLocale(addonName)

function addon:initLFG()
    local db = addon.db.global
    if db.EMEOptions.lfg then
        addon:registerSecureFrameHideable(QueueStatusButton)
        
        local isDisconnected
        lib:RegisterCustomCheckbox(QueueStatusButton, L["LFG_DETATCH_FROM_MENU_BAR_DESC"],
            function()
                QueueStatusButton:SetParent(UIParent)
                isDisconnected = true
            end,
            function()
                if not isDisconnected then return end
                isDisconnected = false
                QueueStatusButton:SetParent(MicroMenuContainer)
            end,
            "DisconnectFromMenuBar"
        )
    end
end
