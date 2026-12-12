local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local CommF = Remotes:WaitForChild("CommF_")

local TargetGui = (gethui and gethui()) or CoreGui
if TargetGui:FindFirstChild("MHG_SCR_UI") then
    TargetGui:FindFirstChild("MHG_SCR_UI"):Destroy()
end
if TargetGui:FindFirstChild("MHG_ESP_HOLDER") then
    TargetGui:FindFirstChild("MHG_ESP_HOLDER"):Destroy()
end

-- Alive = false khi đóng UI (nút X) hoặc chạy lại script -> mọi vòng lặp tự dừng
local Alive = true
local Connections = {}
local Cleanups = {}
local function Track(conn) table.insert(Connections, conn) return conn end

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
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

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
PagesFolder.ClipsDescendants = true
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
    local isOpen = false
    local currentOpts = opts or {}
    local btn = Instance.new("TextButton", page)
    btn.Size = UDim2.new(1, -8, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
    btn.Text = "  " .. text .. ": [" .. tostring(currentOpts[idx] or "Không có dữ liệu") .. "] ▼"
    btn.TextColor3 = Color3.fromRGB(235, 235, 240)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.ZIndex = 2
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local listFrame = Instance.new("ScrollingFrame", page)
    listFrame.Size = UDim2.new(1, -8, 0, 0)
    listFrame.BackgroundColor3 = Color3.fromRGB(30, 33, 40)
    listFrame.Visible = false
    listFrame.ClipsDescendants = true
    listFrame.ZIndex = 10
    listFrame.ScrollBarThickness = 2
    listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 6)

    local layout = Instance.new("UIListLayout", listFrame)
    layout.Padding = UDim.new(0, 2)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    local function RefreshOptions(newOpts)
        currentOpts = newOpts or {}
        idx = 1
        for _, child in ipairs(listFrame:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        btn.Text = "  " .. text .. ": [" .. tostring(currentOpts[idx] or "Không có dữ liệu") .. "] ▼"
        for i, opt in ipairs(currentOpts) do
            local optBtn = Instance.new("TextButton", listFrame)
            optBtn.Size = UDim2.new(1, 0, 0, 28)
            optBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
            optBtn.Text = "    " .. tostring(opt)
            optBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            optBtn.Font = Enum.Font.Gotham
            optBtn.TextSize = 13
            optBtn.TextXAlignment = Enum.TextXAlignment.Left
            optBtn.ZIndex = 11
            optBtn.MouseButton1Click:Connect(function()
                idx = i
                btn.Text = "  " .. text .. ": [" .. tostring(currentOpts[idx]) .. "] ▼"
                listFrame.Visible = false
                listFrame.Size = UDim2.new(1, -8, 0, 0)
                isOpen = false
                cb(currentOpts[idx])
            end)
        end
        listFrame.CanvasSize = UDim2.new(0, 0, 0, #currentOpts * 30)
        if isOpen then
            listFrame.Size = UDim2.new(1, -8, 0, math.min(#currentOpts * 30, 180))
        end
    end

    RefreshOptions(currentOpts)
    btn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        if isOpen then
            listFrame.Size = UDim2.new(1, -8, 0, math.min(#currentOpts * 30, 180))
            listFrame.Visible = true
        else
            listFrame.Visible = false
            listFrame.Size = UDim2.new(1, -8, 0, 0)
        end
    end)
    return RefreshOptions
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
    if d < 5 then root.CFrame = cf return end
    if curTween then curTween:Cancel() end
    curTween = TweenService:Create(root, TweenInfo.new(d / (spd or 320), Enum.EasingStyle.Linear), {CFrame = cf})
    curTween:Play()
end

local WeaponTip = {Melee = "Melee", Fruit = "Blox Fruit", Sword = "Sword", Gun = "Gun"}
local function EquipWeapon(wType)
    local char, bp = LocalPlayer.Character, LocalPlayer:FindFirstChild("Backpack")
    if not char or not bp then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local tip = WeaponTip[wType] or wType
    local lowName = string.lower(wType)
    local function matches(t)
        return t:IsA("Tool") and (t.ToolTip == tip or t.ToolTip == wType
            or string.find(string.lower(t.Name), lowName, 1, true) ~= nil)
    end
    -- Đã cầm đúng loại vũ khí thì không equip lại (tránh giật)
    local held = char:FindFirstChildOfClass("Tool")
    if held and matches(held) then return end
    for _, t in ipairs(bp:GetChildren()) do
        if matches(t) then hum:EquipTool(t) break end
    end
end

-- LỌC MỤC TIÊU PVP:
-- 1) Chỉ bỏ qua người có cùng mã Alliance được game hiển thị rõ ràng.
-- 2) Nếu bản thân đang ở đội Marine thì bỏ qua mọi người thuộc Marine.
-- 3) Nếu bản thân ở đội Pirate thì vẫn có thể nhắm cả Pirate lẫn Marine.
-- Không bỏ qua bạn bè Roblox hoặc người cùng Crew nếu họ không cùng Alliance.

local function GetAllianceToken(player)
    if not player then return nil end

    local attributeNames = {"AllianceId", "AllianceID", "Alliance"}
    for _, name in ipairs(attributeNames) do
        local value = player:GetAttribute(name)
        if value ~= nil and tostring(value) ~= "" and tostring(value) ~= "0" then
            return tostring(value)
        end
    end

    local containers = {player, player:FindFirstChild("Data")}
    for _, container in ipairs(containers) do
        if container then
            for _, name in ipairs(attributeNames) do
                local obj = container:FindFirstChild(name)
                if obj and (obj:IsA("StringValue") or obj:IsA("IntValue") or obj:IsA("NumberValue")) then
                    local value = tostring(obj.Value)
                    if value ~= "" and value ~= "0" then
                        return value
                    end
                end
            end
        end
    end
    return nil
end

local function IsSameAlliance(p)
    if not p or p == LocalPlayer then return true end
    local myAlliance = GetAllianceToken(LocalPlayer)
    local theirAlliance = GetAllianceToken(p)
    return myAlliance ~= nil and theirAlliance ~= nil and myAlliance == theirAlliance
end

local function IsMarineTeam(team)
    if not team then return false end
    local teamName = string.lower(team.Name or "")
    return string.find(teamName, "marine", 1, true) ~= nil
end

local function IsProtectedTarget(p)
    if not p or p == LocalPlayer then return true end

    -- Chỉ bỏ qua thành viên cùng Alliance.
    if IsSameAlliance(p) then return true end

    -- Marine không đánh Marine. Pirate có thể đánh cả hai đội.
    if IsMarineTeam(LocalPlayer.Team) and IsMarineTeam(p.Team) then
        return true
    end

    return false
end

local FOVCircle = Instance.new("Frame", ScreenGui)
FOVCircle.Name = "FOV_Circle"
FOVCircle.BackgroundTransparency = 1
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVCircle.Visible = false
FOVCircle.ZIndex = 1
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)
local FOVStroke = Instance.new("UIStroke", FOVCircle)
FOVStroke.Color = Color3.fromRGB(0, 255, 255)
FOVStroke.Thickness = 2
FOVStroke.Transparency = 0.2

local pFarm, pPvP, pTele = CreateTab("Farm"), CreateTab("PvP"), CreateTab("Teleport")
local pBoss, pDung, pRace = CreateTab("Boss"), CreateTab("Dungeon"), CreateTab("RaceV4")
local pSea, pShop, pMisc = CreateTab("SeaEvent"), CreateTab("Shop"), CreateTab("Misc")

-- DỮ LIỆU ĐẢO VÀ NGUYÊN LIỆU
local SeaIslands = {
    ["Sea 1"] = {
        "Pirate Starter", "Marine Starter", "Middle Town", "Jungle", "Pirate Village", 
        "Desert", "Frozen Village", "Marine Fortress", "Colosseum", "Lower Skylands", 
        "Skylands", "Upper Skylands", "Prison", "Magma Village", "Underwater City", 
        "Fountain City", "Jean-Luc Island"
    },
    ["Sea 2"] = {
        "Kingdom of Rose", "Cafe", "Green Zone", "Graveyard", "Snow Mountain",
        "Hot and Cold", "Cursed Ship", "Ice Castle", "Forgotten Island", "Dark Arena",
        "Don Swan Mansion", "Don Swan Room", "Remote Island"
    },
    ["Sea 3"] = {
        "Port Town", "Hydra Island", "Great Tree", "Floating Turtle", "Haunted Castle",
        "Sea of Treats", "Peanut Land", "Ice Cream Land", "Cake Land", "Chocolate Land",
        "Candy Cane Land", "Castle on the Sea", "Mansion", "Tiki Outpost"
    }
}

-- Tọa độ là điểm đáp/điểm neo trên đảo, không phải tọa độ xuất hiện cố định của từng quái.
-- Các điểm Sea 3 và các khu phụ Sea of Treats được đối chiếu với dữ liệu cộng đồng cập nhật.
local SeaCoordinates = {
    -- SEA 1
    ["Pirate Starter"] = CFrame.new(1047, 15, 1506), ["Marine Starter"] = CFrame.new(-2728, 25, 2056),
    ["Middle Town"] = CFrame.new(-688, 15, 1585), ["Jungle"] = CFrame.new(-1614, 37, 146),
    ["Pirate Village"] = CFrame.new(-1173, 45, 3837), ["Desert"] = CFrame.new(944, 21, 4373),
    ["Frozen Village"] = CFrame.new(1298, 87, -1344), ["Marine Fortress"] = CFrame.new(-4810, 21, 4359),
    ["Colosseum"] = CFrame.new(-1535, 7, -3014), ["Lower Skylands"] = CFrame.new(-4814, 718, -2551),
    ["Skylands"] = CFrame.new(-4652, 873, -1754), ["Upper Skylands"] = CFrame.new(-7895, 5547, -380),
    ["Prison"] = CFrame.new(4870, 6, 736), ["Magma Village"] = CFrame.new(-5290, 9, 8349),
    ["Underwater City"] = CFrame.new(61164, 5, 1820), ["Fountain City"] = CFrame.new(5757, 91, 4017),
    ["Jean-Luc Island"] = CFrame.new(-2850, 7, 5355),

    -- SEA 2
    ["Kingdom of Rose"] = CFrame.new(-2247, 73, -1671), ["Cafe"] = CFrame.new(-382, 73, 290),
    ["Green Zone"] = CFrame.new(-2448, 8, -3208), ["Graveyard"] = CFrame.new(-5434, 12, -793),
    ["Snow Mountain"] = CFrame.new(609, 400, -5258), ["Hot and Cold"] = CFrame.new(-6224, 16, -4902),
    ["Cursed Ship"] = CFrame.new(919, 125, 32869), ["Ice Castle"] = CFrame.new(6170, 290, -6734),
    ["Forgotten Island"] = CFrame.new(-3053, 240, -10112), ["Dark Arena"] = CFrame.new(3494, 13, -3259),
    ["Don Swan Mansion"] = CFrame.new(-317, 331, 597), ["Don Swan Room"] = CFrame.new(2285, 15, 905),
    ["Remote Island"] = CFrame.new(4816, 8, 2863),

    -- SEA 3
    ["Port Town"] = CFrame.new(-340, 21, 5524), ["Hydra Island"] = CFrame.new(5294, 1005, 391),
    ["Great Tree"] = CFrame.new(2205, 22, -6766), ["Floating Turtle"] = CFrame.new(-12528, 332, -8658),
    ["Haunted Castle"] = CFrame.new(-9517, 142, 5528),
    -- Sea of Treats là cụm đảo; điểm mặc định đưa tới Peanut Land.
    ["Sea of Treats"] = CFrame.new(-2082, 38, -10190), ["Peanut Land"] = CFrame.new(-2082, 38, -10190),
    ["Ice Cream Land"] = CFrame.new(-843, 66, -10944), ["Cake Land"] = CFrame.new(-1897, 14, -11576),
    ["Chocolate Land"] = CFrame.new(219, 127, -12604), ["Candy Cane Land"] = CFrame.new(-1094, 64, -14519),
    ["Castle on the Sea"] = CFrame.new(-4980, 314, -3018), ["Mansion"] = CFrame.new(-12471, 374, -7551),
    ["Tiki Outpost"] = CFrame.new(-16224, 9, 439)
}

-- Danh sách quái theo Sea. Vị trí được lấy trực tiếp từ HumanoidRootPart
-- của quái đang tồn tại trong máy chủ, không gán tọa độ spawn tĩnh dễ sai.
local MobsBySea = {
    ["Sea 1"] = {
        "Bandit", "Monkey", "Gorilla", "Pirate", "Brute", "Desert Bandit",
        "Desert Officer", "Snow Bandit", "Snowman", "Chief Petty Officer",
        "Sky Bandit", "Dark Master", "Prisoner", "Dangerous Prisoner",
        "Toga Warrior", "Military Soldier", "Military Spy", "Fishman Warrior",
        "Fishman Commando", "God's Guard", "Shanda", "Royal Squad",
        "Royal Soldier", "Galley Pirate", "Galley Captain"
    },
    ["Sea 2"] = {
        "Raider", "Mercenary", "Swan Pirate", "Factory Staff", "Marine Lieutenant",
        "Zombie", "Vampire", "Snow Trooper", "Winter Warrior", "Lab Subordinate",
        "Horned Warrior", "Magma Ninja", "Lava Pirate", "Ship Deckhand",
        "Ship Engineer", "Ship Steward", "Ship Officer"
    },
    ["Sea 3"] = {
        "Pirate Millionaire", "Pistol Billionaire", "Dragon Crew Warrior",
        "Dragon Crew Archer", "Female Islander", "Giant Islander",
        "Marine Commodore", "Marine Rear Admiral", "Fishman Raider",
        "Fishman Captain", "Forest Pirate", "Mythological Pirate",
        "Jungle Pirate", "Musketeer Pirate", "Reborn Skeleton",
        "Living Zombie", "Demonic Soul", "Posessed Mummy", "Peanut Scout",
        "Peanut President", "Ice Cream Chef", "Ice Cream Commander",
        "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker",
        "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief",
        "Candy Rebel", "Candy Pirate", "Isle Outlaw", "Island Boy",
        "Sun-kissed Warrior"
    }
}

local MaterialsBySea = {
    ["Sea 1"] = {"Scrap Metal", "Leather", "Angel Wings"},
    ["Sea 2"] = {"Magma Ore", "Radioactive", "Dragon Scale"},
    ["Sea 3"] = {"Mysterious Ore", "Leather"} 
}

local selSea = "Sea 1"
local selIsl = "Pirate Starter"
getgenv().MHG.SelectedMaterial = "Scrap Metal"

-- ===== HOP SERVER & ANTI ADMIN =====
local function HopServer()
    local ok, data = pcall(function()
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
        return HttpService:JSONDecode(game:HttpGet(url))
    end)
    if ok and type(data) == "table" and data.data then
        local cands = {}
        for _, s in ipairs(data.data) do
            if s.id ~= game.JobId and s.playing and s.maxPlayers and s.playing < s.maxPlayers - 1 then
                cands[#cands + 1] = s.id
            end
        end
        if #cands > 0 then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, cands[math.random(#cands)], LocalPlayer)
            return
        end
    end
    TeleportService:Teleport(game.PlaceId, LocalPlayer) -- dự phòng nếu không lấy được danh sách server
end

local function CheckAdmin(p)
    if not getgenv().MHG.AntiAdmin or p == LocalPlayer then return end
    task.spawn(function()
        local ok, rank = pcall(function() return p:GetRankInGroup(1200769) end)
        if ok and rank and rank >= 100 and getgenv().MHG.AntiAdmin then HopServer() end
    end)
end
local function CheckAllAdmins()
    for _, p in ipairs(Players:GetPlayers()) do CheckAdmin(p) end
end
Track(Players.PlayerAdded:Connect(CheckAdmin))

-- TAB FARM
AddDropdown(pFarm, "Chọn vũ khí Farm", {"Melee", "Fruit", "Sword", "Gun"}, function(v) getgenv().MHG.Weapon = v end)
AddToggle(pFarm, "Farm Level (Tự nhận nhiệm vụ)", false, function(v) getgenv().MHG.AutoFarmLevel = v end)
AddToggle(pFarm, "Farm Islands", false, function(v) getgenv().MHG.AutoFarmIsland = v end)

local UpdateMaterialDropdown = AddDropdown(pFarm, "Nguyên liệu", MaterialsBySea["Sea 1"], function(v) 
    getgenv().MHG.SelectedMaterial = v 
end)

AddToggle(pFarm, "Farm Nguyên Liệu", false, function(v) getgenv().MHG.AutoFarmMaterial = v end)

-- TAB TELEPORT
AddButton(pTele, "Về Sea 1", function() CommF:InvokeServer("TravelMain") end)
AddButton(pTele, "Về Sea 2", function() CommF:InvokeServer("TravelDressrosa") end)
AddButton(pTele, "Về Sea 3", function() CommF:InvokeServer("TravelZou") end)

local IslandDropdownUpdate = AddDropdown(pTele, "Chọn Đảo", SeaIslands["Sea 1"], function(v) 
    selIsl = v 
end)

local MobDropdownUpdate
local selectedMobName = MobsBySea["Sea 1"][1]

AddDropdown(pTele, "Chọn Sea", {"Sea 1", "Sea 2", "Sea 3"}, function(v)
    selSea = v
    selIsl = SeaIslands[v][1]
    if IslandDropdownUpdate then IslandDropdownUpdate(SeaIslands[v]) end
    if MobDropdownUpdate then
        MobDropdownUpdate(MobsBySea[v])
        selectedMobName = MobsBySea[v][1]
    end
    if UpdateMaterialDropdown then
        UpdateMaterialDropdown(MaterialsBySea[v])
        getgenv().MHG.SelectedMaterial = MaterialsBySea[v][1]
    end
end)

MobDropdownUpdate = AddDropdown(pTele, "Chọn quái (tọa độ trực tiếp)", MobsBySea["Sea 1"], function(v)
    selectedMobName = v
end)

AddButton(pTele, "Tới quái đã chọn / in tọa độ XYZ", function()
    local enemies = workspace:FindFirstChild("Enemies")
    local target, nearest = nil, math.huge
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if enemies then
        for _, mob in ipairs(enemies:GetChildren()) do
            local hum = mob:FindFirstChildOfClass("Humanoid")
            local mobRoot = mob:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and mobRoot
                and string.find(string.lower(mob.Name), string.lower(selectedMobName), 1, true) then
                local dist = root and (root.Position - mobRoot.Position).Magnitude or 0
                if dist < nearest then
                    nearest = dist
                    target = mob
                end
            end
        end
    end
    if target and target:FindFirstChild("HumanoidRootPart") then
        local pos = target.HumanoidRootPart.Position
        print(string.format("[MHG] %s | %s | X=%.2f, Y=%.2f, Z=%.2f",
            selSea, target.Name, pos.X, pos.Y, pos.Z))
        TweenTo(target.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0), 350)
    else
        warn("[MHG] Không tìm thấy quái " .. tostring(selectedMobName)
            .. " đang xuất hiện trong Sea hiện tại. Hãy thử lại khi quái đã spawn.")
    end
end)

AddButton(pTele, "Bay tới đảo đã chọn", function()
    if SeaCoordinates[selIsl] then TweenTo(SeaCoordinates[selIsl], 350) end
end)

-- TAB PVP
AddToggle(pPvP, "Aimbot (Bỏ qua Alliance; Marine không đánh Marine)", false, function(v) getgenv().MHG.Aimbot = v end)
AddSlider(pPvP, "FOV Aim", 30, 500, 120, function(v) getgenv().MHG.FOV_Aim = v end)
AddToggle(pPvP, "Aim Gun", false, function(v) getgenv().MHG.AimGun = v end)
AddToggle(pPvP, "Aim Buddy (nhắm thêm quái/NPC gần nhất)", false, function(v) getgenv().MHG.AimBuddy = v end)
AddToggle(pPvP, "Auto Aim Skill", false, function(v) getgenv().MHG.AutoAimSkill = v end)
AddToggle(pPvP, "ESP HP", false, function(v) getgenv().MHG.ESP_HP = v end)
AddToggle(pPvP, "ESP Flower", false, function(v) getgenv().MHG.ESP_Flower = v end)
AddToggle(pPvP, "ESP Chest", false, function(v) getgenv().MHG.ESP_Chest = v end)
AddToggle(pPvP, "ESP Fruit", false, function(v) getgenv().MHG.ESP_Fruit = v end)
AddToggle(pPvP, "ESP NPC (NPC trong map)", false, function(v) getgenv().MHG.ESP_MysteryNPC = v end)

-- TAB BOSS
AddDropdown(pBoss, "Tùy chọn Boss", {"rip_indra", "Dough King", "Cake Queen", "Don Swan", "Gorilla King"}, function(v) getgenv().MHG.SelectedBoss = v end)
AddToggle(pBoss, "Auto Quest & Đánh Boss", false, function(v) getgenv().MHG.AutoQuestBoss = v end)
AddDropdown(pBoss, "Loại Raid", {"Flame", "Ice", "Quake", "Light", "Dark", "Buddha", "Dough", "Law"}, function(v) getgenv().MHG.SelectedRaid = v end)
AddButton(pBoss, "Bắt đầu Raid", function()
    if getgenv().MHG.SelectedRaid == "Law" then CommF:InvokeServer("BlackbeardReward", "Microchip", "2")
    else CommF:InvokeServer("RaidsNpc", "Select", getgenv().MHG.SelectedRaid) end
end)

-- TAB DUNGEON
AddDropdown(pDung, "Vũ khí Dungeon", {"Melee", "Fruit", "Sword", "Gun"}, function(v) getgenv().MHG.DungeonWeapon = v end)
AddToggle(pDung, "Auto Start Dungeon", false, function(v) getgenv().MHG.AutoStartDungeon = v end)
AddToggle(pDung, "Auto Pick Item", false, function(v) getgenv().MHG.AutoPickItem = v end)
AddButton(pDung, "Tới Dungeon", function() TweenTo(CFrame.new(-5218, 39, -6520), 350) end)

-- TAB RACE V4
AddToggle(pRace, "Auto tìm đảo ẩn", false, function(v) getgenv().MHG.AutoMirage = v end)
AddToggle(pRace, "Auto Trial V4", false, function(v) getgenv().MHG.AutoTrialV4 = v end)
AddButton(pRace, "Tới đảo Trial", function() TweenTo(CFrame.new(6043, 294, -6799), 350) end)

-- TAB SEA EVENT
AddToggle(pSea, "Auto kill quái biển", false, function(v) getgenv().MHG.AutoKillSeaBeast = v end)
AddToggle(pSea, "Dùng Dragonstorm", false, function(v) getgenv().MHG.UseDragonstormSB = v end)

-- TAB SHOP
AddDropdown(pShop, "Bán Kiếm", {"Katana", "Cutlass", "Dual Katana", "Bisento", "Soul Cane"}, function(v) CommF:InvokeServer("BuyItem", v) end)
AddDropdown(pShop, "Bán Melee", {"BlackLeg", "Electro", "FishmanKarate", "DragonClaw", "Superhuman", "Godhuman"}, function(v) CommF:InvokeServer("Buy" .. v) end)
AddDropdown(pShop, "Bán Gun", {"Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Kabucha"}, function(v) CommF:InvokeServer("BuyItem", v) end)
AddDropdown(pShop, "Bán Devil Fruit", {"Rocket-Rocket", "Spin-Spin", "Chop-Chop", "Bomb-Bomb", "Buddha-Buddha", "Kitsune-Kitsune"}, function(v) CommF:InvokeServer("PurchaseRawFruit", v, false) end)

-- TAB MISC
AddToggle(pMisc, "Remove sương mù", false, function(v) getgenv().MHG.RemoveFog = v end)
AddToggle(pMisc, "No Stun", false, function(v) getgenv().MHG.NoStun = v end)
AddToggle(pMisc, "No Clip", false, function(v) getgenv().MHG.NoClip = v end)
AddToggle(pMisc, "Đi trên nước", false, function(v) getgenv().MHG.WalkOnWater = v end)
AddToggle(pMisc, "Anti Admin (tự đổi server)", false, function(v)
    getgenv().MHG.AntiAdmin = v
    if v then CheckAllAdmins() end
end)
AddSlider(pMisc, "Tốc chạy", 16, 350, 16, function(v) getgenv().MHG.WalkSpeed = v end)
AddButton(pMisc, "Hop Server", HopServer)
AddDropdown(pMisc, "Ngôn ngữ", {"VI", "EN", "CN"}, function(l)
    getgenv().MHG.Lang = l
    for k, b in pairs(Tabs) do b.Text = Locales[l][k] end
end)

Pages["Farm"].Visible = true
Tabs["Farm"].BackgroundColor3 = Color3.fromRGB(0, 140, 210)

LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- LOGIC FARM
-- GetQuestData trả về vị trí NPC nhận nhiệm vụ; không phải tọa độ spawn của quái.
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
    ["Scrap Metal"]  = {Mob = "Pirate", Pos = CFrame.new(-1141, 15, 3831)},
    ["Leather"]      = {Mob = "Brute", Pos = CFrame.new(-1141, 15, 3831)},
    ["Angel Wings"]  = {Mob = "God's Guard", Pos = CFrame.new(-4721, 845, -1949)},
    ["Magma Ore"]    = {Mob = "Military Soldier", Pos = CFrame.new(-5313, 20, 8515)},
    ["Radioactive"]  = {Mob = "Factory Staff", Pos = CFrame.new(-500, 75, -500)},
    ["Dragon Scale"] = {Mob = "Dragon Crew Warrior", Pos = CFrame.new(5824, 52, -1101)},
    ["Mysterious Ore"] = {Mob = "Forest Pirate", Pos = CFrame.new(-13234, 331, -7625)}
}

-- ===================== TIỆN ÍCH CHUNG =====================
local function GetChar()
    local c = LocalPlayer.Character
    return c, c and c:FindFirstChild("HumanoidRootPart"), c and c:FindFirstChildOfClass("Humanoid")
end

local function Click()
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton1(Vector2.new(960, 540))
    end)
end

local function FindNearestEnemy(root, matcher, maxDist)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies or not root then return nil end
    local best, bestDist = nil, maxDist or math.huge
    for _, mob in ipairs(enemies:GetChildren()) do
        local h = mob:FindFirstChildOfClass("Humanoid")
        local r = mob:FindFirstChild("HumanoidRootPart")
        if h and r and h.Health > 0 and (not matcher or matcher(mob)) then
            local d = (root.Position - r.Position).Magnitude
            if d < bestDist then best, bestDist = mob, d end
        end
    end
    return best, bestDist
end

local function AttackMob(root, mob, char)
    local mRoot = mob:FindFirstChild("HumanoidRootPart")
    if not mRoot then return end
    if (root.Position - mRoot.Position).Magnitude > 20 then
        TweenTo(mRoot.CFrame * CFrame.new(0, 5, 0), 500)
    elseif char and char:FindFirstChildOfClass("Tool") then
        Click()
    end
end

local function NameHas(obj, text)
    return string.find(string.lower(obj.Name), string.lower(text), 1, true) ~= nil
end

local function FindMirage()
    local map = workspace:FindFirstChild("Map")
    local direct = (map and map:FindFirstChild("MysticIsland"))
        or workspace:FindFirstChild("MysticIsland") or workspace:FindFirstChild("Mirage Island")
    if direct then return direct end
    for _, obj in ipairs(workspace:GetChildren()) do
        if NameHas(obj, "mirage") or NameHas(obj, "mysticisland") then return obj end
    end
end

-- ===================== ESP (viết lại) =====================
-- BillboardGui đặt trong thư mục riêng, gắn bằng Adornee; chỉ quét map 1 lần (lazy)
-- rồi theo dõi DescendantAdded nên không bị lag như quét GetDescendants mỗi 0.25s.
do
    local Holder = Instance.new("Folder")
    Holder.Name = "MHG_ESP_HOLDER"
    Holder.Parent = TargetGui
    table.insert(Cleanups, function() Holder:Destroy() end)

    local Cache = {}
    local function Entry(kind, key, adornee, yoff)
        local bucket = Cache[kind]
        if not bucket then bucket = {} Cache[kind] = bucket end
        local e = bucket[key]
        if not e or not e.gui.Parent then
            local gui = Instance.new("BillboardGui")
            gui.Name = "MHG_ESP_" .. kind
            gui.Size = UDim2.new(0, 170, 0, 30)
            gui.AlwaysOnTop = true
            gui.StudsOffset = Vector3.new(0, yoff or 2.5, 0)
            local lbl = Instance.new("TextLabel", gui)
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 13
            lbl.TextStrokeTransparency = 0.3
            gui.Parent = Holder
            e = {gui = gui, lbl = lbl}
            bucket[key] = e
        end
        e.gui.Adornee = adornee
        return e
    end
    local function Show(kind, key, adornee, text, color, root, yoff)
        local e = Entry(kind, key, adornee, yoff)
        local dist = root and math.floor((root.Position - adornee.Position).Magnitude) or 0
        e.lbl.Text = text .. " [" .. dist .. "m]"
        e.lbl.TextColor3 = color
    end
    local function Sweep(kind, alive)
        local bucket = Cache[kind]
        if not bucket then return end
        for key, e in pairs(bucket) do
            if not alive or not alive[key] then e.gui:Destroy() bucket[key] = nil end
        end
    end
    local function PartOf(obj)
        if obj:IsA("BasePart") then return obj end
        if obj:IsA("Tool") then return obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true) end
        if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true) end
    end

    -- Chỉ mục Chest / Flower
    local Sets = {chest = {}, flower = {}}
    local function Classify(name)
        local n = string.lower(name)
        if string.find(n, "flower", 1, true) then return "flower" end
        if string.find(n, "chest", 1, true) then return "chest" end
    end
    local function InCharacter(obj)
        local a = obj.Parent
        while a and a ~= workspace do
            if a:FindFirstChildOfClass("Humanoid") then return true end
            a = a.Parent
        end
        return false
    end
    local function Consider(obj)
        if not (obj:IsA("Model") or obj:IsA("BasePart")) then return end
        local kind = Classify(obj.Name)
        if not kind then return end
        local par = obj.Parent
        if par and par ~= workspace and par:IsA("Model") and Classify(par.Name) == kind then return end
        if InCharacter(obj) then return end
        Sets[kind][obj] = true
    end
    local IndexBuilt = false
    local function BuildIndex()
        if IndexBuilt then return end
        IndexBuilt = true
        for _, o in ipairs(CollectionService:GetTagged("_ChestTagged")) do Sets.chest[o] = true end
        Track(CollectionService:GetInstanceAddedSignal("_ChestTagged"):Connect(function(o) Sets.chest[o] = true end))
        Track(workspace.DescendantAdded:Connect(Consider))
        task.spawn(function()
            local n = 0
            for _, o in ipairs(workspace:GetDescendants()) do
                if not Alive then return end
                Consider(o)
                n = n + 1
                if n % 4000 == 0 then task.wait() end
            end
        end)
    end

    local function ChestStyle(name)
        local n = string.lower(name)
        if string.find(n, "3", 1, true) then return "Chest (Diamond)", Color3.fromRGB(80, 235, 255) end
        if string.find(n, "2", 1, true) then return "Chest (Gold)", Color3.fromRGB(255, 220, 60) end
        if string.find(n, "1", 1, true) then return "Chest (Silver)", Color3.fromRGB(225, 225, 235) end
        return "Chest", Color3.fromRGB(255, 230, 50)
    end

    local function ShowSet(kind, enabled, root, labelFn)
        if not enabled then Sweep(kind, nil) return end
        local alive = {}
        for obj in pairs(Sets[kind == "CHEST" and "chest" or "flower"]) do
            if obj.Parent and obj:IsDescendantOf(workspace) then
                local part = PartOf(obj)
                if part then
                    alive[obj] = true
                    local text, color = labelFn(obj)
                    Show(kind, obj, part, text, color, root)
                end
            else
                Sets[kind == "CHEST" and "chest" or "flower"][obj] = nil
            end
        end
        Sweep(kind, alive)
    end

    task.spawn(function()
        while Alive and task.wait(0.4) do
            pcall(function()
                local M = getgenv().MHG
                local _, root = GetChar()

                if M.ESP_Chest or M.ESP_Flower then BuildIndex() end

                ShowSet("CHEST", M.ESP_Chest, root, function(o) return ChestStyle(o.Name) end)
                ShowSet("FLOWER", M.ESP_Flower, root, function(o)
                    local n = string.lower(o.Name)
                    if string.find(n, "2", 1, true) then return "Flower (Đỏ)", Color3.fromRGB(255, 90, 90) end
                    if string.find(n, "1", 1, true) then return "Flower (Xanh)", Color3.fromRGB(90, 160, 255) end
                    return "Flower", Color3.fromRGB(255, 100, 220)
                end)

                -- Trái ác quỷ rơi ngoài map
                if M.ESP_Fruit then
                    local alive = {}
                    for _, obj in ipairs(workspace:GetChildren()) do
                        if (obj:IsA("Tool") or obj:IsA("Model") or obj:IsA("BasePart")) and NameHas(obj, "fruit") then
                            local part = PartOf(obj)
                            if part then
                                alive[obj] = true
                                Show("FRUIT", obj, part, obj.Name, Color3.fromRGB(255, 170, 0), root)
                            end
                        end
                    end
                    Sweep("FRUIT", alive)
                else
                    Sweep("FRUIT", nil)
                end

                -- NPC trong map
                if M.ESP_MysteryNPC then
                    local alive = {}
                    local npcs = workspace:FindFirstChild("NPCs")
                    if npcs then
                        for _, npc in ipairs(npcs:GetChildren()) do
                            local part = npc:FindFirstChild("HumanoidRootPart") or PartOf(npc)
                            if part then
                                alive[npc] = true
                                local special = NameHas(npc, "myster") or NameHas(npc, "advanced")
                                    or NameHas(npc, "gear") or NameHas(npc, "dealer")
                                Show("NPC", npc, part, npc.Name,
                                    special and Color3.fromRGB(255, 80, 255) or Color3.fromRGB(170, 200, 255), root)
                            end
                        end
                    end
                    Sweep("NPC", alive)
                else
                    Sweep("NPC", nil)
                end

                -- HP người chơi
                if M.ESP_HP then
                    local alive = {}
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                            local humP = p.Character:FindFirstChildOfClass("Humanoid")
                            local col = IsProtectedTarget(p) and Color3.fromRGB(80, 220, 120) or Color3.fromRGB(255, 75, 75)
                            alive[p] = true
                            Show("HP", p, p.Character.Head,
                                p.Name .. " (" .. math.floor(humP and humP.Health or 0) .. " HP)", col, root)
                        end
                    end
                    Sweep("HP", alive)
                else
                    Sweep("HP", nil)
                end
            end)
        end
    end)
end

-- ===================== MISC: SƯƠNG MÙ / NOCLIP / NOSTUN / TỐC CHẠY / ĐI TRÊN NƯỚC =====================
do
    -- Xóa sương mù: chạy ở RenderStep ưu tiên cuối cùng để game không ghi đè lại được
    local FogOrig
    local function RestoreFog()
        if not FogOrig then return end
        pcall(function()
            Lighting.FogEnd = FogOrig.FogEnd
            Lighting.FogStart = FogOrig.FogStart
            for a, v in pairs(FogOrig.Atm) do
                if a.Parent then a.Density, a.Offset, a.Haze, a.Glare = v.Density, v.Offset, v.Haze, v.Glare end
            end
        end)
        FogOrig = nil
    end
    table.insert(Cleanups, function()
        RestoreFog()
        pcall(function() RunService:UnbindFromRenderStep("MHG_Fog") end)
    end)
    pcall(function() RunService:UnbindFromRenderStep("MHG_Fog") end)
    RunService:BindToRenderStep("MHG_Fog", Enum.RenderPriority.Last.Value + 1, function()
        if getgenv().MHG.RemoveFog then
            if not FogOrig then
                FogOrig = {FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart, Atm = {}}
                for _, a in ipairs(Lighting:GetChildren()) do
                    if a:IsA("Atmosphere") then
                        FogOrig.Atm[a] = {Density = a.Density, Offset = a.Offset, Haze = a.Haze, Glare = a.Glare}
                    end
                end
            end
            Lighting.FogStart = 9e8
            Lighting.FogEnd = 9e9
            for _, a in ipairs(Lighting:GetChildren()) do
                if a:IsA("Atmosphere") then
                    if not FogOrig.Atm[a] then
                        FogOrig.Atm[a] = {Density = a.Density, Offset = a.Offset, Haze = a.Haze, Glare = a.Glare}
                    end
                    a.Density, a.Offset, a.Haze, a.Glare = 0, 0, 0, 0
                end
            end
        elseif FogOrig then
            RestoreFog()
        end
    end)

    -- NoClip
    Track(RunService.Stepped:Connect(function()
        if not getgenv().MHG.NoClip then return end
        local char = LocalPlayer.Character
        if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end))

    -- Platform đi trên nước (Part vô hình, chỉ tồn tại ở client, đi theo chân người chơi)
    local platform
    local surfaceY
    local function DropPlatform()
        if platform then platform:Destroy() platform = nil end
    end
    table.insert(Cleanups, DropPlatform)
    local function GetPlatform()
        if platform and platform.Parent then return platform end
        platform = Instance.new("Part")
        platform.Name = "MHG_WaterWalk"
        platform.Anchored = true
        platform.CanCollide = true
        platform.CanTouch = false
        platform.CastShadow = false
        platform.Transparency = 1
        platform.Size = Vector3.new(40, 1, 40)
        platform.Parent = workspace
        return platform
    end
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    rayParams.IgnoreWater = false

    local speedApplied = false
    Track(RunService.Heartbeat:Connect(function()
        local M = getgenv().MHG
        local char, root, hum = GetChar()
        if not (char and root and hum) then return end

        -- Tốc chạy
        if M.WalkSpeed > 16 then
            if hum.WalkSpeed ~= M.WalkSpeed then hum.WalkSpeed = M.WalkSpeed end
            speedApplied = true
        elseif speedApplied then
            hum.WalkSpeed = 16
            speedApplied = false
        end

        -- No Stun
        if M.NoStun then
            for _, name in ipairs({"Stun", "Busy", "Freeze", "Ragdoll"}) do
                local v = char:FindFirstChild(name)
                if v then
                    if v:IsA("NumberValue") or v:IsA("IntValue") then
                        if v.Value ~= 0 then v.Value = 0 end
                    elseif v:IsA("BoolValue") then
                        if v.Value then v.Value = false end
                    end
                end
            end
            if hum.PlatformStand then hum.PlatformStand = false end
        end

        -- Đi trên nước
        if M.WalkOnWater then
            if hum.SeatPart then
                -- đang ngồi trên thuyền: ẩn platform để không va chạm với thân thuyền
                if platform then platform.CanCollide = false end
                return
            end
            local plat = GetPlatform()
            rayParams.FilterDescendantsInstances = {char, plat}

            -- 1) Dò mặt nước bằng raycast xuống (Terrain Water hoặc plane nước)
            local res = workspace:Raycast(root.Position, Vector3.new(0, -40, 0), rayParams)
            if res and (res.Material == Enum.Material.Water or NameHas(res.Instance, "water")) then
                surfaceY = res.Position.Y
            end
            -- 2) Đang bơi/chạm nước mà chưa dò được -> lấy độ cao hiện tại làm mặt nước
            local swimming = hum:GetState() == Enum.HumanoidStateType.Swimming
                or hum.FloorMaterial == Enum.Material.Water
            if swimming then
                surfaceY = root.Position.Y - 2.5
            end

            if surfaceY and math.abs(root.Position.Y - surfaceY) < 20 then
                plat.CanCollide = true
                plat.CFrame = CFrame.new(root.Position.X, surfaceY - 0.5, root.Position.Z)
                if swimming then
                    -- đẩy nhân vật nhẹ lên khỏi nước để đứng lên platform
                    root.CFrame = root.CFrame + Vector3.new(0, 3, 0)
                end
            else
                plat.CanCollide = false
            end
        elseif platform then
            DropPlatform()
        end
    end))
end

-- ===================== AIMBOT =====================
local function GetClosestTarget()
    local M = getgenv().MHG
    local target, shortest = nil, M.FOV_Aim
    local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 and not IsProtectedTarget(p) then
                local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if mag < shortest then shortest = mag target = hrp end
                end
            end
        end
    end
    -- Aim Buddy: không có người chơi trong FOV thì nhắm quái/NPC gần tâm màn hình nhất
    if not target and M.AimBuddy then
        local enemies = workspace:FindFirstChild("Enemies")
        if enemies then
            for _, mob in ipairs(enemies:GetChildren()) do
                local hrp = mob:FindFirstChild("HumanoidRootPart")
                local hum = mob:FindFirstChildOfClass("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                        if mag < shortest then shortest = mag target = hrp end
                    end
                end
            end
        end
    end
    return target
end

-- ===================== VÒNG LẶP CHÍNH =====================
local lastDungeon = 0
task.spawn(function()
    while Alive and task.wait(0.25) do
        pcall(function()
            local M = getgenv().MHG
            local char, root = GetChar()
            if not root then return end

            if M.AutoPickItem then
                for _, item in ipairs(workspace:GetChildren()) do
                    if item:IsA("Tool") and item:FindFirstChild("Handle") then
                        item.Handle.CFrame = root.CFrame
                    end
                end
            end

            -- FARM
            if M.AutoFarmLevel or M.AutoFarmMaterial or M.AutoQuestBoss or M.AutoFarmIsland then
                EquipWeapon(M.Weapon)
                local targetName, needQuest = nil, false

                if M.AutoFarmLevel then
                    local qName, qId, mobName, qPos = GetQuestData()
                    targetName = mobName
                    local mainGui = LocalPlayer.PlayerGui:FindFirstChild("Main")
                    local questUI = mainGui and mainGui:FindFirstChild("Quest")
                    if questUI and not questUI.Visible then
                        needQuest = true
                        TweenTo(qPos, 340)
                        if (root.Position - qPos.Position).Magnitude < 20 then
                            CommF:InvokeServer("StartQuest", qName, qId)
                        end
                    end
                elseif M.AutoFarmMaterial then
                    local matData = MaterialTable[M.SelectedMaterial]
                    if matData then
                        targetName = matData.Mob
                        if (root.Position - matData.Pos.Position).Magnitude > 400 then
                            TweenTo(matData.Pos, 340)
                        end
                    end
                elseif M.AutoQuestBoss then
                    targetName = M.SelectedBoss
                end

                if (M.AutoFarmLevel or M.AutoFarmMaterial or M.AutoQuestBoss) then
                    if not needQuest and targetName then
                        local mob = FindNearestEnemy(root, function(m) return NameHas(m, targetName) end)
                        if mob then AttackMob(root, mob, char) end
                    end
                elseif M.AutoFarmIsland then
                    -- Farm Islands: bay tới đảo đang chọn ở tab Teleport rồi đánh quái quanh đảo
                    local anchor = SeaCoordinates[selIsl]
                    if anchor then
                        if (root.Position - anchor.Position).Magnitude > 350 then
                            TweenTo(anchor, 340)
                        else
                            local mob = FindNearestEnemy(root, function(m)
                                local r = m:FindFirstChild("HumanoidRootPart")
                                return r and (r.Position - anchor.Position).Magnitude < 400
                            end)
                            if mob then AttackMob(root, mob, char) end
                        end
                    end
                end
            end

            -- DUNGEON
            if M.AutoStartDungeon then
                if tick() - lastDungeon > 3 then
                    lastDungeon = tick()
                    pcall(function() CommF:InvokeServer("Dungeon", "Start") end)
                end
                EquipWeapon(M.DungeonWeapon)
                local mob = FindNearestEnemy(root, nil, 1500)
                if mob then AttackMob(root, mob, char) end
            end

            -- SEA EVENT
            if M.AutoKillSeaBeast then
                local seaBeasts = workspace:FindFirstChild("SeaBeasts") or workspace:FindFirstChild("Sea_Beasts")
                if seaBeasts then
                    for _, sb in ipairs(seaBeasts:GetChildren()) do
                        local sbRoot = sb:FindFirstChild("HumanoidRootPart")
                        local sbHum = sb:FindFirstChildOfClass("Humanoid")
                        if sbRoot and sbHum and sbHum.Health > 0 then
                            if M.UseDragonstormSB then EquipWeapon("Dragonstorm") else EquipWeapon(M.Weapon) end
                            if (root.Position - sbRoot.Position).Magnitude > 60 then
                                TweenTo(sbRoot.CFrame * CFrame.new(0, 30, 0), 350)
                            elseif char and char:FindFirstChildOfClass("Tool") then
                                Click()
                            end
                            break
                        end
                    end
                end
            end

            -- RACE V4
            if M.AutoTrialV4 then
                local npcs = workspace:FindFirstChild("NPCs")
                if npcs then
                    for _, npc in ipairs(npcs:GetChildren()) do
                        if string.find(npc.Name, "Trial") or string.find(npc.Name, "Race") then
                            local hrp = npc:FindFirstChild("HumanoidRootPart")
                            if hrp and (root.Position - hrp.Position).Magnitude < 30 then
                                pcall(function() CommF:InvokeServer("RaceV4", "StartTrial") end)
                            end
                        end
                    end
                end
            end
            if M.AutoMirage then
                local isl = FindMirage()
                if isl then
                    local ok, pivot = pcall(function() return isl:GetPivot() end)
                    if ok and pivot then TweenTo(pivot * CFrame.new(0, 150, 0), 350) end
                end
            end

            if M.Aimbot or M.AimGun or M.AutoAimSkill then
                FOVCircle.Visible = true
                FOVCircle.Size = UDim2.new(0, M.FOV_Aim * 2, 0, M.FOV_Aim * 2)
            else
                FOVCircle.Visible = false
            end
        end)
    end
end)

-- Aimbot Hook
local oldNamecall
if hookmetamethod then
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        local M = getgenv().MHG
        if Alive and (M.Aimbot or M.AimGun or M.AutoAimSkill)
            and (method == "FireServer" or method == "InvokeServer")
            and not (checkcaller and checkcaller()) then
            if typeof(self) == "Instance" and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction")) then
                local args = {...}
                local ok, target = pcall(GetClosestTarget)
                if ok and target then
                    for i, v in ipairs(args) do
                        if typeof(v) == "Vector3" then
                            args[i] = target.Position
                            return oldNamecall(self, unpack(args))
                        elseif typeof(v) == "CFrame" then
                            args[i] = CFrame.new(Camera.CFrame.Position, target.Position)
                            return oldNamecall(self, unpack(args))
                        end
                    end
                end
            end
        end
        return oldNamecall(self, ...)
    end)
end

-- ===================== DỌN DẸP KHI ĐÓNG UI =====================
ScreenGui.Destroying:Connect(function()
    Alive = false
    for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
    for _, fn in ipairs(Cleanups) do pcall(fn) end
    if curTween then pcall(function() curTween:Cancel() end) end
end)
