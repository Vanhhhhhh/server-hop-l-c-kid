if not game:IsLoaded() then game.Loaded:Wait() end

local SECONDS = 1200
local SCRIPT_URL = "" -- Điền link raw GitHub/Pastebin nếu paste trực tiếp (bỏ trống nếu dùng autoexec)
local PLACE_ID = game.PlaceId

local Players = game:GetService("Players")
local Player = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Http = game:GetService("HttpService")
local Teleport = game:GetService("TeleportService")
local UIS = game:GetService("UserInputService")

local queue = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
if type(queue) == "function" and SCRIPT_URL ~= "" then
	queue(('loadstring(game:HttpGet(%q))()'):format(SCRIPT_URL))
end

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false

-- Khung menu mini
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(186, 66)
frame.Position = UDim2.new(0.5, -93, 0, 14)
frame.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -28, 0, 24)
title.Position = UDim2.fromOffset(8, 0)
title.BackgroundTransparency = 1
title.Text = "Auto Hop (Vắng)"
title.TextColor3 = Color3.fromRGB(210, 210, 210)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(24, 24)
closeBtn.Position = UDim2.new(1, -24, 0, 0)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(235, 90, 90)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.Parent = frame

local timerLbl = Instance.new("TextLabel")
timerLbl.Size = UDim2.fromOffset(66, 30)
timerLbl.Position = UDim2.fromOffset(8, 28)
timerLbl.BackgroundTransparency = 1
timerLbl.TextColor3 = Color3.new(1, 1, 1)
timerLbl.Font = Enum.Font.GothamBold
timerLbl.TextSize = 14
timerLbl.TextXAlignment = Enum.TextXAlignment.Left
timerLbl.Parent = frame

local pauseBtn = Instance.new("TextButton")
pauseBtn.Size = UDim2.fromOffset(50, 28)
pauseBtn.Position = UDim2.fromOffset(76, 29)
pauseBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
pauseBtn.BorderSizePixel = 0
pauseBtn.Text = "Dừng"
pauseBtn.TextColor3 = Color3.new(1, 1, 1)
pauseBtn.Font = Enum.Font.GothamBold
pauseBtn.TextSize = 12
pauseBtn.Parent = frame

local hopBtn = Instance.new("TextButton")
hopBtn.Size = UDim2.fromOffset(48, 28)
hopBtn.Position = UDim2.fromOffset(130, 29)
hopBtn.BackgroundColor3 = Color3.fromRGB(45, 115, 75)
hopBtn.BorderSizePixel = 0
hopBtn.Text = "Hop"
hopBtn.TextColor3 = Color3.new(1, 1, 1)
hopBtn.Font = Enum.Font.GothamBold
hopBtn.TextSize = 12
hopBtn.Parent = frame

local parented = pcall(function()
	gui.Parent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
end)
if not parented then
	gui.Parent = Player:WaitForChild("PlayerGui")
end

-- Kéo thả khung menu bằng tay hoặc chuột
if not pcall(function() Instance.new("UIDragDetector", frame) end) then
	local dragInput, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1 then
			dragInput, dragStart, startPos = input, input.Position, frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End and dragInput == input then dragInput = nil end
			end)
		end
	end)
	UIS.InputChanged:Connect(function(input)
		if input == dragInput or (dragInput and dragInput.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local paused, hopping, closed = false, false, false
local timeLeft = SECONDS

local function render()
	if closed then return end
	timerLbl.Text = ("%02d:%02d"):format(math.floor(timeLeft / 60), timeLeft % 60)
	pauseBtn.Text = paused and "Chạy" or "Dừng"
	pauseBtn.BackgroundColor3 = paused and Color3.fromRGB(165, 55, 55) or Color3.fromRGB(55, 55, 65)
end

local reqFn = request or http_request or (http and http.request)
local function fetchJson(url)
	local ok, raw = pcall(function() return game:HttpGet(url) end)
	if not ok and type(reqFn) == "function" then
		local okReq, res = pcall(reqFn, { Url = url, Method = "GET" })
		ok = okReq and type(res) == "table" and res.StatusCode == 200
		raw = ok and res.Body or nil
	end
	if not ok or type(raw) ~= "string" then return nil end
	local okJson, data = pcall(Http.JSONDecode, Http, raw)
	return okJson and data or nil
end

local function hop()
	if hopping or paused or closed then return end
	hopping = true

	local waitSec = 5
	while not paused and not closed do
		timerLbl.Text = "Tìm..."
		local pool, cursor = {}, nil

		for _ = 1, 2 do
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100%s"):format(
				PLACE_ID, cursor and ("&cursor=" .. Http:UrlEncode(cursor)) or ""
			)
			local body = fetchJson(url)
			if type(body) ~= "table" or type(body.data) ~= "table" then break end

			for _, s in ipairs(body.data) do
				if type(s.playing) == "number" and type(s.maxPlayers) == "number"
					and s.playing > 0 and s.playing <= s.maxPlayers - 3 and s.id ~= game.JobId then
					pool[#pool + 1] = { id = s.id, playing = s.playing }
				end
			end

			cursor = body.nextPageCursor
			if #pool >= 10 or not cursor then break end
		end

		if paused or closed then break end

		if #pool > 0 then
			table.sort(pool, function(a, b) return a.playing < b.playing end)
			local pick = pool[math.random(math.min(5, #pool))]

			timerLbl.Text = ("Hop(%d)"):format(pick.playing)
			local okTp = pcall(function()
				Teleport:TeleportToPlaceInstance(PLACE_ID, pick.id, Player)
			end)
			if okTp then
				task.delay(12, function()
					if hopping then
						hopping = false
						if not paused and not closed then hop() end
					end
				end)
				return
			end
		end

		timerLbl.Text = ("Đợi %ds"):format(waitSec)
		for _ = 1, waitSec do
			if paused or closed then break end
			task.wait(1)
		end
		waitSec = math.min(waitSec * 2, 30)
	end

	hopping = false
	render()
end

pauseBtn.Activated:Connect(function()
	paused = not paused
	render()
end)

hopBtn.Activated:Connect(function()
	paused = false
	timeLeft = 0
	render()
	task.spawn(hop)
end)

closeBtn.Activated:Connect(function()
	closed = true
	paused = true
	gui:Destroy()
end)

Teleport.TeleportInitFailed:Connect(function()
	hopping = false
	if paused or closed then render() return end
	task.wait(3)
	if not paused and not closed then hop() end
end)

render()
while not closed do
	while timeLeft > 0 and not closed do
		task.wait(1)
		if not paused and not closed then
			timeLeft -= 1
			render()
		end
	end
	if closed then break end
	while paused and not closed do task.wait(0.5) end
	if not closed then
		hop()
		while hopping and not closed do task.wait(0.5) end
		if not closed and timeLeft <= 0 then timeLeft = SECONDS render() end
	end
end

