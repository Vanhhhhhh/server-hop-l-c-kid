
repeat task.wait() until game:IsLoaded() and game:GetService("Players").LocalPlayer
getgenv().Key = "9d548edcd1a3ce40226afe62"
getgenv().FruitConfig = {
    ["Select Team"] = "Pirate",

    ["Start Farm"] = true,
    ["Instant Collect"] = true,
    ["Auto Store Fruit"] = true,

    ["Hop Server"] = true,
    ["Hop Delay"] = 5,
    ["Hop Less"] = false,
    ["Hop Region"] = "Any",

    ["Auto Factory"] = true,
    ["Auto Pirate Raid"] = true,
    ["Select Weapon"] = "Melee",
    ["Use Portal Teleport"] = true,

    ["FPS Boost"] = true,
    ["FPS Cap"] = 25,
    ["Black Screen"] = false,

    ["Webhook Enabled"] = false,
    ["Webhook"] = "",
    ["Webhook Store Success"] = true,
    ["Webhook Store Fail"] = true,
}
getgenv().__BANANA_SCRIPT_ROUTE = "farmfruit"
return loadstring(game:HttpGet("https://banana-hub.xyz/loader/banana.lua"))()
