-- This file was generated at discord.gg/syncrypt
local lib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local t1 = {
Lock = true,
Wall = true,
Keep = true,
Switch = true,
Margin = 25,
Rainbow = true,
Speed = 0.6,
Col = Color3.new(1, 1, 1),
FOV = 180,
MinFOV = 40,
MaxFOV = 450,
MaxDist = 500,
Smooth = 0.45,
MinSm = 0.08,
MaxSm = 1,
Key = Enum.KeyCode.Q,
SpeedHack = false,
RunSpd = 34,
JumpHack = false,
JumpVal = 61,
ESP = false,
ESPDist = 1000,
Hitbox = false,
HBSize = 4,
MinHB = 1.5,
MaxHB = 10
}
pcall(function()
RunService:UnbindFromRenderStep("OctagonCamLock")
end)
if getgenv then
local v8, v9, v10 = ipairs({
"OctFOVConn",
"OctHBConn",
"OctFOVInput",
"OctCharConn",
"OctPlrAdded",
"OctPlrRemoving"
})
while true do
 	local v11
 	v10, v11 = v8(v9, v10)
 	if not v10 then
 		break
 	end
 	if getgenv()[v11] then
 		pcall(function()
 			getgenv()[v11]:Disconnect()
 		end)
 	end
 end
 for _, v in ipairs({
 	"OctFOVGui",
 	"OctFlyVel",
 	"OctFlyGyro",
 	"OctESPFolder"
 }) do
 	if getgenv()[v] then
 		pcall(function()
 			getgenv()[v]:Destroy()
 		end)
 	end
 end
end
local function v14(p1, p2, p3)
local instance = Instance.new(p1)
local v16, v17, v18 = pairs(p2)
while true do
 	local v19
 	v18, v19 = v16(v17, v18)
 	if not v18 then
 		break
 	end
 	instance[v18] = v19
 end
 if not p3 then
 	return instance
 end
 local UICorner = Instance.new("UICorner", instance)
 local s1 = "CornerRadius"
 local v22 = type(p3) == "number"
 if v22 then
 	v22 = UDim.new(0, p3)
 end
 UICorner[s1] = v22 or p3
 return instance
end
local function v23(p4, p5, p6, p7, p8, p9, p10)
return v14("TextLabel", {
Size = p5,
Position = p6,
BackgroundTransparency = p10 and 0 or 1,
BackgroundColor3 = p10 or Color3.new(),
Text = p7,
TextColor3 = p9 or Color3.fromRGB(190, 190, 200),
TextSize = p8 or 11,
Font = Enum.Font.GothamBold,
TextXAlignment = Enum.TextXAlignment.Left,
Parent = p4
}, p10 and 6 or nil)
end
local function v24(p11, p12, p13, p14, p15)
local v25 = p13 - p12
p11.Position = UDim2.fromOffset((p12.X + p13.X) * 0.5, (p12.Y + p13.Y) * 0.5)
p11.Size = UDim2.fromOffset(v25.Magnitude + p14, p14)
local Y = v25.Y
local X = v25.X
local v28 = math.atan2(Y, X)
p11.Rotation = math.deg(v28)
p11.BackgroundColor3 = p15
p11.Visible = true
end
local ok = pcall(function()
return gethui and gethui() or CoreGui
end)
if ok then
local gethui_ = gethui
if gethui_ then
	gethui_ = gethui()
end
ok = gethui_ or CoreGui
end
local PlayerGui = ok or LocalPlayer:WaitForChild("PlayerGui")
local ScreenGui = v14("ScreenGui", {
Name = "OctagonFOVGui",
ResetOnSpawn = false,
IgnoreGuiInset = true,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
Parent = PlayerGui
})
local Folder = v14("Folder", {
Name = "OctESPFolder",
Parent = ScreenGui
})
local t2 = {}
for i = 1, 8 do
t2[i] = v14("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
BorderSizePixel = 0,
Visible = t1.Lock,
Parent = ScreenGui
})
end
local v36 = v23(ScreenGui, UDim2.fromOffset(200, 24), UDim2.new(0.5, -100, 0, 8), "Lock: ON | Target: None", 12, Color3.new(1, 1, 1), Color3.fromRGB(20, 20, 24))
v36.TextXAlignment = Enum.TextXAlignment.Center
v36.BackgroundTransparency = 0.25
local color3 = Color3.fromHex("#18181b")
local color32 = Color3.fromHex("#101010")
local color33 = Color3.fromHex("#FFFFFF")
local color34 = Color3.fromHex("#FFFFFF")
local color35 = Color3.fromHex("#7a7a7a")
local color36 = Color3.fromHex("#52525b")
local Color3_ = Color3
lib.AddTheme(lib, {
Name = "Dark",
Accent = color3,
Background = color32,
Outline = color33,
Text = color34,
Placeholder = color35,
Button = color36,
Icon = Color3_.fromHex("#a1a1aa")
})
local uDim2 = UDim2.fromOffset(680, 460)
local vector2 = Vector2.new(560, 350)
local vector22 = Vector2.new(850, 560)
local RightShift = Enum.KeyCode.RightShift
local v48 = lib.CreateWindow(lib, {
Title = "TOM AND JERRY | ARABSPIN",
Author = " ",
Folder = "myhub",
Icon = "rbxassetid://14327413790",
Theme = "Dark",
Acrylic = true,
Transparent = true,
Background = "rbxassetid://14327413790",
Size = uDim2,
MinSize = vector2,
MaxSize = vector22,
ToggleKey = RightShift,
Resizable = true,
AutoScale = true,
NewElements = true,
BackgroundImageTransparency = 0.65,
HideSearchBar = false,
ScrollBarEnabled = false,
SideBarWidth = 200,
Topbar = {
Height = 44,
ButtonsType = "Default"
},
OpenButton = {
Title = "TOM AND JERRY | ARABSPIN",
Icon = "rbxassetid://14327413790",
CornerRadius = UDim.new(1, 0),
StrokeThickness = 3,
Enabled = true,
Draggable = true,
OnlyMobile = false,
Scale = 1,
Color = ColorSequence.new(Color3.fromHex("#000000"), Color3.fromHex("#000000"))
},
User = {
Enabled = true,
Anonymous = false,
Callback = function() end
}
})
local v49 = v48.Tab(v48, {
Title = "Main",
Icon = "house"
})
local t3 = {}
local obj = setmetatable({}, {
__mode = "k"
})
local color37 = Color3.new(1, 1, 1)
local color38 = Color3.fromRGB(255, 205, 35)
local color39 = Color3.fromRGB(65, 235, 115)
local function v55(p16)
if not t3[p16] then
return
end
for _, v in pairs(t3[p16]) do
 	if typeof(v) == "Instance" then
 		pcall(function()
 			v:Destroy()
 		end)
 	elseif type(v) == "table" then
 		for _, v2 in pairs(v) do
 			if typeof(v2) == "Instance" then
 				pcall(function()
 					v2:Destroy()
 				end)
 			end
 		end
 	end
 end
 t3[p16] = nil
end
local function v60(p17)
if p17 ~= LocalPlayer then
v55(p17)
	local Highlight = v14("Highlight", {
 		FillColor = color37,
 		OutlineColor = color37,
 		FillTransparency = 0.82,
 		OutlineTransparency = 0.15,
 		DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
 		Enabled = false,
 		Parent = Folder
 	})
 	local BillboardGui = v14("BillboardGui", {
 		Size = UDim2.fromOffset(130, 24),
 		StudsOffset = Vector3.new(0, 2.5, 0),
 		AlwaysOnTop = true,
 		Enabled = false,
 		Parent = Folder
 	})
 	local v63 = v23(BillboardGui, UDim2.new(1, 0, 1, 0), UDim2.new(), p17.DisplayName, 14, color37)
 	v63.TextXAlignment = Enum.TextXAlignment.Center
 	v63.TextStrokeTransparency = 0.25
 	local BillboardGui2 = v14("BillboardGui", {
 		Size = UDim2.fromOffset(165, 96),
 		StudsOffset = Vector3.new(2.3, 0.2, 0),
 		AlwaysOnTop = true,
 		Enabled = false,
 		Parent = Folder
 	})
 	local Frame = v14("Frame", {
 		Size = UDim2.new(1, 0, 0, 26),
 		BackgroundTransparency = 1,
 		Parent = BillboardGui2
 	})
 	v14("UIListLayout", {
 		FillDirection = Enum.FillDirection.Horizontal,
 		Padding = UDim.new(0, 3),
 		VerticalAlignment = Enum.VerticalAlignment.Center,
 		Parent = Frame
 	})
 	local t4 = {}
 	for i = 1, 4 do
 		local Frame2 = v14("Frame", {
 			Size = UDim2.fromOffset(22, 22),
 			BackgroundColor3 = Color3.fromRGB(25, 25, 30),
 			BackgroundTransparency = 0.25,
 			BorderSizePixel = 0,
 			Parent = Frame
 		}, 4)
 		local UIStroke = v14("UIStroke", {
 			Thickness = 1.4,
 			Color = color37,
 			Parent = Frame2
 		})
 		local v70 = v23(Frame2, UDim2.new(1, -2, 1, -2), UDim2.fromOffset(1, 1), "", 9, color37)
 		local Center = Enum.TextXAlignment.Center
 		local AtEnd = Enum.TextTruncate.AtEnd
 		v70.TextXAlignment = Center
 		v70.TextTruncate = AtEnd
 		t4[i] = {
 			box = Frame2,
 			stroke = UIStroke,
 			txt = v70
 		}
 	end
 	local Frame2 = v14("Frame", {
 		Size = UDim2.new(0.88, 0, 0, 10),
 		Position = UDim2.fromOffset(0, 28),
 		BackgroundColor3 = Color3.fromRGB(20, 20, 25),
 		BackgroundTransparency = 0.2,
 		BorderSizePixel = 0,
 		Parent = BillboardGui2
 	}, 4)
 	v14("UIStroke", {
 		Thickness = 1,
 		Color = Color3.fromRGB(255, 255, 255),
 		Transparency = 0.65,
 		Parent = Frame2
 	})
 	local v74 = color39
 	local Frame3 = v14("Frame", {
 		Size = UDim2.new(1, 0, 1, 0),
 		BackgroundColor3 = v74,
 		BorderSizePixel = 0,
 		Parent = Frame2
 	}, 4)
 	local v76 = v23(Frame2, UDim2.new(1, 0, 1, 0), UDim2.new(), "100/100", 8, Color3.new(1, 1, 1))
 	v76.TextXAlignment = Enum.TextXAlignment.Center
 	v76.TextStrokeTransparency = 0.2
 	local v77 = v23(BillboardGui2, UDim2.new(1, 0, 0, 52), UDim2.fromOffset(0, 41), "", 10, color37)
 	local Top = Enum.TextYAlignment.Top
 	v77.TextStrokeTransparency = 0.25
 	v77.TextWrapped = true
 	v77.TextYAlignment = Top
 	local v79 = Folder
 	t3[p17] = {
 		hl = Highlight,
 		nameBb = BillboardGui,
 		nl = v63,
 		sideBb = BillboardGui2,
 		slots = t4,
 		hpFill = Frame3,
 		hpLbl = v76,
 		itemLbl = v77,
 		t1 = v14("Frame", {
 			AnchorPoint = Vector2.new(0.5, 0.5),
 			BorderSizePixel = 0,
 			Visible = false,
 			Parent = Folder
 		}),
 		t2 = v14("Frame", {
 			AnchorPoint = Vector2.new(0.5, 0.5),
 			BorderSizePixel = 0,
 			Visible = false,
 			Parent = v79
 		})
 	}
 end
end
local function v80(p18)
local v81 = math.clamp(p18, 0, 1)
if v81 > 0.5 then
	local color310 = Color3.fromRGB(70, 225, 115)
	local color311 = Color3.fromRGB(250, 205, 45)
	local v84 = (1 - v81) * 2
	return color310.Lerp(color310, color311, v84)
else
	local color310 = Color3.fromRGB(250, 205, 45)
	local color311 = Color3.fromRGB(240, 65, 65)
	local v87 = (0.5 - v81) * 2
	return color310.Lerp(color310, color311, v87)
end
end
local function v88(p19, p20)
local t5 = {}
local t6 = {}
local function v91(p21, p22)
 	local v92 = (p22 and "H" or p22 or "B") .. p21
 	if t6[v92] then
 		return
 	end
 	t6[v92] = true
 	local insert = table.insert
 	local v94 = t5
 	local s2 = "name"
 	local s3 = "held"
 	local s4 = "label"
 	local v98
 	if p22 then
 		v98 = "[" .. p21 .. "]"
 	else
 		v98 = p22
 	end
 	insert(v94, {
 		[s2] = p21,
 		[s3] = p22,
 		[s4] = v98 or p21
 	})
 end
 if p20 then
 	for _, child in ipairs(p20:GetChildren()) do
 		if child:IsA("Tool") then
 			v91(child.Name, true)
 		end
 	end
 end
 local Backpack = p19:FindFirstChildOfClass("Backpack")
 if not Backpack then
 	return #t5 > 0, t5
 end
 for _, child in ipairs(Backpack.GetChildren(Backpack)) do
 	if child:IsA("Tool") then
 		v91(child.Name, false)
 	elseif child:IsA("Folder") then
 		for _, child2 in ipairs(child.GetChildren(child)) do
 			v91(child2.Name, false)
 		end
 	end
 end
 return #t5 > 0, t5
end
for _, player in ipairs(Players:GetPlayers()) do
v60(player)
end
local PlayerAdded = Players.PlayerAdded
local v109 = PlayerAdded.Connect(PlayerAdded, v60)
local PlayerRemoving = Players.PlayerRemoving
local v111 = PlayerRemoving.Connect(PlayerRemoving, v55)
local u112 = nil
local u113 = nil
local function v114()
local Character = LocalPlayer.Character
if Character then
	Character = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
end
if not Character then
	return
end
Character.WalkSpeed = u112 or 16
end
local function v116()
local Character = LocalPlayer.Character
if Character then
	Character = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
end
if not Character then
	return
end
Character.JumpPower = u113 or 50
Character.JumpHeight = 7.2
end
local connection = LocalPlayer.CharacterAdded:Connect(function()
u112 = nil
u113 = nil
end)
local u119 = nil
v49:Toggle({
Title = "Camera Lock (Q)",
Value = t1.Lock,
Callback = function(p23)
t1.Lock = p23
	if p23 then
		v36.Text = "Lock: ON | Target: None"
	else
		u119 = nil
		v36.Text = "Lock: OFF"
	end
	t2[1].Visible = t1.Lock
	t2[2].Visible = t1.Lock
	t2[3].Visible = t1.Lock
	t2[4].Visible = t1.Lock
	t2[5].Visible = t1.Lock
	t2[6].Visible = t1.Lock
	t2[7].Visible = t1.Lock
	t2[8].Visible = t1.Lock
end
})
v49.Toggle(v49, {
Title = "Wall Check",
Value = t1.Wall,
Callback = function(p24)
t1.Wall = p24
end
})
v49.Toggle(v49, {
Title = "Rainbow FOV",
Value = t1.Rainbow,
Callback = function(p25)
t1.Rainbow = p25
end
})
v49.Slider(v49, {
Title = "FOV Size",
Step = 1,
Value = {
Min = t1.MinFOV,
Max = t1.MaxFOV,
Default = t1.FOV
},
Callback = function(p26)
t1.FOV = p26
end
})
local MinSm = t1.MinSm
v49.Slider(v49, {
Title = "Smoothness",
Step = 0.01,
Value = {
Min = MinSm,
Max = t1.MaxSm,
Default = t1.Smooth
},
Callback = function(p27)
t1.Smooth = p27
end
})
local t7 = {
Title = "ESP (Style/Items)",
Value = t1.ESP,
Callback = function(p28)
t1.ESP = p28
end
}
v49.Toggle(v49, t7)
v49.Toggle(v49, {
Title = "Hitbox (Head)",
Value = t1.Hitbox,
Callback = function(p29)
t1.Hitbox = p29
	if p29 then
 		return
 	end
 	local v122 = Players
 	for _, player in ipairs(v122.GetPlayers(v122)) do
 		if player.Character then
 			local Head = player.Character:FindFirstChild("Head")
 			local v126 = obj[Head]
 			local Parent
 			if v126 then
 				if Head then
 					Parent = Head.Parent
 				else
 					Parent = Head
 				end
 			else
 				Parent = v126
 			end
 			if Parent then
 				pcall(function()
 					local v128 = Head
 					local v129 = Head
 					local v130 = Head
 					local v131 = Head
 					local sz = v126.sz
 					local tr = v126.tr
 					local cc = v126.cc
 					local ml = v126.ml
 					v128.Size = sz
 					v129.Transparency = tr
 					v130.CanCollide = cc
 					v131.Massless = ml
 				end)
 			end
 		end
 	end
 end
})
local t8 = {
Title = "Hitbox Size",
Step = 0.1,
Value = {
Min = t1.MinHB,
Max = t1.MaxHB,
Default = t1.HBSize
},
Callback = function(p30)
t1.HBSize = p30
end
}
v49.Slider(v49, t8)
v49.Toggle(v49, {
Title = "Speed Hack",
Value = t1.SpeedHack,
Callback = function(p31)
t1.SpeedHack = p31
	if p31 then
		return
	end
	v114()
end
})
local t9 = {
Title = "Walk Speed",
Step = 1,
Value = {
Min = 16,
Max = 150,
Default = t1.RunSpd
},
Callback = function(p32)
t1.RunSpd = p32
end
}
v49.Slider(v49, t9)
v49.Toggle(v49, {
Title = "Jump Hack",
Value = t1.JumpHack,
Callback = function(p33)
t1.JumpHack = p33
	if p33 then
		return
	end
	v116()
end
})
local t10 = {
Title = "Jump Power",
Step = 1,
Value = {
Min = 50,
Max = 200,
Default = t1.JumpVal
},
Callback = function(p34)
t1.JumpVal = p34
end
}
v49.Slider(v49, t10)
local function v139(input, gameProcessed)
local v140 = not gameProcessed
if v140 then
 	v140 = input.KeyCode == t1.Key
 end
 if not v140 then
 	return
 end
 t1.Lock = not t1.Lock
 if t1.Lock then
 	v36.Text = "Lock: ON | Target: None"
 else
 	u119 = nil
 	v36.Text = "Lock: OFF"
 end
 for i = 1, 8 do
 	t2[i].Visible = t1.Lock
 end
end
local connection2 = UserInputService.InputBegan:Connect(v139)
local function v143(p35)
if p35 then
local Head = p35:FindFirstChild("Head")
local isBasePart
	if Head then
 		isBasePart = Head:IsA("BasePart")
 	else
 		isBasePart = Head
 	end
 	if isBasePart then
 		return Head
 	else
 		local HumanoidRootPart = p35:FindFirstChild("HumanoidRootPart")
 		local isBasePart2
 		if HumanoidRootPart then
 			isBasePart2 = HumanoidRootPart:IsA("BasePart")
 		else
 			isBasePart2 = HumanoidRootPart
 		end
 		if isBasePart2 then
 			return HumanoidRootPart
 		else
 			return nil
 		end
 	end
 else
 	return nil
 end
end
local v148 = nil
local function v149(p36)
local Character = LocalPlayer.Character
if Character then
 	Character = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Head")
 end
 if Character then
 	Character = Character.Position
 end
 local Position = Character or p36.CFrame.Position
 local v152 = p36.ViewportSize * 0.5
 local v153 = nil
 local v154, v155, v156, FOV, v158, v159, v160, v161, v162, FOV2, v164, v165, v166, v167, v168, v169
 if u119 then
 	v154 = v148
 	v153, v155 = v154(u119, Position, v152, p36)
 	if v153 then
 		if t1.Switch then
 			v156 = u119
 			FOV = v155 or t1.FOV
 			v158 = Players
 			v159 = v153
 			for _, player in ipairs(v158.GetPlayers(v158)) do
 				if player ~= u119 then
 					v160, v161 = v148(player, Position, v152, p36)
 					if v160 then
 						if v161 then
 							v162 = not v153 or v161 + t1.Margin < FOV
 						else
 							v162 = v161
 						end
 					else
 						v162 = v160
 					end
 					if v162 then
 						v159 = v160
 						v156 = player
 						FOV = v161
 					end
 				end
 			end
 			u119 = v156
 			return v159, v156
 		elseif t1.Keep and v153 then
 			return v153, u119
 		else
 			FOV2 = t1.FOV
 			v164 = Players
 			v165 = nil
 			v166 = nil
 			for _, player in ipairs(v164.GetPlayers(v164)) do
 				v167, v168 = v148(player, Position, v152, p36)
 				if v167 then
 					if v168 then
 						v169 = v168 <= FOV2
 					else
 						v169 = v168
 					end
 				else
 					v169 = v167
 				end
 				if v169 then
 					v166 = player
 					v165 = v167
 					FOV2 = v168
 				end
 			end
 			return v165, v166
 		end
 	end
 	v154 = nil
 	u119 = nil
 	v155 = nil
 else
 	v154 = v153
 	v155 = nil
 end
 if t1.Switch then
 	v156 = u119
 	FOV = v155 or t1.FOV
 	v158 = Players
 	v159 = v153
 	for _, player in ipairs(v158.GetPlayers(v158)) do
 		if player ~= u119 then
 			v160, v161 = v148(player, Position, v152, p36)
 			if v160 then
 				if v161 then
 					v162 = not v153 or v161 + t1.Margin < FOV
 				else
 					v162 = v161
 				end
 			else
 				v162 = v160
 			end
 			if v162 then
 				v159 = v160
 				v156 = player
 				FOV = v161
 			end
 		end
 	end
 	u119 = v156
 	return v159, v156
 elseif t1.Keep and v153 then
 	return v153, u119
 else
 	FOV2 = t1.FOV
 	v164 = Players
 	v165 = nil
 	v166 = nil
 	for _, player in ipairs(v164.GetPlayers(v164)) do
 		v167, v168 = v148(player, Position, v152, p36)
 		if v167 then
 			if v168 then
 				v169 = v168 <= FOV2
 			else
 				v169 = v168
 			end
 		else
 			v169 = v167
 		end
 		if v169 then
 			v166 = player
 			v165 = v167
 			FOV2 = v168
 		end
 	end
 	return v165, v166
 end
end
v148 = function(p37, p38, p39, p40)
if not p37 or (p37 == LocalPlayer and true or not p37.Character) then
return
end
local v178 = v143(p37.Character)
 local Humanoid = p37.Character:FindFirstChildOfClass("Humanoid")
 if v178 then
 	if Humanoid then
 		Humanoid = Humanoid.Health > 0
 	end
 else
 	Humanoid = v178
 end
 if not Humanoid then
 	return
 end
 local v180, v181, Magnitude, raycastParams, Position
 if not p38 then
 	if not p38 then
 		v180, v181 = p40:WorldToViewportPoint(v178.Position)
 		if not v181 or v180.Z <= 0 then
 			return
 		else
 			Magnitude = (Vector2.new(v180.X, v180.Y) - p39).Magnitude
 			if t1.FOV < Magnitude then
 				return
 			elseif t1.Wall then
 				raycastParams = RaycastParams.new()
 				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
 				raycastParams.IgnoreWater = true
 				raycastParams.FilterDescendantsInstances = { LocalPlayer.Character, p37.Character }
 				Position = p40.CFrame.Position
 				if workspace:Raycast(Position, v178.Position - Position, raycastParams) then
 					return
 				else
 					return v178, Magnitude
 				end
 			else
 				return v178, Magnitude
 			end
 		end
 	end
 	return
 end
 p38 = (v178.Position - p38).Magnitude > t1.MaxDist
 if not p38 then
 	v180, v181 = p40:WorldToViewportPoint(v178.Position)
 	if not v181 or v180.Z <= 0 then
 		return
 	else
 		Magnitude = (Vector2.new(v180.X, v180.Y) - p39).Magnitude
 		if t1.FOV < Magnitude then
 			return
 		elseif t1.Wall then
 			raycastParams = RaycastParams.new()
 			raycastParams.FilterType = Enum.RaycastFilterType.Exclude
 			raycastParams.IgnoreWater = true
 			raycastParams.FilterDescendantsInstances = { LocalPlayer.Character, p37.Character }
 			Position = p40.CFrame.Position
 			if workspace:Raycast(Position, v178.Position - Position, raycastParams) then
 				return
 			else
 				return v178, Magnitude
 			end
 		else
 			return v178, Magnitude
 		end
 	end
 end
end
local connection3 = RunService.Heartbeat:Connect(function()
local Character = LocalPlayer.Character
local Humanoid
if Character then
 	Humanoid = Character:FindFirstChildOfClass("Humanoid")
 else
 	Humanoid = Character
 end
 local v188
 if Humanoid then
 	v188 = Humanoid.Health > 0
 else
 	v188 = Humanoid
 end
 local WalkSpeed
 if v188 then
 	if t1.SpeedHack then
 		local v190 = not u112
 		if v190 then
 			v190 = Humanoid.WalkSpeed ~= t1.RunSpd
 		end
 		if v190 then
 			WalkSpeed = Humanoid.WalkSpeed
 		else
 			WalkSpeed = Character
 		end
 		Humanoid.WalkSpeed = t1.RunSpd
 	else
 		WalkSpeed = Character
 	end
 	if t1.JumpHack then
 		local v191 = not u113
 		if v191 then
 			v191 = Humanoid.JumpPower ~= t1.JumpVal
 		end
 		if v191 then
 			local _ = Humanoid.JumpPower
 		end
 		Humanoid.UseJumpPower = true
 		Humanoid.JumpPower = t1.JumpVal
 	end
 else
 	WalkSpeed = Character
 end
 local CurrentCamera = workspace.CurrentCamera
 if not CurrentCamera then
 	return
 end
 local ViewportSize = CurrentCamera.ViewportSize
 if Character then
 	Character = Character:FindFirstChild("HumanoidRootPart")
 end
 local vector23 = Vector2.new(ViewportSize.X * 0.56, ViewportSize.Y - 12)
 local v196, v197, v198 = pairs(t3)
 while true do
 	local v199
 	v198, v199 = v196(v197, v198)
 	if not v198 then
 		break
 	end
 	local Character2 = v198.Character
 	local Humanoid2
 	if Character2 then
 		Humanoid2 = Character2:FindFirstChildOfClass("Humanoid")
 	else
 		Humanoid2 = Character2
 	end
 	local Head
 	if Character2 then
 		Head = Character2.FindFirstChild(Character2, "HumanoidRootPart") or Character2:FindFirstChild("Head")
 	else
 		Head = Character2
 	end
 	local ESP = t1.ESP
 	if ESP then
 		if Character2 then
 			if Humanoid2 then
 				ESP = Humanoid2.Health > 0
 				if ESP then
 					if Head then
 						ESP = not Character or (Head.Position - Character.Position).Magnitude <= t1.ESPDist
 					else
 						ESP = Head
 					end
 				end
 			else
 				ESP = Humanoid2
 			end
 		else
 			ESP = Character2
 		end
 	end
 	local hl = v199.hl
 	local nameBb = v199.nameBb
 	local sideBb = v199.sideBb
 	local t12 = v199.t1
 	local t22 = v199.t2
 	hl.Enabled = ESP
 	nameBb.Enabled = ESP
 	sideBb.Enabled = ESP
 	t12.Visible = false
 	t22.Visible = false
 	if ESP then
 		local v209, v210 = v88(v198, Character2)
 		local v211
 		if v209 then
 			v211 = color38
 		else
 			v211 = v209
 		end
 		local v212 = v211 or color37
 		local MaxHealth = Humanoid2.MaxHealth
 		local v214 = math.max(MaxHealth, 1)
 		local Health = Humanoid2.Health
 		local v216 = math.clamp(Health, 0, v214)
 		local v217 = v216 / v214
 		v199.hpFill.Size = UDim2.new(v217, 0, 1, 0)
 		v199.hpFill.BackgroundColor3 = v80(v217)
 		local hpLbl = v199.hpLbl
 		local format = string.format
 		local v220 = v216 + 0.5
 		local v221 = math.floor(v220)
 		local v222 = v214 + 0.5
 		hpLbl.Text = format("HP: %d/%d", v221, (math.floor(v222)))
 		v199.hl.Adornee = Character2
 		v199.nameBb.Adornee = Character2:FindFirstChild("Head") or Head
 		v199.sideBb.Adornee = Head
 		local hl2 = v199.hl
 		local hl3 = v199.hl
 		local nl = v199.nl
 		local nl2 = v199.nl
 		local DisplayName = v198.DisplayName
 		hl2.FillColor = v212
 		hl3.OutlineColor = v212
 		nl.Text = DisplayName
 		nl2.TextColor3 = v212
 		local t11 = {}
 		for i, slot in ipairs(v199.slots) do
 			local v231 = v210[i]
 			slot.box.Visible = v231 ~= nil
 			if v231 then
 				local stroke = slot.stroke
 				local s5 = "Color"
 				local txt = slot.txt
 				local s6 = "TextColor3"
 				local txt2 = slot.txt
 				local s7 = "Text"
 				local held = v231.held
 				if held then
 					held = color38
 				end
 				local v239 = held or color37
 				local name = v231.name
 				local v241 = string.sub(name, 1, 3)
 				stroke[s5] = v212
 				txt[s6] = v239
 				txt2[s7] = v241
 				local label = v231.label
 				table.insert(t11, label)
 			end
 		end
 		local itemLbl = v199.itemLbl
 		local s8 = "TextColor3"
 		local itemLbl2 = v199.itemLbl
 		local s9 = "Text"
 		local v247
 		if v209 then
 			v247 = table.concat(t11, ", ")
 		else
 			v247 = v209
 		end
 		itemLbl[s8] = v212
 		itemLbl2[s9] = v247 or "ไม่มีของ"
 		local v248, v249 = CurrentCamera:WorldToViewportPoint(Head.Position)
 		if v249 then
 			v249 = v248.Z > 0
 		end
 		if v249 then
 			local vector24 = Vector2.new(v248.X, v248.Y + 26)
 			v24(v199.t1, vector23, vector24, 1.5, color39)
 			if v209 then
 				v24(v199.t2, vector23, vector24 + Vector2.new(34, -12), 1.5, color39)
 			end
 		end
 	end
 end
 local v251 = Players
 for _, player in ipairs(v251.GetPlayers(v251)) do
 	local v254
 	if player == LocalPlayer then
 		v254 = false
 	else
 		v254 = player.Character
 	end
 	if v254 then
 		local Head = player.Character:FindFirstChild("Head")
 		local Humanoid2 = player.Character:FindFirstChildOfClass("Humanoid")
 		local isBasePart
 		if Head then
 			isBasePart = Head:IsA("BasePart")
 		else
 			isBasePart = Head
 		end
 		if isBasePart then
 			local Hitbox = t1.Hitbox
 			if Hitbox then
 				if Humanoid2 then
 					Humanoid2 = Humanoid2.Health > 0
 				end
 			else
 				Humanoid2 = Hitbox
 			end
 			if Humanoid2 then
 				if not obj[Head] then
 					obj[Head] = {
 						sz = Head.Size,
 						tr = Head.Transparency,
 						cc = Head.CanCollide,
 						ml = Head.Massless
 					}
 				end
 				local function v259()
 					local v260 = Head
 					local v261 = Head
 					local v262 = Head
 					Head.Size = Vector3.one * t1.HBSize
 					v260.Transparency = 0.75
 					v261.CanCollide = false
 					v262.Massless = true
 				end
 				pcall(v259)
 			else
 				local v263 = obj[Head]
 				local Parent
 				if v263 then
 					if Head then
 						Parent = Head.Parent
 					else
 						Parent = Head
 					end
 				else
 					Parent = v263
 				end
 				if Parent then
 					pcall(function()
 						local v265 = Head
 						local v266 = Head
 						local v267 = Head
 						local v268 = Head
 						local sz = v263.sz
 						local tr = v263.tr
 						local cc = v263.cc
 						local ml = v263.ml
 						v265.Size = sz
 						v266.Transparency = tr
 						v267.CanCollide = cc
 						v268.Massless = ml
 					end)
 				end
 			end
 		end
 	end
 end
end)
local Camera = Enum.RenderPriority.Camera
RunService.BindToRenderStep(RunService, "OctagonCamLock", Camera.Value + 1, function()
local CurrentCamera = workspace.CurrentCamera
if not CurrentCamera then
 	return
 end
 local ViewportSize = CurrentCamera.ViewportSize
 local Rainbow = t1.Rainbow
 local v277, v278, v279, v280, CFrame_, cFrame, s10, v284
 if not Rainbow then
 	v315 = Rainbow or t1.Col
 	v316 = {}
 	for i = 0, 7 do
 		v277 = i * 45 - 22.5
 		v278 = math.rad(v277)
 		v316[i + 1] = Vector2.new(ViewportSize.X * 0.5 + math.cos(v278) * t1.FOV, ViewportSize.Y * 0.5 + math.sin(v278) * t1.FOV)
 	end
 	for i = 1, 8 do
 		v24(t2[i], v316[i], v316[i % 8 + 1], 1.5, v315)
 		t2[i].Visible = t1.Lock
 	end
 	if t1.Lock then
 		v279, v280 = v149(CurrentCamera)
 		if v279 and v280 then
 			v36.Text = "Lock: ON | " .. v280.DisplayName
 			CFrame_ = CurrentCamera.CFrame
 			cFrame = CFrame.lookAt(CFrame_.Position, v279.Position)
 			s10 = "CFrame"
 			if t1.Smooth >= 1 then
 				v284 = cFrame
 			else
 				v284 = false
 			end
 			CurrentCamera[s10] = v284 or CFrame_:Lerp(cFrame, math.clamp(t1.Smooth, 0.05, 1))
 			return
 		else
 			v36.Text = "Lock: ON | Target: None"
 			return
 		end
 	end
 	return
 end
 Rainbow = Color3.fromHSV(os.clock() * t1.Speed % 1, 1, 1)
 local Col = Rainbow or t1.Col
 local t12 = {}
 for i = 0, 7 do
 	v277 = i * 45 - 22.5
 	v278 = math.rad(v277)
 	t12[i + 1] = Vector2.new(ViewportSize.X * 0.5 + math.cos(v278) * t1.FOV, ViewportSize.Y * 0.5 + math.sin(v278) * t1.FOV)
 end
 for i = 1, 8 do
 	v24(t2[i], t12[i], t12[i % 8 + 1], 1.5, Col)
 	t2[i].Visible = t1.Lock
 end
 if t1.Lock then
 	v279, v280 = v149(CurrentCamera)
 	if v279 and v280 then
 		v36.Text = "Lock: ON | " .. v280.DisplayName
 		CFrame_ = CurrentCamera.CFrame
 		cFrame = CFrame.lookAt(CFrame_.Position, v279.Position)
 		s10 = "CFrame"
 		if t1.Smooth >= 1 then
 			v284 = cFrame
 		else
 			v284 = false
 		end
 		CurrentCamera[s10] = v284 or CFrame_:Lerp(cFrame, math.clamp(t1.Smooth, 0.05, 1))
 		return
 	else
 		v36.Text = "Lock: ON | Target: None"
 		return
 	end
 end
end)
if getgenv then
getgenv().OctHBConn = connection3
getgenv().OctFOVInput = connection2
getgenv().OctCharConn = connection
getgenv().OctFOVGui = ScreenGui
getgenv().OctESPFolder = Folder
getgenv().OctPlrAdded = v109
getgenv().OctPlrRemoving = v111
end
local v291 = v48:Tab({
Title = "Settings",
Icon = "settings"
})
v291.Dropdown(v291, {
Title = "Theme",
Values = (function()
local t13 = {}
	for k in pairs(lib:GetThemes()) do
		table.insert(t13, k)
	end
	table.sort(t13)
	return t13
end)(),
Value = lib:GetCurrentTheme(),
Callback = function(p41)
	lib:SetTheme(p41)
end
})
local t14 = {
Title = "Acrylic",
Value = lib:GetTransparency(),
Callback = function()
lib:ToggleAcrylic(not lib.Window.Acrylic)
end
}
v291.Toggle(v291, t14)
local t15 = {
Title = "Transparent",
Value = lib:GetTransparency(),
Callback = function(p42)
v48:ToggleTransparency(p42)
end
}
v291.Toggle(v291, t15)
local RightShift2 = Enum.KeyCode.RightShift
local t16 = {
Title = "Toggle UI Key",
Value = RightShift2,
Callback = function(p43)
local v298
	if typeof(p43) == "EnumItem" then
		v298 = p43
	else
		v298 = false
	end
	RightShift2 = v298 or Enum.KeyCode[p43]
	v48:SetToggleKey(RightShift2)
end
}
v291.Keybind(v291, t16)
local function v299(input)
if input.KeyCode ~= RightShift2 then
return
end
v48:Toggle()
end
UserInputService.InputBegan:Connect(v299)
lib:Notify({
Title = "TOM AND JERRY | ARABSPIN",
Content = "Welcome to TOM AND JERRY | ARABSPIN!"
})
lib:SetNotificationLower(true)
