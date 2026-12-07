-- discord.gg/syncrypt
local Instance_ = Instance
do
local CREATOR_NAME = "TOMLUA"
local TweenService = game:GetService("TweenService")
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local old = PlayerGui:FindFirstChild("TOMHubWelcomeGui")
if old then old:Destroy() end
local ScreenGui = Instance_.new("ScreenGui")
ScreenGui.Name = "TOMHubWelcomeGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.AutoLocalize = false
ScreenGui.DisplayOrder = 999999
ScreenGui.Parent = PlayerGui
local Overlay = Instance_.new("Frame", ScreenGui)
Overlay.Size = UDim2.fromScale(1, 1)
Overlay.BackgroundColor3 = Color3.fromRGB(5, 8, 18)
Overlay.BackgroundTransparency = 1
Overlay.BorderSizePixel = 0
local UIGradient = Instance_.new("UIGradient", Overlay)
UIGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 15, 40)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 30, 60)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 10, 25))
})
UIGradient.Rotation = 45
local ParticleFrame = Instance_.new("Frame", Overlay)
ParticleFrame.Size = UDim2.fromScale(1, 1)
ParticleFrame.BackgroundTransparency = 1
ParticleFrame.ClipsDescendants = true
for i = 1, 30 do
local particle = Instance_.new("Frame", ParticleFrame)
particle.Size = UDim2.fromOffset(math.random(2, 6), math.random(2, 6))
particle.Position = UDim2.new(math.random(), 0, math.random(), 0)
particle.BackgroundColor3 = Color3.fromRGB(math.random(100, 255), math.random(150, 255), math.random(200, 255))
particle.BackgroundTransparency = math.random(40, 80) / 100
particle.BorderSizePixel = 0
Instance_.new("UICorner", particle).CornerRadius = UDim.new(1, 0)
task.spawn(function()
while particle.Parent do
local duration = math.random(3, 8)
local tween = TweenService:Create(particle, TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
Position = UDim2.new(math.random(), 0, math.random(), 0),
BackgroundTransparency = math.random(40, 90) / 100
})
tween:Play()
tween.Completed:Wait()
end
end)
end
local Card = Instance_.new("Frame", Overlay)
Card.Size = UDim2.fromOffset(420, 320)
Card.Position = UDim2.new(0.5, -210, 0.5, -160)
Card.BackgroundColor3 = Color3.fromRGB(15, 20, 35)
Card.BackgroundTransparency = 0.15
Card.BorderSizePixel = 0
Card.ClipsDescendants = true
Instance_.new("UICorner", Card).CornerRadius = UDim.new(0, 16)
local Stroke = Instance_.new("UIStroke", Card)
Stroke.Color = Color3.fromRGB(58, 134, 255)
Stroke.Thickness = 2
Stroke.Transparency = 0.3
local GlowStroke = Instance_.new("UIStroke", Card)
GlowStroke.Color = Color3.fromRGB(100, 180, 255)
GlowStroke.Thickness = 4
GlowStroke.Transparency = 0.7
task.spawn(function()
while GlowStroke.Parent do
TweenService:Create(GlowStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Transparency = 0.3 }):Play()
task.wait(1.5)
TweenService:Create(GlowStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Transparency = 0.8 }):Play()
task.wait(1.5)
end
end)
local LogoFrame = Instance_.new("Frame", Card)
LogoFrame.Size = UDim2.fromOffset(80, 80)
LogoFrame.Position = UDim2.new(0.5, -40, 0, 20)
LogoFrame.BackgroundColor3 = Color3.fromRGB(58, 134, 255)
LogoFrame.BackgroundTransparency = 0.2
LogoFrame.BorderSizePixel = 0
Instance_.new("UICorner", LogoFrame).CornerRadius = UDim.new(0, 16)
Instance_.new("UIStroke", LogoFrame).Color = Color3.fromRGB(100, 180, 255)
local LogoText = Instance_.new("TextLabel", LogoFrame)
LogoText.Size = UDim2.fromScale(1, 1)
LogoText.BackgroundTransparency = 1
LogoText.Font = Enum.Font.GothamBlack
LogoText.TextSize = 32
LogoText.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoText.Text = "T&J"
task.spawn(function()
while LogoFrame.Parent do
TweenService:Create(LogoFrame, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0.4 }):Play()
task.wait(1)
TweenService:Create(LogoFrame, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { BackgroundTransparency = 0.1 }):Play()
task.wait(1)
end
end)
local Welcome = Instance_.new("TextLabel", Card)
Welcome.BackgroundTransparency = 1
Welcome.Position = UDim2.new(0, 0, 0, 110)
Welcome.Size = UDim2.new(1, 0, 0, 20)
Welcome.Font = Enum.Font.GothamBold
Welcome.TextSize = 14
Welcome.TextColor3 = Color3.fromRGB(150, 180, 220)
Welcome.Text = "BIENVENIDO A"
local Title = Instance_.new("TextLabel", Card)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 130)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 34
Title.TextColor3 = Color3.fromRGB(58, 134, 255)
Title.Text = "TOM AND JERRY"
local TitleGradient = Instance_.new("UIGradient", Title)
TitleGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 180, 255)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(58, 134, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 100, 255))
})
task.spawn(function()
local offset = 0
while TitleGradient.Parent do
offset = (offset + 0.01) % 1
TitleGradient.Offset = Vector2.new(offset, 0)
task.wait(0.05)
end
end)
local Line = Instance_.new("Frame", Card)
Line.Position = UDim2.new(0.1, 0, 0, 180)
Line.Size = UDim2.new(0.8, 0, 0, 1)
Line.BackgroundColor3 = Color3.fromRGB(58, 134, 255)
Line.BackgroundTransparency = 0.5
Line.BorderSizePixel = 0
local Question = Instance_.new("TextLabel", Card)
Question.BackgroundTransparency = 1
Question.Position = UDim2.new(0, 0, 0, 190)
Question.Size = UDim2.new(1, 0, 0, 18)
Question.Font = Enum.Font.Gotham
Question.TextSize = 13
Question.TextColor3 = Color3.fromRGB(200, 210, 230)
Question.Text = "¿Cómo se llama el creador del script?"
local TextBox = Instance_.new("TextBox", Card)
TextBox.Position = UDim2.new(0.1, 0, 0, 215)
TextBox.Size = UDim2.new(0.8, 0, 0, 38)
TextBox.BackgroundColor3 = Color3.fromRGB(25, 32, 50)
TextBox.BorderSizePixel = 0
TextBox.Font = Enum.Font.Code
TextBox.TextSize = 15
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.PlaceholderText = "Escribe el nombre del creador..."
TextBox.PlaceholderColor3 = Color3.fromRGB(80, 100, 140)
TextBox.ClearTextOnFocus = false
TextBox.Text = ""
Instance_.new("UICorner", TextBox).CornerRadius = UDim.new(0, 8)
local TextBoxStroke = Instance_.new("UIStroke", TextBox)
TextBoxStroke.Color = Color3.fromRGB(58, 134, 255)
TextBoxStroke.Thickness = 1
TextBoxStroke.Transparency = 0.6
local ErrorLabel = Instance_.new("TextLabel", Card)
ErrorLabel.BackgroundTransparency = 1
ErrorLabel.Position = UDim2.new(0, 0, 0, 258)
ErrorLabel.Size = UDim2.new(1, 0, 0, 16)
ErrorLabel.Font = Enum.Font.GothamBold
ErrorLabel.TextSize = 12
ErrorLabel.TextColor3 = Color3.fromRGB(255, 90, 100)
ErrorLabel.Text = ""
local decided, approved = false, false
local function finish(ok)
if decided then return end
decided, approved = true, ok == true
pcall(function()
TweenService:Create(Overlay, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 }):Play()
TweenService:Create(Card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Position = UDim2.new(0.5, -210, 0.5, -200), BackgroundTransparency = 1 }):Play()
end)
task.delay(0.45, function() pcall(function() ScreenGui:Destroy() end) end)
end
local ExecButton = Instance_.new("TextButton", Card)
ExecButton.Position = UDim2.new(0.1, 0, 0, 278)
ExecButton.Size = UDim2.new(0.8, 0, 0, 42)
ExecButton.BackgroundColor3 = Color3.fromRGB(58, 134, 255)
ExecButton.BorderSizePixel = 0
ExecButton.AutoButtonColor = true
ExecButton.Font = Enum.Font.GothamBold
ExecButton.TextSize = 15
ExecButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecButton.Text = "⚡ EJECUTAR SCRIPT"
Instance_.new("UICorner", ExecButton).CornerRadius = UDim.new(0, 8)
local EmitButton = Instance_.new("TextButton", Card)
EmitButton.Position = UDim2.new(0.1, 0, 0, 325)
EmitButton.Size = UDim2.new(0.8, 0, 0, 34)
EmitButton.BackgroundColor3 = Color3.fromRGB(35, 40, 55)
EmitButton.BorderSizePixel = 0
EmitButton.AutoButtonColor = true
EmitButton.Font = Enum.Font.GothamBold
EmitButton.TextSize = 13
EmitButton.TextColor3 = Color3.fromRGB(160, 170, 190)
EmitButton.Text = "EMITIR"
Instance_.new("UICorner", EmitButton).CornerRadius = UDim.new(0, 8)
local function tryExecute()
local input = TextBox.Text:gsub("%s+", ""):upper()
if input == "" then
ErrorLabel.TextColor3 = Color3.fromRGB(255, 180, 50)
ErrorLabel.Text = "⚠ Escribe el nombre del creador"
return
end
if input == CREATOR_NAME then
ErrorLabel.TextColor3 = Color3.fromRGB(80, 220, 120)
ErrorLabel.Text = "✓ Correcto, cargando script..."
task.delay(0.4, function() finish(true) end)
else
ErrorLabel.TextColor3 = Color3.fromRGB(255, 90, 100)
ErrorLabel.Text = "✗ Nombre incorrecto. Intenta de nuevo."
end
end
ExecButton.MouseButton1Click:Connect(tryExecute)
TextBox.FocusLost:Connect(function(enterPressed) if enterPressed then tryExecute() end end)
EmitButton.MouseButton1Click:Connect(function() finish(false) end)
task.spawn(function()
Card.Position = UDim2.new(0.5, -210, 0.5, -120)
Card.BackgroundTransparency = 1
TweenService:Create(Overlay, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 }):Play()
task.wait(0.2)
TweenService:Create(Card, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, -210, 0.5, -160), BackgroundTransparency = 0.15 }):Play()
end)
while not decided do
task.wait()
if not ScreenGui.Parent then break end
end
if not approved then return end
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local Remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local CurrentCamera = Workspace.CurrentCamera
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Backpack = LocalPlayer:WaitForChild("Backpack")
local function applyHideNameToCharacter(character)
task.wait(0.2)
local hrp = character:FindFirstChild("HumanoidRootPart")
if hrp then
local cbg = hrp:FindFirstChild("CharacterBillboardGui")
if cbg then
local pn = cbg:FindFirstChild("PlayerName")
if pn and pn:IsA("TextLabel") then
pn.Visible = not t9.hideNameEnabled
end
end
end
end
LocalPlayer.CharacterAdded:Connect(function(character)
Character = character
Humanoid = character:WaitForChild("Humanoid")
HumanoidRootPart = character:WaitForChild("HumanoidRootPart")
Backpack = LocalPlayer:WaitForChild("Backpack")
if t9 and t9.hideNameEnabled then
applyHideNameToCharacter(character)
end
end)
local v96 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local DroppedItems = Workspace:WaitForChild("DroppedItems")
local t2, t3, t4, t5, t6, t7 = {}, {}, {}, {}, {}, {}
local t8 = {
Common = Color3.fromRGB(255, 255, 255), Uncommon = Color3.fromRGB(99, 255, 52),
Rare = Color3.fromRGB(51, 170, 255), Epic = Color3.fromRGB(237, 44, 255),
Legendary = Color3.fromRGB(255, 150, 0), Omega = Color3.fromRGB(255, 20, 51)
}
local t9 = {
silentAimEnabled = false, aimbotEnabled = false, aimbotPart = "Head", fovRadius = 120, aimTarget = nil,
nameESPEnabled = false, safeESPEnabled = false, distanceESPEnabled = false, healthESPEnabled = false,
inventoryESPEnabled = false, droppedESPEnabled = false, jumpPowerEnabled = false, infiniteStaminaEnabled = false,
antiLockEnabled = false, antiKillEnabled = false, autoPickupEnabled = false,
spinEnabled = false, spinSpeed = 50, antiRagdollEnabled = false, meleeAuraEnabled = false,
autoAttackEnabled = false, skipCrateEnabled = false, snapUnderMapEnabled = false, snapActive = false,
snapDepth = 10, underMapPos = nil, isFlickering = false, autoMinigameEnabled = false,
walkSpeedEnabled = false, speedValue = 0.05, bumpAuraEnabled = false,
fpsBoostEnabled = false, hideNameEnabled = false, debugEnabled = false, HISTORY_SIZE = 5,
snapThread = nil, VELOCITY_LIMIT = 200, DETECT_FRAMES = 5, autoAttackRunning = false,
staminaLoopRunning = false, _pickupCleanupCtr = 0, _hbFrame = 0, _antiLockTimer = 0,
_rsFrame = 0, _cachedTarget = nil, _espHbFrame = 0, opened = true, autoQuick11Enabled = false,
_q11Ready = false, _q11Service = nil, _atmFarmLoaded = false, selectedAmmoType = "Pistol", jobIdValue = ""
}
shared._mhAimPart = "Head"
local spectateEnabled, spectateTarget, spectateConn = false, nil, nil
local InfiniteStaminaModule = (function()
local Player = LocalPlayer
local RemotesFolder = ReplicatedStorage:WaitForChild("Remotes", 10)
local SendRemote = RemotesFolder and (RemotesFolder:FindFirstChild("Send") or RemotesFolder:FindFirstChild("FireServer"))
local RemoteCounter
pcall(function()
if getgc then
for _, obj in ipairs(getgc(true)) do
if typeof(obj) == "table" and rawget(obj, "event") and rawget(obj, "func") then
RemoteCounter = obj
break
end
end
end
end)
local function FireServerHook(...)
if not SendRemote then return false end
local args = {...}
if RemoteCounter and type(RemoteCounter.event) == "number" then
RemoteCounter.event = RemoteCounter.event + 1
return pcall(function() SendRemote:FireServer(RemoteCounter.event, unpack(args)) end)
else
return pcall(function() SendRemote:FireServer(unpack(args)) end)
end
end
local InfStaminaEnabled = false
local OriginalSprintUpdate = nil
local AutoSprintLoop = nil
local InfStaminaSprintBar = nil
local function ApplyStaminaCompatFallback()
if not InfStaminaEnabled then return end
for _, rootObj in ipairs({Player, Player.Character}) do
if rootObj then
pcall(function()
for attrName, attrValue in pairs(rootObj:GetAttributes()) do
local key = tostring(attrName):lower()
if key:find("stamina", 1, true) and type(attrValue) == "number" then
rootObj:SetAttribute(attrName, attrValue <= 1.5 and 1 or math.max(attrValue, 100))
end
end
end)
for _, obj in ipairs(rootObj:GetDescendants()) do
if obj:IsA("NumberValue") or obj:IsA("IntValue") then
local key = tostring(obj.Name):lower()
if key:find("stamina", 1, true) then
pcall(function() obj.Value = obj.Value <= 1.5 and 1 or math.max(obj.Value, 100) end)
end
end
end
end
end
pcall(function()
local sprintModule = require(ReplicatedStorage.Modules.Game.Sprint)
if type(sprintModule) == "table" then
for key, value in pairs(sprintModule) do
local name = tostring(key):lower()
if name:find("stamina", 1, true) then
if type(value) == "number" then
sprintModule[key] = value <= 1.5 and 1 or math.max(value, 100)
elseif type(value) == "table" and type(value.set) == "function" then
pcall(function() value.set(1) end)
end
end
end
end
end)
end
local function toggleStamina(enable)
InfStaminaEnabled = enable and true or false
if AutoSprintLoop then
pcall(function() task.cancel(AutoSprintLoop) end)
AutoSprintLoop = nil
end
pcall(function()
local okSprint, sprintModule = pcall(function() return require(ReplicatedStorage.Modules.Game.Sprint) end)
local sprintBar = nil
if okSprint and sprintModule and sprintModule.consume_stamina then
local consumeFunc = sprintModule.consume_stamina
local getter = getupvalue or (debug and debug.getupvalue)
if getter then
pcall(function()
local a, b = getter(consumeFunc, 2)
local up = (type(a) == "string" and b ~= nil) and b or a
if type(up) == "table" and rawget(up, "sprint_bar") then sprintBar = up.sprint_bar end
end)
end
if not sprintBar and getupvalues then
pcall(function()
local ups = getupvalues(consumeFunc)
for _, up in pairs(ups or {}) do
if type(up) == "table" and rawget(up, "sprint_bar") then
sprintBar = up.sprint_bar
break
end
end
end)
end
end
if InfStaminaEnabled then
if sprintBar and type(sprintBar.update) == "function" then
if not OriginalSprintUpdate then OriginalSprintUpdate = sprintBar.update end
local originalUpdate = OriginalSprintUpdate
sprintBar.update = function(...) return originalUpdate(function() return 1 end) end
InfStaminaSprintBar = sprintBar
end
AutoSprintLoop = task.spawn(function()
while InfStaminaEnabled do
pcall(ApplyStaminaCompatFallback)
pcall(function()
FireServerHook("set_sprinting_1", true)
task.wait(0.5)
FireServerHook("set_sprinting_1", false)
end)
task.wait(0.1)
end
pcall(function() FireServerHook("set_sprinting_1", false) end)
end)
else
pcall(function() FireServerHook("set_sprinting_1", false) end)
if OriginalSprintUpdate and InfStaminaSprintBar then
pcall(function() InfStaminaSprintBar.update = OriginalSprintUpdate end)
end
OriginalSprintUpdate = nil
InfStaminaSprintBar = nil
end
end)
end
return {
SetEnabled = toggleStamina,
IsEnabled = function() return InfStaminaEnabled end,
GetSprintBar = function() return InfStaminaSprintBar end,
}
end)()
local ESPInventoryModule = (function()
local Player = LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local ItemsFolder = ReplicatedStorage:WaitForChild("Items", 10)
local RarityColors = {
Common = Color3.fromRGB(255, 255, 255), Uncommon = Color3.fromRGB(99, 255, 52),
Rare = Color3.fromRGB(51, 170, 255), Epic = Color3.fromRGB(237, 44, 255),
Legendary = Color3.fromRGB(255, 150, 0), Omega = Color3.fromRGB(255, 20, 51),
}
local ESPSettings = { WeaponESPEnabled = false, ItemESPEnabled = false, MaxRenderDistance = 1000000 }
local RegisteredWeaponDB = {}
local function RegisterFolderItems(folder)
if not folder then return end
for _, item in ipairs(folder:GetChildren()) do
if item:IsA("Tool") then
local handle = item:FindFirstChild("Handle")
local dName = item:GetAttribute("DisplayName") or item.Name
local iId = item:GetAttribute("ItemId") or item:GetAttribute("Id") or item.Name
local rarity = item:GetAttribute("RarityName") or "Common"
local img = item:GetAttribute("ImageId") or ""
local key
if handle then
local mesh = handle:FindFirstChildOfClass("SpecialMesh")
if mesh and mesh.MeshId ~= "" then key = mesh.MeshId .. (mesh.TextureId or "") .. "RARITY" .. rarity
elseif handle:IsA("MeshPart") and handle.MeshId ~= "" then key = handle.MeshId .. (handle.TextureID or "") .. "RARITY" .. rarity end
end
if not key and iId ~= "" and iId ~= item.Name then key = "ITEMID" .. iId .. "RARITY" .. rarity end
if not key then key = "NAME_" .. dName .. "_" .. item.Name .. "RARITY" .. rarity end
RegisteredWeaponDB[key] = { Name = dName, Rarity = rarity, ImageId = img, ToolName = item.Name }
end
end
end
if ItemsFolder then
for _, sub in ipairs({"gun", "melee", "throwable", "consumable", "farming", "misc", "rod", "fish"}) do
RegisterFolderItems(ItemsFolder:FindFirstChild(sub))
end
end
local function GetWeaponData(tool)
if not tool or not tool:IsA("Tool") then return nil end
local handle = tool:FindFirstChild("Handle")
local dName = tool:GetAttribute("DisplayName") or tool.Name
local iId = tool:GetAttribute("ItemId") or tool:GetAttribute("Id") or tool.Name
local rarity = tool:GetAttribute("RarityName") or "Common"
local key
if handle then
local mesh = handle:FindFirstChildOfClass("SpecialMesh")
if mesh and mesh.MeshId ~= "" then key = mesh.MeshId .. (mesh.TextureId or "") .. "RARITY" .. rarity
elseif handle:IsA("MeshPart") and handle.MeshId ~= "" then key = handle.MeshId .. (handle.TextureID or "") .. "RARITY" .. rarity end
end
if not key and iId ~= "" and iId ~= tool.Name then key = "ITEMID_" .. iId .. "RARITY" .. rarity end
if not key then key = "NAME_" .. dName .. "_" .. tool.Name .. "RARITY" .. rarity end
return RegisteredWeaponDB[key]
end
local function ChinoNormalizarIcono(value)
if value == nil then return nil end
local id = tostring(value):gsub("^%s+", ""):gsub("%s+$", "")
if id == "" or id == "nil" or id == "0" then return nil end
if id:ma
