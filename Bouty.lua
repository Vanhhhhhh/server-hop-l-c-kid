repeat wait() until game:IsLoaded() and game.Players.LocalPlayer
getgenv().Key = "9d548edcd1a3ce40226afe62"
getgenv().Setting = {
    Team = "Pirate",
    ["Fast Auto Click"] = {  -- auto click fast like main
        Enable = true,
        ["Only Break Ken"] = true,
    },
    ["Double Damage"] = {
        Enable = false,
        ["Only Break Ken"] = false,
    },
    ["Method Click"] = {
        ["Click Gun"] = true,
        ["Click Melee"] = true,
        ["Click Sword"] = false,
        ["Click Fruit"] = false,
        LowHealth = 5000,
        ["Delay Click"] = 0.3,
    },
    ["Race V4"] = {
        Enable = true,
    },
    Webhook = {
        Enabled = true,
        ["Url Webhook"] = "",
    },
    Misc = {
        AutoBuyRandomandStoreFruit = true,
        AutoBuySurprise = true,
    },
    SafeZone = {
        Enable = true,
        LowHealth = 4500,
        MaxHealth = 8000,
        ["Teleport Y"] = 1500,
    },
    ["Method Use Skill"] = {
        ["Use Random"] = true,
        ["Use Number"] = false,
    },
    ["Use random skill if player target low health"] = {
        Enabled = true,
        ["Low Health"] = 4000,
    },
    ["Use Portal Teleport"] = true,
    ["Target Time"] = 20,
    ["Aim Prediction"] = 0.5,
    ["Select Region"] = {
        Enabled = false,
        Region = {
            Singapore = true,
            ["United States"] = false,
            Netherlands = false,
            Germany = false,
            India = false,
            Australia = false,
        },
    },
    ["Ignore Devil Fruit"] = {
        "Human-Human",
        "Portal-Portal",
    },
    ["Dodge Skill Player"] = false,
    ["Spam Dash"] = false,
    ["Use Skill Fast"] = true, --use the skill immediately , not hold
    ["Equip Weapon"] = {
        Enabled = false,
        Melee = {
            Enabled = false,
            ["Name Weapon"] = "",
        },
        Sword = {
            Enabled = false,
            ["Name Weapon"] = "",
        },
        Gun = {
            Enabled = false,
            ["Name Weapon"] = "",
        },
    },
    Weapons = {
        Melee = {
            Enable = true,
            Skills = {
                Z = { Enable = true, HoldTime = 0.3, Number = 2 },
                X = { Enable = true, HoldTime = 0.3, Number = 3 },
                C = { Enable = true, HoldTime = 0.3, Number = 5 },
            },
        },
        ["Blox Fruit"] = {
            Enable = true,
            Skills = {
                Z = { Enable = true, HoldTime = 0.3, Number = 4 },
                X = { Enable = true, HoldTime = 0.3, Number = 6 },
                C = { Enable = false, HoldTime = 0.3, Number = 9 },
                V = { Enable = false, HoldTime = 0.3, Number = 0 },
                F = { Enable = false, HoldTime = 0.3, Number = 8 },
            },
        },
        Gun = {
            Enable = true,
            Skills = {
                Z = { Enable = true, HoldTime = 0.3, Number = 1 },
                X = { Enable = true, HoldTime = 0.3, Number = 7 },
            },
        },
        Sword = {
            Enable = false,
            Skills = {
                Z = { Enable = true, HoldTime = 1.5, Number = 0 },
                X = { Enable = true, HoldTime = 0.5, Number = 0 },
            },
        },
    },
}
getgenv().__BANANA_SCRIPT_ROUTE = "autobounty"
return loadstring(game:HttpGet("https://banana-hub.xyz/loader/banana.lua"))()
