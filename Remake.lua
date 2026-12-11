-- ==========================================
-- MENU MINHHUYSCR 明辉 - ROBLOX LUA SCRIPT
-- ==========================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Xóa GUI cũ nếu có
if CoreGui:FindFirstChild("MinhHuySCR_Menu") then
    CoreGui.MinhHuySCR_Menu:Destroy()
end

-- ==========================================
-- TẠO GUI CHÍNH
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MinhHuySCR_Menu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 600, 0, 450)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -225)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(58, 74, 107)
UIStroke.Thickness = 1
UIStroke.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 38)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 47, 82)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

-- (Giả lập bo góc dưới title)
local TitleBottomFix = Instance.new("Frame")
TitleBottomFix.Size = UDim2.new(1, 0, 0, 10)
TitleBottomFix.Position = UDim2.new(0, 0, 1, -10)
TitleBottomFix.BackgroundColor3 = Color3.fromRGB(30, 47, 82)
TitleBottomFix.BorderSizePixel = 0
TitleBottomFix.Parent = TitleBar

-- Title Text
local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -100, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "MinhHuySCR 明辉"
TitleText.TextColor3 = Color3.fromRGB(143, 195, 255)
TitleText.TextSize = 16
TitleText.Font = Enum.Font.GothamBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

-- Nút Thu Gọn (-)
local BtnMin = Instance.new("TextButton")
BtnMin.Size = UDim2.new(0, 26, 0, 24)
BtnMin.Position = UDim2.new(1, -90, 0, 7)
BtnMin.BackgroundColor3 = Color3.fromRGB(40, 60, 100)
BtnMin.Text = "−"
BtnMin.TextColor3 = Color3.fromRGB(188, 210, 255)
BtnMin.TextSize = 16
BtnMin.Font = Enum.Font.GothamBold
BtnMin.Parent = TitleBar
local BtnMinCorner = Instance.new("UICorner")
BtnMinCorner.CornerRadius = UDim.new(0, 5)
BtnMinCorner.Parent = BtnMin

-- Nút Phóng To ([])
local BtnMax = Instance.new("TextButton")
BtnMax.Size = UDim2.new(0, 26, 0, 24)
BtnMax.Position = UDim2.new(1, -60, 0, 7)
BtnMax.BackgroundColor3 = Color3.fromRGB(40, 60, 100)
BtnMax.Text = "［］"
BtnMax.TextColor3 = Color3.fromRGB(188, 210, 255)
BtnMax.TextSize = 12
BtnMax.Font = Enum.Font.GothamBold
BtnMax.Parent = TitleBar
local BtnMaxCorner = Instance.new("UICorner")
BtnMaxCorner.CornerRadius = UDim.new(0, 5)
BtnMaxCorner.Parent = BtnMax

-- Nút Tắt (X)
local BtnClose = Instance.new("TextButton")
BtnClose.Size = UDim2.new(0, 26, 0, 24)
BtnClose.Position = UDim2.new(1, -30, 0, 7)
BtnClose.BackgroundColor3 = Color3.fromRGB(40, 60, 100)
BtnClose.Text = "✕"
BtnClose.TextColor3 = Color3.fromRGB(188, 210, 255)
BtnClose.TextSize = 14
BtnClose.Font = Enum.Font.GothamBold
BtnClose.Parent = TitleBar
local BtnCloseCorner = Instance.new("UICorner")
BtnCloseCorner.CornerRadius = UDim.new(0, 5)
BtnCloseCorner.Parent = BtnClose

-- Sidebar (Thanh bên trái)
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 140, 1, -38)
Sidebar.Position = UDim2.new(0, 0, 0, 38)
Sidebar.BackgroundColor3 = Color3.fromRGB(13, 19, 32)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Padding = UDim.new(0, 5)
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingTop = UDim.new(0, 10)
SidebarPadding.PaddingLeft = UDim.new(0, 6)
SidebarPadding.PaddingRight = UDim.new(0, 6)
SidebarPadding.Parent = Sidebar

-- Content Area
local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.new(1, -140, 1, -38)
ContentArea.Position = UDim2.new(0, 140, 0, 38)
ContentArea.BackgroundColor3 = Color3.fromRGB(15, 20, 32)
ContentArea.BackgroundTransparency = 0.5
ContentArea.BorderSizePixel = 0
ContentArea.Parent = MainFrame

-- ScrollFrame cho Content
local ContentScroll = Instance.new("ScrollingFrame")
ContentScroll.Size = UDim2.new(1, -20, 1, -20)
ContentScroll.Position = UDim2.new(0, 10, 0, 10)
ContentScroll.BackgroundTransparency = 1
ContentScroll.BorderSizePixel = 0
ContentScroll.ScrollBarThickness = 6
ContentScroll.ScrollBarImageColor3 = Color3.fromRGB(46, 67, 112)
ContentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentScroll.Parent = ContentArea

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Padding = UDim.new(0, 5)
ContentLayout.Parent = ContentScroll

-- ==========================================
-- HÀM TẠO COMPONENT
-- ==========================================

-- Hàm tạo Tab
local currentTab = nil
local function CreateTab(name, emoji)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(1, 0, 0, 32)
    TabBtn.BackgroundColor3 = Color3.fromRGB(20, 30, 50)
    TabBtn.Text = emoji .. " " .. name
    TabBtn.TextColor3 = Color3.fromRGB(147, 169, 207)
    TabBtn.TextSize = 12
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.TextXAlignment = Enum.TextXAlignment.Left
    TabBtn.Parent = Sidebar
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = TabBtn

    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 10)
    padding.Parent = TabBtn

    -- Container chứa nội dung của tab
    local TabContent = Instance.new("Frame")
    TabContent.Name = "TabContent_" .. name
    TabContent.Size = UDim2.new(1, 0, 0, 0)
    TabContent.BackgroundTransparency = 1
    TabContent.Visible = false
    TabContent.Parent = ContentScroll
    local tabLayout = Instance.new("UIListLayout")
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabLayout.Padding = UDim.new(0, 8)
    tabLayout.Parent = TabContent
    local tabPadding = Instance.new("UIPadding")
    tabPadding.PaddingTop = UDim.new(0, 5)
    tabPadding.Parent = TabContent
    tabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        TabContent.Size = UDim2.new(1, 0, 0, tabLayout.AbsoluteContentSize.Y + 10)
    end)

    TabBtn.MouseButton1Click:Connect(function()
        -- Reset tất cả tab
        for _, child in pairs(Sidebar:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Color3.fromRGB(20, 30, 50)
                child.TextColor3 = Color3.fromRGB(147, 169, 207)
            end
        end
        for _, child in pairs(ContentScroll:GetChildren()) do
            if child:IsA("Frame") and child.Name:find("TabContent_") then
                child.Visible = false
            end
        end
        -- Active tab hiện tại
        TabBtn.BackgroundColor3 = Color3.fromRGB(30, 86, 168)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        TabContent.Visible = true
    end)

    return TabContent
end

-- Hàm tạo Group
local function CreateGroup(parent, title)
    local Group = Instance.new("Frame")
    Group.Size = UDim2.new(1, 0, 0, 0)
    Group.BackgroundColor3 = Color3.fromRGB(20, 32, 55)
    Group.BackgroundTransparency = 0.3
    Group.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = Group
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(34, 50, 82)
    stroke.Parent = Group
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 8)
    padding.PaddingBottom = UDim.new(0, 8)
    padding.PaddingLeft = UDim.new(0, 10)
    padding.PaddingRight = UDim.new(0, 10)
    padding.Parent = Group
    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 5)
    layout.Parent = Group
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Group.Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y + 16)
    end)

    if title and title ~= "" then
        local TitleLbl = Instance.new("TextLabel")
        TitleLbl.Size = UDim2.new(1, 0, 0, 20)
        TitleLbl.BackgroundTransparency = 1
        TitleLbl.Text = title
        TitleLbl.TextColor3 = Color3.fromRGB(255, 212, 121)
        TitleLbl.TextSize = 12
        TitleLbl.Font = Enum.Font.GothamBold
        TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
        TitleLbl.Parent = Group
    end
    return Group
end

-- Hàm tạo Toggle (Nút gạt)
local function CreateToggle(parent, text, default, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 28)
    Row.BackgroundColor3 = Color3.fromRGB(20, 32, 55)
    Row.BackgroundTransparency = 0.5
    Row.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = Row

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(223, 232, 255)
    Label.TextSize = 12
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Switch = Instance.new("TextButton")
    Switch.Size = UDim2.new(0, 36, 0, 18)
    Switch.Position = UDim2.new(1, -46, 0.5, -9)
    Switch.BackgroundColor3 = default and Color3.fromRGB(30, 111, 212) or Color3.fromRGB(42, 58, 88)
    Switch.Text = ""
    Switch.Parent = Row
    local switchCorner = Instance.new("UICorner")
    switchCorner.CornerRadius = UDim.new(0, 20)
    switchCorner.Parent = Switch

    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 14, 0, 14)
    Dot.Position = default and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    Dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Dot.Parent = Switch
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = Dot

    local toggled = default
    Switch.MouseButton1Click:Connect(function()
        toggled = not toggled
        local targetColor = toggled and Color3.fromRGB(30, 111, 212) or Color3.fromRGB(42, 58, 88)
        local targetPos = toggled and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        TweenService:Create(Switch, TweenInfo.new(0.2), {BackgroundColor3 = targetColor}):Play()
        TweenService:Create(Dot, TweenInfo.new(0.2), {Position = targetPos}):Play()
        if callback then callback(toggled) end
    end)
    
    return Row, function() return toggled end
end

-- Hàm tạo Dropdown
local function CreateDropdown(parent, text, options, default, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, 0, 0, 60)
    Row.BackgroundColor3 = Color3.fromRGB(20, 32, 55)
    Row.BackgroundTransparency = 0.5
    Row.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = Row

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 0, 25)
    Label.Position = UDim2.new(0, 10, 0, 2)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = Color3.fromRGB(223, 232, 255)
    Label.TextSize = 12
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -20, 0, 26)
    Btn.Position = UDim2.new(0, 10, 0, 28)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 63, 110)
    Btn.Text = default or "Chọn..."
    Btn.TextColor3 = Color3.fromRGB(207, 224, 255)
    Btn.TextSize = 12
    Btn.Font = Enum.Font.Gotham
    Btn.Parent = Row
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 5)
    btnCorner.Parent = Btn

    local selectedValue = default
    local isOpen = false
    local optionsFrame = Instance.new("Frame")
    optionsFrame.Size = UDim2.new(1, -20, 0, #options * 26)
    optionsFrame.Position = UDim2.new(0, 10, 0, 58)
    optionsFrame.BackgroundColor3 = Color3.fromRGB(15, 25, 45)
    optionsFrame.Visible = false
    optionsFrame.ZIndex = 5
    optionsFrame.Parent = Row
    local optCorner = Instance.new("UICorner")
    optCorner.CornerRadius = UDim.new(0, 5)
    optCorner.Parent = optionsFrame
    local optLayout = Instance.new("UIListLayout")
    optLayout.Parent = optionsFrame

    for _, opt in ipairs(options) do
        local optBtn = Instance.new("TextButton")
        optBtn.Size = UDim2.new(1, 0, 0, 26)
        optBtn.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
        optBtn.Text = opt
        optBtn.TextColor3 = Color3.fromRGB(207, 224, 255)
        optBtn.TextSize = 12
        optBtn.Font = Enum.Font.Gotham
        optBtn.Parent = optionsFrame
        optBtn.MouseButton1Click:Connect(function()
            selectedValue = opt
            Btn.Text = opt
            optionsFrame.Visible = false
            isOpen = false
            if callback then callback(opt) end
        end)
    end

    Btn.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        optionsFrame.Visible = isOpen
        -- Điều chỉnh lại size row nếu cần (giữ đơn giản)
    end)

    return Row, function() return selectedValue end
end

-- Hàm tạo Button
local function CreateButton(parent, text, callback, isStart)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = isStart and Color3.fromRGB(30, 132, 73) or Color3.fromRGB(30, 63, 110)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(207, 224, 255)
    Btn.TextSize = 13
    Btn.Font = Enum.Font.GothamBold
    Btn.Parent = parent
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = Btn
    Btn.MouseButton1Click:Connect(function()
        if callback then callback() end
    end)
    return Btn
end

-- ==========================================
-- TẠO CÁC TAB
-- ==========================================

-- 1. TAB FARM
local FarmTab = CreateTab("Farm", "🌾")
local FarmGroup = CreateGroup(FarmTab, "🌾 Cài đặt Farm")
local farmTool, getFarmTool = CreateDropdown(FarmGroup, "🗡️ Công cụ Farm", {"Melee", "Fruit", "Sword", "Gun"}, "Melee")
local farmLevel, getFarmLevel = CreateToggle(FarmGroup, "📈 Farm Level", false)
local farmNoQuest, getFarmNoQuest = CreateToggle(FarmGroup, "🚫 Farm No Quest", false)
local farmMat, getFarmMat = CreateDropdown(FarmGroup, "📦 Farm Nguyên Liệu", {"Không chọn", "Gỗ", "Sắt", "Vàng", "Da", "Đá", "Xương"}, "Không chọn")

CreateButton(FarmGroup, "▶ Bắt đầu Farm", function()
    print("Farm Config:", getFarmTool(), getFarmLevel(), getFarmNoQuest(), getFarmMat())
end, true)
CreateButton(FarmGroup, "■ Dừng Farm", function()
    print("Dừng Farm")
end, false)

-- 2. TAB PVP
local PvpTab = CreateTab("PvP", "⚔️")
local PvpAimGroup = CreateGroup(PvpTab, "🎯 Aim")
local aimbot, getAimbot = CreateToggle(PvpAimGroup, "🎯 Aimbot (Không khóa cam)", false)
local foxAim, getFoxAim = CreateToggle(PvpAimGroup, "🦊 Fox Aim", false)
local aimSword, getAimSword = CreateToggle(PvpAimGroup, "🗡️ Aim Sword Buddy", false)
local aimGun, getAimGun = CreateToggle(PvpAimGroup, "🔫 Aim Súng Độc", false)
local noAlly, getNoAlly = CreateToggle(PvpAimGroup, "🤝 Không Aim Đồng Minh", true)

local PvpEspGroup = CreateGroup(PvpTab, "👁️ ESP (Hiển thị)")
local espHp, getEspHp = CreateToggle(PvpEspGroup, "❤️ ESP HP", false)
local espFruit, getEspFruit = CreateToggle(PvpEspGroup, "🍎 ESP Fruit", false)
local espFlower, getEspFlower = CreateToggle(PvpEspGroup, "🌸 ESP Hoa", false)
local espChest, getEspChest = CreateToggle(PvpEspGroup, "📦 ESP Rương", false)
local espMerchant, getEspMerchant = CreateToggle(PvpEspGroup, "🧙 ESP Thương Nhân Bí Ẩn", false)

CreateButton(PvpTab, "▶ Bật PvP", function()
    print("Bật PvP", getAimbot(), getFoxAim(), getEspHp())
end, true)

-- 3. TAB TELEPORT
local TpTab = CreateTab("Teleport", "🌀")
local TpGroup = CreateGroup(TpTab, "📍 Teleport Nhanh")
local seaOptions = {"Sea 1 - Starter", "Sea 2 - Kingdom of Rose", "Sea 3 - Port Town", "Sky Island 1", "Sky Island 2", "The Cafe", "Mansion"}
local tpSea, getTpSea = CreateDropdown(TpGroup, "Chọn đảo", seaOptions, "Sea 1 - Starter")
CreateButton(TpGroup, "→ Đi ngay", function()
    print("Teleport tới:", getTpSea())
end, true)

-- 4. TAB SEA EVENT
local SeaTab = CreateTab("Sea Event", "🌊")
local SeaGroup = CreateGroup(SeaTab, "🌊 Tổng Quát")
local seaAuto, getSeaAuto = CreateToggle(SeaGroup, "Auto Sea Event", false)
local seaFlyBoat, getSeaFlyBoat = CreateToggle(SeaGroup, "Fly Fact Boat", false)
local seaFact, getSeaFact = CreateToggle(SeaGroup, "Fact Attack", false)

local LavaGroup = CreateGroup(SeaTab, "🌋 Đảo Núi Lửa")
local lavaFind, getLavaFind = CreateToggle(LavaGroup, "Tìm Đảo Núi Lửa", false)
local lavaFarm, getLavaFarm = CreateToggle(LavaGroup, "Farm Đảo Núi Lửa", false)
local lavaBone, getLavaBone = CreateToggle(LavaGroup, "Nhặt Xương", false)

local LeviGroup = CreateGroup(SeaTab, "🐉 Leviathan")
local leviFind, getLeviFind = CreateToggle(LeviGroup, "Tìm Đảo Leviathan", false)
local leviKill, getLeviKill = CreateToggle(LeviGroup, "Kill Leviathan", false)
local leviHeart, getLeviHeart = CreateToggle(LeviGroup, "Kéo Tim Leviathan", false)

-- 5. TAB BOSS/RAID
local BossTab = CreateTab("Boss/Raid", "👹")
local RaidGroup = CreateGroup(BossTab, "🏛️ Raid")
local raidLaw, getRaidLaw = CreateToggle(RaidGroup, "Raid Law (Sea 2)", false)
local raidAuto, getRaidAuto = CreateToggle(RaidGroup, "Auto Raid", false)
local raidKill, getRaidKill = CreateToggle(RaidGroup, "Kill Quái Raid", false)

local BossGroup = CreateGroup(BossTab, "👹 Auto Boss")
local bossWb, getBossWb = CreateToggle(BossGroup, "Râu Trắng (Sea 1)", false)
local bossBb, getBossBb = CreateToggle(BossGroup, "Râu Đen (Sea 2)", false)
local bossIndra, getBossIndra = CreateToggle(BossGroup, "Rip_Indra (Sea 3)", false)
local bossKata, getBossKata = CreateToggle(BossGroup, "Katakuri V1 (Sea 3)", false)
local bossDough, getBossDough = CreateToggle(BossGroup, "Dough King (Sea 3)", false)

-- 6. TAB AUTO V4
local V4Tab = CreateTab("Auto V4", "🤖")
local V4Group = CreateGroup(V4Tab, "🧭 Di Chuyển & Nhiệm Vụ")
local v4Tp, getV4Tp = CreateToggle(V4Group, "Teleport Đảo Up Tộc", false)
local v4Hidden, getV4Hidden = CreateToggle(V4Group, "Tìm Đảo Ẩn", false)
local v4Lever, getV4Lever = CreateToggle(V4Group, "Gạt Cần Gạt", false)
local v4Mirror, getV4Mirror = CreateToggle(V4Group, "Tìm Mảnh Gương", false)

local V4TrialGroup = CreateGroup(V4Tab, "🏆 Trial")
local v4Trial, getV4Trial = CreateToggle(V4TrialGroup, "Hoàn Thành Trial", false)
local v4Kill, getV4Kill = CreateToggle(V4TrialGroup, "Kill Người Up Tộc", false)

-- 7. TAB DUNGEON
local DungeonTab = CreateTab("Dungeon", "🏰")
local DunGroup = CreateGroup(DungeonTab, "🏰 Dungeon")
local dunAuto, getDunAuto = CreateToggle(DunGroup, "Auto Dungeon", false)
local dunKill, getDunKill = CreateToggle(DunGroup, "Kill Quái", false)
local dunAlly, getDunAlly = CreateToggle(DunGroup, "Không Đánh Đồng Minh", true)
local dunDone, getDunDone = CreateToggle(DunGroup, "Auto Hoàn Thành", false)

local ShadowGroup = CreateGroup(DungeonTab, "🌑 The Shadow")
local shadItem, getShadItem = CreateToggle(ShadowGroup, "Item The Shadow", false)
local shadFarm, getShadFarm = CreateToggle(ShadowGroup, "Farm The Shadow", false)

-- 8. TAB KHÁC
local KhacTab = CreateTab("Khác", "📦")
local ShopGroup = CreateGroup(KhacTab, "🛒 Cửa Hàng")
local shopType, getShopType = CreateDropdown(ShopGroup, "Chọn loại Shop", {"Melee", "Sword", "Gun", "Devil Fruit"}, "Melee")
CreateButton(ShopGroup, "Mua Items Đã Chọn", function()
    print("Mua từ shop:", getShopType())
end, true)

local UtilGroup = CreateGroup(KhacTab, "✨ Tiện Ích")
local utilFog, getUtilFog = CreateToggle(UtilGroup, "Xóa Sương", false)
local utilWater, getUtilWater = CreateToggle(UtilGroup, "Đi Trên Nước", false)
local utilSpeed, getUtilSpeed = CreateToggle(UtilGroup, "Tăng Tốc Chạy", false)
local utilNoclip, getUtilNoclip = CreateToggle(UtilGroup, "Noclip (Xuyên Tường)", false)
local utilStun, getUtilStun = CreateToggle(UtilGroup, "No Stun", false)

local ServerGroup = CreateGroup(KhacTab, "🌐 Server")
local srvHop, getSrvHop = CreateToggle(ServerGroup, "Hop Server Ít Người", false)
local srvAdmin, getSrvAdmin = CreateToggle(ServerGroup, "Auto Chuyển Khi Admin Vào", false)

-- ==========================================
-- CHỨC NĂNG NÚT BẤM
-- ==========================================

-- Thu gọn
local isMinimized = false
BtnMin.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        MainFrame.Size = UDim2.new(0, 300, 0, 38)
    else
        MainFrame.Size = UDim2.new(0, 600, 0, 450)
    end
end)

-- Phóng to
local isMaxed = false
BtnMax.MouseButton1Click:Connect(function()
    isMaxed = not isMaxed
    if isMaxed then
        MainFrame.Size = UDim2.new(0, 800, 0, 550)
        MainFrame.Position = UDim2.new(0.5, -400, 0.5, -275)
    else
        MainFrame.Size = UDim2.new(0, 600, 0, 450)
        MainFrame.Position = UDim2.new(0.5, -300, 0.5, -225)
    end
end)

-- Tắt
BtnClose.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Mở tab đầu tiên
for _, child in pairs(Sidebar:GetChildren()) do
    if child:IsA("TextButton") and child.Text:find("Farm") then
        child.BackgroundColor3 = Color3.fromRGB(30, 86, 168)
        child.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end
for _, child in pairs(ContentScroll:GetChildren()) do
    if child:IsA("Frame") and child.Name == "TabContent_Farm" then
        child.Visible = true
    end
end

print("✅ Menu MinhHuySCR 明辉 đã tải thành công!")
