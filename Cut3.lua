getgenv().Configs = {
    ["Key"] = ""; -- Để trống để dùng key đã lưu hoặc nhập qua UI
    ["Quest"] = {
        ["Evo Race V1"] = true;
        ["Evo Race V2"] = true;
        ["RGB Haki"] = true;
        ["Pull Lerver"] = true;
    };
    Sword = {
        "Dual-Headed Blade";
        "Wardens Sword";
        "Dual Katana";
        "Triple Katana";
        "Iron Mace";
        "Saber";
        "Gravity Blade";
        "Longsword";
        "Rengoku";
        "Midnight Blade";
        "Soul Cane";
        "Bisento";
        "Yama";
        "Tushita";
        "Cursed Dual Katana";
    };
    Gun = {
        "Skull Guitar";
        "Kabucha";
        "Venom Bow";
        "Musket";
        "Flintlock";
        "Refined Slingshot"; 
        "Magma Blaster";
        "Dual Flintlock";
        "Cannon";
        "Bizarre Revolver";
    };
    ["Auto Active Race V4"] = true;
    ["FPS Limit"] = 60;
    ["Auto Load"] = true;
    ["Boost FPS"] = true;
    ["Hop Fruits"] = false; -- Bật để hop tìm trái 1M lên sea 3
    ["Hop Near"] = {Enabled = false; Distance = 500;};-- Hop khi có người chơi khác ở gần i'm gay
    ["Webhook"] = {
        ["URL"] = "https://discord.com/api/webhooks/1369236489032175697/1C2B3XpDDwU5bRW6b5KuptMcV_rrfbPIQWR8YJECPGm-BcVk37kHgemawiKKnvpPPaZ7"; -- Discord webhook URL; để trống để tắt
        ["Interval"] = 600; -- Gửi báo cáo mỗi 300 giây
    };
};
loadstring(game:HttpGet("https://raw.githubusercontent.com/realkidhub/realkid/refs/heads/main/kaitun.lua"))()

task.spawn(function()
    local Lighting = game:GetService("Lighting")
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1000000
    Lighting.Brightness = 0

    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Decal") or v:IsA("Texture") or v:IsA("ParticleEmitter") or v:IsA("Trail") then
            v:Destroy()
        elseif v:IsA("BasePart") then
            v.Material = Enum.Material.Plastic
            v.Reflectance = 0
        end
    end

    pcall(function()
        game:GetService("StarterGui"):SetCore("ResetCameraFOV", true)
        workspace.CurrentCamera.FieldOfView = 70
    end)

    if getgenv().SettingFarm["Lock Fps"]["Enabled"] then
        setfpscap(getgenv().SettingFarm["Lock Fps"]["FPS"])
    end
end)

local RunService = game:GetService("RunService")
local fpsGui = Instance.new("ScreenGui", game.CoreGui)
local fpsText = Instance.new("TextLabel", fpsGui)
fpsText.Size = UDim2.new(0, 200, 0, 30)
fpsText.Position = UDim2.new(0, 10, 0, 10)
fpsText.BackgroundTransparency = 0.5
fpsText.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
fpsText.TextColor3 = Color3.fromRGB(255, 255, 255)
fpsText.TextScaled = true
fpsText.Font = Enum.Font.SourceSansBold
fpsText.Text = "FPS: ..."

local count = 0
local timePassed = 0
RunService.RenderStepped:Connect(function(dt)
    count += 1
    timePassed += dt
    if timePassed >= 2 then
        local fps = math.floor(count / timePassed)
        fpsText.Text = "FPS: " .. tostring(fps)
        count = 0
        timePassed = 0
    end
end)
