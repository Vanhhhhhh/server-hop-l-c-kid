repeat wait() until game:IsLoaded() and game.Players.LocalPlayer
getgenv().Key = "9d548edcd1a3ce40226afe62"
    getgenv().SettingFarm ={
        ["Hide UI"] = true,
        ["FPS Boost"] = true,
        ["Reset Teleport"] = {
            ["Enabled"] = true,
            ["Delay Reset"] = 3,
            ["Item Dont Reset"] = {
                ["Fruit"] = {
                    ["Enabled"] = true,
                    ["All Fruit"] = true, 
                    ["Select Fruit"] = {
                        ["Enabled"] = false,
                        ["Fruit"] = {},
                    },
                },
            },
        },
        ["White Screen"] = false,
        ["Lock Fps"] = {
            ["Enabled"] = true,
            ["FPS"] = 60,
        },
        ["Get Items"] = {
            ["Rainbow Haki"] = true,
            ["Kabucha"] = true,
            ["Legendary Sword"] = true, --- buy 3 legendary swords
            ["Auto TTK"] = true,  ---full 3 ledendary sword get true triple katana
            ["Hallow Scythe"] = true,
            ["Saber"] = true,
            ["Godhuman"] =  true,
            ["Skull Guitar"] = true,
            ["Mirror Fractal"] = true,
            ["Cursed Dual Katana"] = true,
            ["Upgrade Race V2-V3"] = true,
            ["Auto Pull Lever"] = true,
            ["Shark Anchor"] = false, --- if have cdk,sg,godhuman ---dang loi anh em khong nen su dung
            ["Dojo Trainer"] = true, --- if have dragon talon 500 mastery
        },
        ["Get Rare Items"] = {
            ["Auto Get Cyborg"] = true, --- co the doi thanh ghoul tuy theo so thich
            ["Rengoku"] = true,
            ["Dragon Trident"] = true, 
            ["Pole (1st Form)"] = false,
            ["Gravity Blade"]  = true,
        },
        ["Farm Fragments"] = {
            ["Enabled"]  = false,
            ["Fragment"] = 50000,
        },
        ["Auto Chat"] = {
            ["Enabled"] = true,
            ["Text"] = "k.a.i t.u.n c.ủ.a mun",
        },
        ["Auto Summon Rip Indra"] = true, --- auto buy haki and craft haki legendary 
        ["Select Hop"] = { -- 70% will have it
            ["Hop Server If Have Player Near"] = true, 
            ["Hop Find Rip Indra Get Valkyrie Helm or Get Tushita"] = true, 
            ["Hop Find Dough King Get Mirror Fractal"] = true,
            ["Hop Find Raids Castle [CDK]"] = true,
            ["Hop Find Cake Queen [CDK]"] = true,
            ["Hop Find Soul Reaper [CDK]"] = true,
            ["Hop Find Darkbeard [SG]"] = true,
            ["Hop Find Mirage [ Pull Lever ]"] = true,
        },
        ["Farm Mastery"] = {
            ["Melee"] = true,
            ["Sword"] = true,
        },
        ["Buy Haki"] = {
            ["Enhancement"] = true,
            ["Skyjump"] = true,
            ["Flash Step"] = true,
            ["Observation"] = true,
        },
        ["Sniper Fruit Shop"] = {
            ["Enabled"] = true, -- Auto Buy Fruit in Shop Mirage and Normal
            ["Fruit"] = {"Leopard-Leopard","Kitsune-Kitsune","Dragon-Dragon","Yeti-Yeti","Gas-Gas"},
        },
        ["Lock Fruit"] = {"Dragon-Dragon"},
        ["Webhook"] = {
            ["Enabled"] = true,
            ["WebhookUrl"] = " https://discord.com/api/webhooks/1369236489032175697/1C2B3XpDDwU5bRW6b5KuptMcV_rrfbPIQWR8YJECPGm-BcVk37kHgemawiKKnvpPPaZ7 ",
        }
    }
loadstring(game:HttpGet("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BananaCat-kaitunBF.lua"))()
