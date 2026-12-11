local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

local TargetGui = (gethui and gethui()) or CoreGui
if TargetGui:FindFirstChild("MHG_SCR_UI") then
    TargetGui:FindFirstChild("MHG_SCR_UI"):Destroy()
end

getgenv().MHG = {
    Lang = "VI", Weapon = "Melee", AutoFarmLevel = false, AutoFarmIsland = false,
    AutoFarmMaterial = false, SelectedMaterial = "Scrap Metal", PvP_IgnoreAlly = true,
    Aimbot = false, FOV_Aim = 120, AimGun = false, AimBuddy = false, AutoAimSkill = false,
    ESP_HP = false, ESP_Flower = false, ESP_Chest = false, ESP_Fruit = false, ESP_MysteryNPC = false,
    SelectedBoss = "rip_indra", AutoQuestBoss = false, SelectedRaid = "Flame",
    DungeonWeapon = "Melee", AutoStartDungeon = false, AutoPickItem = false, DungeonIgnoreAlly = true,
    AutoMirage = false, AutoMirrorFractal = false, AutoDoughKing = false, AutoTrialV4 = false, AutoGearV4 = false,
    AutoKillSeaBeast = false, UseDragonstormSB = false, FindVolcano = false, AutoVolcano = false,
    FindLeviathan = false, AutoKillLeviathan = false, RemoveFog = false, NoStun = false,
    NoClip = false, WalkOnWater = false, WalkSpeed = 16, AntiAdmin = false
}

local Locales = {
    VI = {Farm = "Farm", PvP = "PVP / ESP", Teleport = "Teleport", Boss = "Boss / Raid", Dungeon = "Dungeon", RaceV4 = "Race V4", SeaEvent = "Sea Event", Shop = "Shop", Misc = "Khác"},
    EN = {Farm = "Auto Farm", PvP = "PVP / ESP", Teleport = "Teleport", Boss = "Boss / Raid", Dungeon = "Dungeon", RaceV4 = "Race V4", SeaEvent = "Sea Event", Shop = "Shop", Misc = "Misc"},
    CN = {Farm = "自动刷级", PvP = "战斗 / 透视", Teleport = "传送", Boss = "首领 / 副本", Dungeon = "地下城", RaceV4 = "种族 V4", SeaEvent = "海上事件", Shop = "商店", Misc = "其他"}
}

local ScreenGui = Instance.new("ScreenGui", TargetGui)
ScreenGui.Name = "MHG_SCR_UI"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 560, 0, 360)
MainFrame.Position = UDim2.new(0.5, -280, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 36)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 31, 40)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "MHG_SCR"
Title.TextColor3 = Color3.fromRGB(0, 210, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local function CreateControlBtn(text, posOffset, color, callback)
    local btn = Instance.new("TextButton", TopBar)
    btn.Size = UDim2.new(0, 26, 0, 26)
    btn.Position = UDim2.new(1, posOffset, 0.5, -13)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
end

local isMin, isMax = false, false
CreateControlBtn("-", -92, Color3.fromRGB(55, 60, 75), function()
    isMin = not isMin
    MainFrame.Size = isMin and UDim2.new(0, 560, 0, 36) or (isMax and UDim2.new(0, 740, 0, 480) or UDim2.new(0, 560, 0, 360))
end)
CreateControlBtn("□", -62, Color3.fromRGB(55, 60, 75), function()
    isMin = false
    isMax = not isMax
    MainFrame.Size = isMax and UDim2.new(0, 740, 0, 480) or UDim2.new(0, 560, 0, 360)
end)
CreateControlBtn("X", -32, Color3.fromRGB(210, 55, 65), function()
    ScreenGui:Destroy()
end)

local Body = Instance.new("Frame", MainFrame)
Body.Size = UDim2.new(1, 0, 1, -36)
Body.Position = UDim2.new(0, 0, 0, 36)
Body.BackgroundTransparency = 1
Body.ClipsDescendants = true

local TabList = Instance.new("ScrollingFrame", Body)
TabList.Size = UDim2.new(0, 135, 1, -10)
TabList.Position = UDim2.new(0, 6, 0, 5)
TabList.BackgroundColor3 = Color3.fromRGB(25, 28, 35)
TabList.ScrollBarThickness = 2
TabList.AutomaticCanvasSize = Enum.AutomaticSize.Y
Instance.new("UICorner", TabList).CornerRadius = UDim.new(0, 6)
local TabLayout = Instance.new("UIListLayout", TabList)
TabLayout.Padding = UDim.new(0, 4)
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local PagesFolder = Instance.new("Frame", Body)
PagesFolder.Size = UDim2.new(1, -152, 1, -10)
PagesFolder.Position = UDim2.new(0, 146, 0, 5)
PagesFolder.BackgroundColor3 = Color3.fromRGB(25, 28, 35)
Instance.new("UICorner", PagesFolder).CornerRadius = UDim.new(0, 6)
local Tabs, Pages = {}, {}
local function CreateTab(key)
    local btn = Instance.new("TextButton", TabList)
    btn.Size = UDim2.new(0.92, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(35, 39, 48)
    btn.Text = Locales[getgenv().MHG.Lang][key]
    btn.TextColor3 = Color3.fromRGB(210, 215, 225)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local page = Instance.new("ScrollingFrame", PagesFolder)
    page.Size = UDim2.new(1, -12, 1, -12)
    page.Position = UDim2.new(0, 6, 0, 6)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.Visible = false
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        for _, b in pairs(Tabs) do b.BackgroundColor3 = Color3.fromRGB(35, 39, 48) end
        page.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(0, 140, 210)
    end)
    Tabs[key], Pages[key] = btn, page
    return page
end

local function AddToggle(page, text, default, cb)
    local state = default
    local btn = Instance.new("TextButton", page)
    btn.Size = UDim2.new(1, -8, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(235, 235, 240)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    local ind = Instance.new("Frame", btn)
    ind.Size = UDim2.new(0, 18, 0, 18)
    ind.Position = UDim2.new(1, -26, 0.5, -9)
    ind.BackgroundColor3 = state and Color3.fromRGB(45, 200, 110) or Color3.fromRGB(80, 85, 95)
    Instance.new("UICorner", ind).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(function()
        state = not state
        ind.BackgroundColor3 = state and Color3.fromRGB(45, 200, 110) or Color3.fromRGB(80, 85, 95)
        cb(state)
    end)
end

local function AddButton(page, text, cb)
    local btn = Instance.new("TextButton", page)
    btn.Size = UDim2.new(1, -8, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(45, 52, 68)
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(cb)
end

local function AddDropdown(page, text, opts, cb)
    local idx = 1
    local btn = Instance.new("TextButton", page)
    btn.Size = UDim2.new(1, -8, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
    btn.Text = "  " .. text .. ": [" .. tostring(opts[idx]) .. "]"
    btn.TextColor3 = Color3.fromRGB(235, 235, 240)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(function()
        idx = (idx % #opts) + 1
        btn.Text = "  " .. text .. ": [" .. tostring(opts[idx]) .. "]"
        cb(opts[idx])
    end)
end

local function AddSlider(page, text, minV, maxV, defV, cb)
    local val = defV
    local fr = Instance.new("Frame", page)
    fr.Size = UDim2.new(1, -8, 0, 36)
    fr.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
    Instance.new("UICorner", fr).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel", fr)
    lbl.Size = UDim2.new(0.6, 0, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. val
    lbl.TextColor3 = Color3.fromRGB(235, 235, 240)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local step = math.max(1, math.floor((maxV - minV) / 20))
    local m = Instance.new("TextButton", fr)
    m.Size = UDim2.new(0, 28, 0, 24)
    m.Position = UDim2.new(1, -66, 0.5, -12)
    m.BackgroundColor3 = Color3.fromRGB(55, 60, 75)
    m.Text = "-"
    m.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", m).CornerRadius = UDim.new(0, 4)
    local p = Instance.new("TextButton", fr)
    p.Size = UDim2.new(0, 28, 0, 24)
    p.Position = UDim2.new(1, -34, 0.5, -12)
    p.BackgroundColor3 = Color3.fromRGB(55, 60, 75)
    p.Text = "+"
    p.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", p).CornerRadius = UDim.new(0, 4)
    m.MouseButton1Click:Connect(function() val = math.max(minV, val - step) lbl.Text = text .. ": " .. val cb(val) end)
    p.MouseButton1Click:Connect(function() val = math.min(maxV, val + step) lbl.Text = text .. ": " .. val cb(val) end)
end

local curTween
local function TweenTo(cf, spd)
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local d = (root.Position - cf.Position).Magnitude
    if d < 10 then root.CFrame = cf return end
    if curTween then curTween:Cancel() end
    curTween = TweenService:Create(root, TweenInfo.new(d / (spd or 320), Enum.EasingStyle.Linear), {CFrame = cf})
    curTween:Play()
end

local function EquipWeapon(wType)
    local char, bp = LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")
    if not char or not bp then return end
    for _, t in ipairs(bp:GetChildren()) do
        if t:IsA("Tool") and (t.ToolTip == wType or string.find(string.lower(t.Name), string.lower(wType))) then
            char.Humanoid:EquipTool(t) break
        end
    end
end

local function IsAlly(p)
    return (not p or p == LocalPlayer) or (p.Team and LocalPlayer.Team and p.Team == LocalPlayer.Team)
end
local pFarm, pPvP, pTele = CreateTab("Farm"), CreateTab("PvP"), CreateTab("Teleport")
local pBoss, pDung, pRace = CreateTab("Boss"), CreateTab("Dungeon"), CreateTab("RaceV4")
local pSea, pShop, pMisc = CreateTab("SeaEvent"), CreateTab("Shop"), CreateTab("Misc")

AddDropdown(pFarm, "Chọn vũ khí Farm", {"Melee", "Fruit", "Sword", "Gun"}, function(v) getgenv().MHG.Weapon = v end)
AddToggle(pFarm, "Farm Level (Tự nhận nhiệm vụ)", false, function(v) getgenv().MHG.AutoFarmLevel = v end)
AddToggle(pFarm, "Farm Islands", false, function(v) getgenv().MHG.AutoFarmIsland = v end)
AddDropdown(pFarm, "List nguyên liệu", {"Scrap Metal", "Leather", "Angel Wings", "Magma Ore", "Radioactive", "Dragon Scale"}, function(v) getgenv().MHG.SelectedMaterial = v end)
AddToggle(pFarm, "Farm Nguyên Liệu", false, function(v) getgenv().MHG.AutoFarmMaterial = v end)

AddToggle(pPvP, "Không aim đồng minh", true, function(v) getgenv().MHG.PvP_IgnoreAlly = v end)
AddToggle(pPvP, "Aimbot (Không khóa camera)", false, function(v) getgenv().MHG.Aimbot = v end)
AddSlider(pPvP, "FOV Aim", 30, 500, 120, function(v) getgenv().MHG.FOV_Aim = v end)
AddToggle(pPvP, "Aim Gun", false, function(v) getgenv().MHG.AimGun = v end)
AddToggle(pPvP, "Aim Buddy", false, function(v) getgenv().MHG.AimBuddy = v end)
AddToggle(pPvP, "Auto bật Aim Skill", false, function(v) getgenv().MHG.AutoAimSkill = v end)
AddToggle(pPvP, "ESP HP địch và đồng minh", false, function(v) getgenv().MHG.ESP_HP = v end)
AddToggle(pPvP, "ESP Flower", false, function(v) getgenv().MHG.ESP_Flower = v end)
AddToggle(pPvP, "ESP Chest", false, function(v) getgenv().MHG.ESP_Chest = v end)
AddToggle(pPvP, "ESP Fruit", false, function(v) getgenv().MHG.ESP_Fruit = v end)
AddToggle(pPvP, "ESP Người bán vật phẩm bí ẩn", false, function(v) getgenv().MHG.ESP_MysteryNPC = v end)

AddButton(pTele, "Teleport về Sea 1", function() CommF:InvokeServer("TravelMain") end)
AddButton(pTele, "Teleport về Sea 2", function() CommF:InvokeServer("TravelDressrosa") end)
AddButton(pTele, "Teleport về Sea 3", function() CommF:InvokeServer("TravelZou") end)
local Islands = {["Starter Island"] = CFrame.new(1071,16,1426), ["Jungle"] = CFrame.new(-1612,36,149), ["Kingdom of Rose"] = CFrame.new(-387,73,298), ["Hydra Island"] = CFrame.new(5228,604,345), ["Floating Turtle"] = CFrame.new(-13274,332,-7769), ["The Cafe (Sea 2)"] = CFrame.new(-380,77,255), ["Raid Law (Sea 2)"] = CFrame.new(-5560,314,-2664), ["Raid Fruit (Sea 2)"] = CFrame.new(-6438,250,-4501), ["Mansion (Sea 3)"] = CFrame.new(-12471,374,-7551)}
local selIsl = "Starter Island"
AddDropdown(pTele, "List đảo theo Sea", {"Starter Island", "Jungle", "Kingdom of Rose", "Hydra Island", "Floating Turtle"}, function(v) selIsl = v end)
AddButton(pTele, "Bay tới đảo đã chọn", function() if Islands[selIsl] then TweenTo(Islands[selIsl], 350) end end)
AddButton(pTele, "Teleport The Cafe (Sea 2)", function() TweenTo(Islands["The Cafe (Sea 2)"], 350) end)
AddButton(pTele, "Teleport Raid Law (Sea 2)", function() TweenTo(Islands["Raid Law (Sea 2)"], 350) end)
AddButton(pTele, "Teleport Raid Fruit (Sea 2)", function() TweenTo(Islands["Raid Fruit (Sea 2)"], 350) end)
AddButton(pTele, "Teleport Mansion (Sea 3)", function() TweenTo(Islands["Mansion (Sea 3)"], 350) end)

AddDropdown(pBoss, "Tùy chọn Boss", {"rip_indra", "Dough King", "Cake Queen", "Don Swan", "Gorilla King"}, function(v) getgenv().MHG.SelectedBoss = v end)
AddToggle(pBoss, "Auto Quest & Đánh Boss", false, function(v) getgenv().MHG.AutoQuestBoss = v end)
AddDropdown(pBoss, "Loại Raid", {"Flame", "Ice", "Quake", "Light", "Dark", "Buddha", "Dough", "Law"}, function(v) getgenv().MHG.SelectedRaid = v end)
AddButton(pBoss, "Bắt đầu Raid", function()
    if getgenv().MHG.SelectedRaid == "Law" then CommF:InvokeServer("BlackbeardReward", "Microchip", "2")
    else CommF:InvokeServer("RaidsNpc", "Select", getgenv().MHG.SelectedRaid) end
end)

AddDropdown(pDung, "Vũ khí Dungeon", {"Melee", "Fruit", "Sword", "Gun"}, function(v) getgenv().MHG.DungeonWeapon = v end)
AddToggle(pDung, "Auto Start Dungeon", false, function(v) getgenv().MHG.AutoStartDungeon = v end)
AddToggle(pDung, "Auto Pick Item", false, function(v) getgenv().MHG.AutoPickItem = v end)
AddToggle(pDung, "Không đánh đồng minh", true, function(v) getgenv().MHG.DungeonIgnoreAlly = v end)

AddToggle(pRace, "Auto tìm đảo ẩn nhìn trăng", false, function(v) getgenv().MHG.AutoMirage = v end)
AddToggle(pRace, "Auto tìm mảnh gương", false, function(v) getgenv().MHG.AutoMirrorFractal = v end)
AddToggle(pRace, "Đánh Dough King", false, function(v) getgenv().MHG.AutoDoughKing = v end)
AddToggle(pRace, "Auto Trial V4", false, function(v) getgenv().MHG.AutoTrialV4 = v end)
AddToggle(pRace, "Auto lắp Gear", false, function(v) getgenv().MHG.AutoGearV4 = v end)

AddToggle(pSea, "Auto kill quái biển", false, function(v) getgenv().MHG.AutoKillSeaBeast = v end)
AddToggle(pSea, "Dùng súng Dragonstorm bắn quái biển", false, function(v) getgenv().MHG.UseDragonstormSB = v end)
AddToggle(pSea, "Tìm đảo núi lửa", false, function(v) getgenv().MHG.FindVolcano = v end)
AddToggle(pSea, "Auto start đảo núi lửa & nhặt xương", false, function(v) getgenv().MHG.AutoVolcano = v end)
AddToggle(pSea, "Tìm đảo Leviathan", false, function(v) getgenv().MHG.FindLeviathan = v end)
AddToggle(pSea, "Auto kill Leviathan (Dual Flip)", false, function(v) getgenv().MHG.AutoKillLeviathan = v end)

AddDropdown(pShop, "List bán Kiếm", {"Katana", "Cutlass", "Dual Katana", "Bisento", "Soul Cane"}, function(v) CommF:InvokeServer("BuyItem", v) end)
AddDropdown(pShop, "List bán Melee", {"BlackLeg", "Electro", "FishmanKarate", "DragonClaw", "Superhuman", "Godhuman"}, function(v) CommF:InvokeServer("Buy" .. v) end)
AddDropdown(pShop, "List bán Gun", {"Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Kabucha"}, function(v) CommF:InvokeServer("BuyItem", v) end)
AddDropdown(pShop, "List bán Devil Fruit", {"Rocket-Rocket", "Spin-Spin", "Chop-Chop", "Bomb-Bomb", "Buddha-Buddha", "Kitsune-Kitsune"}, function(v) CommF:InvokeServer("PurchaseRawFruit", v, false) end)
AddDropdown(pShop, "List bán Fruit Đảo Ẩn", {"Buddha-Buddha", "Portal-Portal", "Dough-Dough", "Kitsune-Kitsune"}, function(v) CommF:InvokeServer("PurchaseRawFruit", v, true) end)

AddToggle(pMisc, "Remove sương mù", false, function(v) getgenv().MHG.RemoveFog = v end)
AddToggle(pMisc, "No Stun", false, function(v) getgenv().MHG.NoStun = v end)
AddToggle(pMisc, "No Clip", false, function(v) getgenv().MHG.NoClip = v end)
AddToggle(pMisc, "Đi trên nước", false, function(v) getgenv().MHG.WalkOnWater = v end)
AddSlider(pMisc, "Hack tốc chạy", 16, 350, 16, function(v) getgenv().MHG.WalkSpeed = v end)
AddButton(pMisc, "Hop Server", function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
AddToggle(pMisc, "Tự chuyển server khi có Admin", false, function(v) getgenv().MHG.AntiAdmin = v end)
AddDropdown(pMisc, "Ngôn ngữ (Việt / Anh / Trung)", {"VI", "EN", "CN"}, function(l)
    getgenv().MHG.Lang = l
    for k, b in pairs(Tabsdo b.Text = Locales[l][k] end
end)

Pages["Farm"].Visible = true
Tabs["Farm"].BackgroundColor3 = Color3.fromRGB(0, 140, 210)
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    local root, hum = char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
    if getgenv().MHG.NoClip or getgenv().MHG.AutoFarmLevel or getgenv().MHG.AutoFarmIsland or getgenv().MHG.AutoQuestBoss then
        for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end
    if hum and getgenv().MHG.WalkSpeed ~= 16 then hum.WalkSpeed = getgenv().MHG.WalkSpeed end
    if getgenv().MHG.NoStun and hum then hum.PlatformStand = false if char:FindFirstChild("Stun") then char.Stun:Destroy() end end
    if getgenv().MHG.WalkOnWater and root and root.Position.Y < 2 then root.CFrame = CFrame.new(root.Position.X, 2.2, root.Position.Z) * root.CFrame.Rotation end
end)

local function GetQuestData()
    local lv = LocalPlayer.Data.Level.Value
    if lv < 10 then return "BanditQuest1", 1, "Bandit", CFrame.new(1059, 15, 1550)
    elseif lv < 15 then return "JungleQuest", 1, "Monkey", CFrame.new(-1598, 35, 153)
    elseif lv < 30 then return "JungleQuest", 2, "Gorilla", CFrame.new(-1598, 35, 153)
    elseif lv < 40 then return "BuggyQuest1", 1, "Pirate", CFrame.new(-1141, 4, 3831)
    elseif lv < 60 then return "BuggyQuest1", 2, "Brute", CFrame.new(-1141, 4, 3831)
    elseif lv < 75 then return "DesertQuest", 1, "Desert Bandit", CFrame.new(894, 6, 4392)
    elseif lv < 90 then return "DesertQuest", 2, "Desert Officer", CFrame.new(894, 6, 4392)
    elseif lv < 100 then return "SnowQuest", 1, "Snow Bandit", CFrame.new(1389, 88, -1298)
    elseif lv < 120 then return "SnowQuest", 2, "Snowman", CFrame.new(1389, 88, -1298)
    elseif lv < 150 then return "MarineQuest2", 1, "Chief Petty Officer", CFrame.new(-5039, 27, 4324)
    elseif lv < 175 then return "SkyQuest", 1, "Sky Bandit", CFrame.new(-4839, 717, -2619)
    elseif lv < 190 then return "SkyQuest", 2, "Dark Master", CFrame.new(-4839, 717, -2619)
    elseif lv < 210 then return "PrisonerQuest", 1, "Prisoner", CFrame.new(5308, 1, 475)
    elseif lv < 250 then return "PrisonerQuest", 2, "Dangerous Prisoner", CFrame.new(5308, 1, 475)
    elseif lv < 300 then return "ColosseumQuest", 1, "Toga Warrior", CFrame.new(-1580, 6, -2986)
    elseif lv < 375 then return "MagmaQuest", 1, "Military Soldier", CFrame.new(-5313, 12, 8515)
    elseif lv < 450 then return "FishmanQuest", 1, "Fishman Warrior", CFrame.new(61122, 18, 1569)
    elseif lv < 625 then return "SkyExp1Quest", 1, "God's Guard", CFrame.new(-4721, 843, -1949)
    elseif lv < 700 then return "FountainQuest", 1, "Galley Pirate", CFrame.new(5259, 37, 4050)
    elseif lv < 775 then return "Area1Quest", 1, "Raider", CFrame.new(-429, 71, 1836)
    elseif lv < 875 then return "Area2Quest", 1, "Swan Pirate", CFrame.new(638, 73, 918)
    elseif lv < 950 then return "MarineQuest3", 1, "Marine Lieutenant", CFrame.new(-2440, 73, -3216)
    elseif lv < 1100 then return "ZombieQuest", 1, "Zombie", CFrame.new(-5497, 47, -795)
    elseif lv < 1250 then return "SnowMountainQuest", 1, "Snow Trooper", CFrame.new(609, 400, -5372)
    elseif lv < 1350 then return "IceSideQuest", 1, "Lab Subordinate", CFrame.new(-6064, 15, -4902)
    elseif lv < 1425 then return "FireSideQuest", 1, "Magma Ninja", CFrame.new(-5428, 15, -5299)
    elseif lv < 1500 then return "ShipQuest1", 1, "Ship Deckhand", CFrame.new(1037, 125, 32911)
    elseif lv < 1575 then return "PiratePortQuest", 1, "Pirate Millionaire", CFrame.new(-290, 42, 5581)
    elseif lv < 1700 then return "AmazonQuest", 1, "Female Islander", CFrame.new(5832, 51, -1101)
    elseif lv < 1775 then return "MarineTreeIsland", 1, "Marine Commodore", CFrame.new(2180, 27, -6741)
    elseif lv < 1900 then return "DeepForestIsland3", 1, "Fishman Raider", CFrame.new(-10581, 330, -8761)
    elseif lv < 2075 then return "DeepForestIsland", 1, "Forest Pirate", CFrame.new(-13234, 331, -7625)
    elseif lv < 2200 then return "HauntedQuest1", 1, "Reborn Skeleton", CFrame.new(-9479, 141, 5566)
    elseif lv < 2300 then return "NutIslandQuest", 1, "Peanut Scout", CFrame.new(-2104, 38, -10194)
    elseif lv < 2450 then return "IceCreamIslandQuest", 1, "Ice Cream Chef", CFrame.new(-820, 65, -10965)
    else return "TikiQuest1", 1, "Isle Outlaw", CFrame.new(-16547, 55, -173) end
end
local MaterialTable = {
    ["Scrap Metal"] = {Mob = "Pirate", Pos = CFrame.new(-1141, 15, 3831)},
    ["Leather"] = {Mob = "Brute", Pos = CFrame.new(-1141, 15, 3831)},
    ["Angel Wings"] = {Mob = "God's Guard", Pos = CFrame.new(-4721, 845, -1949)},
    ["Magma Ore"] = {Mob = "Military Soldier", Pos = CFrame.new(-5313, 20, 8515)},
    ["Radioactive"] = {Mob = "Factory Staff", Pos = CFrame.new(-500, 75, -500)},
    ["Dragon Scale"] = {Mob = "Dragon Crew Warrior", Pos = CFrame.new(5824, 52, -1101)}
}

local function UpdateESP(part, tagName, text, color, enabled)
    if not part then return end
    local gui = part:FindFirstChild(tagName)
    if not enabled then if gui then gui:Destroy() end return end
    if not gui then
        gui = Instance.new("BillboardGui", part)
        gui.Name = tagName
        gui.Size = UDim2.new(0, 140, 0, 32)
        gui.AlwaysOnTop = true
        gui.StudsOffset = Vector3.new(0, 2.5, 0)
        local lbl = Instance.new("TextLabel", gui)
        lbl.Name = "Label"
        lbl.Size = UDim2.new(1, 0, 1, 0)
        lbl.BackgroundTransparency = 1
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 12
        lbl.TextStrokeTransparency = 0.4
    end
    local lbl = gui:FindFirstChild("Label")
    if lbl then
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local dist = root and math.floor((root.Position - part.Position).Magnitude) or 0
        lbl.Text = text .. " [" .. dist .. "m]"
        lbl.TextColor3 = color
    end
end

local function GetClosestTarget()
    local target, shortest = nil, getgenv().MHG.FOV_Aim
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            if getgenv().MHG.PvP_IgnoreAlly and IsAlly(p) then continue end
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                if onScreen then
                    local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if mag < shortest then shortest = mag target = p.Character.HumanoidRootPart end
                end
            end
        end
    end
    return target
end

task.spawn(function()
    while task.wait(0.25) do
        pcall(function()
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if getgenv().MHG.RemoveFog then Lighting.FogEnd = 9e9 end
            if getgenv().MHG.AntiAdmin then
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p:GetRankInGroup(1200769) >= 100 then TeleportService:Teleport(game.PlaceId, LocalPlayer) end
                end
            end
            if getgenv().MHG.AutoPickItem and root then
                for _, item in ipairs(workspace:GetChildren()) do
                    if item:IsA("Tool") and item:FindFirstChild("Handle") then item.Handle.CFrame = root.CFrame end
                end
            end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    local hpText = p.Name .. " (" .. math.floor(hum and hum.Health or 0) .. " HP)"
                    local col = IsAlly(p) and Color3.fromRGB(80, 220, 120) or Color3.fromRGB(255, 75, 75)
                    UpdateESP(p.Character.Head, "MHG_ESP_HP", hpText, col, getgenv().MHG.ESP_HP)
                end
            end
            for _, obj in ipairs(workspace:GetChildren()) do
                if (obj:IsA("Tool") or string.find(obj.Name, "Fruit")) and obj:FindFirstChild("Handle") then
                    UpdateESP(obj.Handle, "MHG_ESP_FRUIT", obj.Name, Color3.fromRGB(255, 170, 0), getgenv().MHG.ESP_Fruit)
                elseif string.find(obj.Name, "Chest") and obj:IsA("BasePart") then
                    UpdateESP(obj, "MHG_ESP_CHEST", obj.Name, Color3.fromRGB(255, 230, 50), getgenv().MHG.ESP_Chest)
                elseif string.find(obj.Name, "Flower") and obj:IsA("BasePart") then
                    UpdateESP(obj, "MHG_ESP_FLOWER", obj.Name, Color3.fromRGB(255, 100, 220), getgenv().MHG.ESP_Flower)
                end
            end
            if getgenv().MHG.AutoStartDungeon then CommF:InvokeServer("RaidsNpc", "Select", getgenv().MHG.SelectedRaid) end
            if getgenv().MHG.AutoFarmLevel or getgenv().MHG.AutoFarmMaterial or getgenv().MHG.AutoQuestBoss or getgenv().MHG.AutoFarmIsland then
                EquipWeapon(getgenv().MHG.Weapon)
                local targetMobName, needQuest = nil, false
                if getgenv().MHG.AutoFarmLevel then
                    local qName, qId, mobName, qPos = GetQuestData()
                    targetMobName = mobName
                    local questUI = LocalPlayer.PlayerGui:FindFirstChild("Main") and LocalPlayer.PlayerGui.Main:FindFirstChild("Quest")
                    if questUI and not questUI.Visible then
                        needQuest = true
                        TweenTo(qPos, 340)
                        if root and (root.Position - qPos.Position).Magnitude < 15 then CommF:InvokeServer("StartQuest", qName, qId) end
                    end
                elseif getgenv().MHG.AutoFarmMaterial then
                    local matData = MaterialTable[getgenv().MHG.SelectedMaterial]
                    if matData then
                        targetMobName = matData.Mob
                        if root and (root.Position - matData.Pos.Position).Magnitude > 400 then TweenTo(matData.Pos, 340) end
                    end
                elseif getgenv().MHG.AutoQuestBoss then
                    targetMobName = getgenv().MHG.SelectedBoss
                end
                if not needQuest then
                    for _, mob in ipairs(workspace.Enemies:GetChildren()) do
                        local hum, mRoot = mob:FindFirstChildOfClass("Humanoid"), mob:FindFirstChild("HumanoidRootPart")
                        if hum and mRoot and hum.Health > 0 then
                            if targetMobName and not string.find(mob.Name, targetMobName) then continue end
                            TweenTo(mRoot.CFrame * CFrame.new(0, 14, 0), 340)
                            VirtualUser:CaptureController()
                            VirtualUser:ClickButton1(Vector2.new())
                            break
                        end
                    end
                end
            end
                        if getgenv().MHG.AutoKillSeaBeast and workspace:FindFirstChild("SeaBeasts") then
                for _, sb in ipairs(workspace.SeaBeasts:GetChildren()) do
                    local sbRoot = sb:FindFirstChild("HumanoidRootPart")
                    if sbRoot then
                        if getgenv().MHG.UseDragonstormSB then EquipWeapon("Dragonstorm") else EquipWeapon(getgenv().MHG.Weapon) end
                        TweenTo(sbRoot.CFrame * CFrame.new(0, 35, 0), 350)
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton1(Vector2.new())
                        break
                    end
                end
            end
        end)
    end
end)

local oldNamecall
if hookmetamethod then
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local args = {...}
        local method = getnamecallmethod()
        if (getgenv().MHG.Aimbot or getgenv().MHG.AimGun or getgenv().MHG.AutoAimSkill) and method == "FireServer" then
            local target = GetClosestTarget()
            if target and typeof(args[1]) == "Vector3" then
                args[1] = target.Position
                return oldNamecall(self, unpack(args))
            end
        end
        return oldNamecall(self, ...)
    end)
end

                 
