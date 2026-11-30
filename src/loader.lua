-- untitled monkey game (v3.3.3) — Luau Module Loader (build 7dfd5b2c)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "untitled monkey game",
    Version = "v3.3.3",
    BuildHash = "7dfd5b2c",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 210,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
