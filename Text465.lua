--// TOGGLE BATON LOOP

_G.BatonAuto = not _G.BatonAuto

if not _G.BatonAuto then
    return
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage
    .ShopAssetsFolder
    .AssetRemotes
    .BatonRemotes
    .HitRemote

local function getArgs(targetCharacter)
    return {
        "BoltBaton",
        Vector3.new(-42.649593353271484, 133.2579345703125, -9.06042194366455),
        {
            SwingSound = "rbxassetid://9116278972",
            SpecialCooldown = 5,
            HasIdleVFX = true,
            PassiveChance = 0,
            PassiveAbility = true,
            DefaultDamage = 0,
            BlockDamage = 13,
            LoopSound = true,
            AnimationName = "WeaponAnimation",
            Name = "BoltBaton",
            TargetSound = {"rbxassetid://5507336814"},
            ImpactSound = {"rbxassetid://5507336814"},
            Force = 2000000000000000,
            SpecialBuildup = 14,
            Damage = 0
        },
        targetCharacter,
        false,
        false,
        false
    }
end

task.spawn(function()

    local localPlayer = Players.LocalPlayer

    while _G.BatonAuto do

        for _, player in ipairs(Players:GetPlayers()) do

            if not _G.BatonAuto then
                break
            end

            if player ~= localPlayer
                and player.Character
                and player.Character:FindFirstChild("HumanoidRootPart") then

                pcall(function()
                    remote:FireServer(unpack(getArgs(player.Character)))
                end)
            end
        end

        task.wait(0.2)
    end

end)
