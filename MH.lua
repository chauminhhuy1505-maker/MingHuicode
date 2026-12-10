--[[
    ============================================
    BLOX FRUITS MENU GUI - BẢN V11 (AIM ASSIST UPGRADE)
    - Sửa lỗi PVP: Camera không cố định.
    - Thêm Aim Assist: Tự động bẻ hướng đánh vào địch gần nhất.
    ============================================
]]

-- ===== Services =====
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

-- ===== Xóa GUI cũ nếu tồn tại =====
local oldGui = playerGui:FindFirstChild("BloxFruitsMenu")
if oldGui then oldGui:Destroy() end

-- ===== Tạo ScreenGui chính =====
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BloxFruitsMenu"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- ===== Bảng màu =====
local COLORS = {
    Background    = Color3.fromRGB(25, 25, 30),   
    Secondary     = Color3.fromRGB(35, 35, 42),   
    Tertiary      = Color3.fromRGB(45, 45, 55),   
    Accent        = Color3.fromRGB(0, 170, 255),  
    AccentHover   = Color3.fromRGB(0, 200, 255),
    Text          = Color3.fromRGB(240, 240, 240),
    TextDim       = Color3.fromRGB(160, 160, 170),
    Border        = Color3.fromRGB(60, 60, 75),
    Success       = Color3.fromRGB(0, 200, 100),
    Danger        = Color3.fromRGB(220, 60, 60),
}

-- ===== Hàm tiện ích =====
local function create(className, props)
    local obj = Instance.new(className)
    for k, v in pairs(props) do
        obj[k] = v
    end
    return obj
end

local function corner(parent, radius)
    return create("UICorner", { CornerRadius = UDim.new(0, radius or 6), Parent = parent })
end

local function stroke(parent, color, thickness)
    return create("UIStroke", { Color = color or COLORS.Border, Thickness = thickness or 1, Parent = parent })
end

-- ============================================================
-- KHUNG MENU CHÍNH
-- ============================================================
local mainFrame = create("Frame", {
    Name = "MainFrame",
    Size = UDim2.new(0, 340, 0, 420),
    Position = UDim2.new(0, 20, 0.5, -210),
    BackgroundColor3 = COLORS.Background,
    BorderSizePixel = 0,
    Parent = screenGui,
})
corner(mainFrame, 10)
stroke(mainFrame, COLORS.Border, 1)

-- Thanh tiêu đề
local titleBar = create("Frame", { Name = "TitleBar", Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = COLORS.Secondary, BorderSizePixel = 0, Parent = mainFrame })
corner(titleBar, 10)
create("Frame", { Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 1, -10), BackgroundColor3 = COLORS.Secondary, BorderSizePixel = 0, Parent = titleBar })
create("TextLabel", { Size = UDim2.new(1, -80, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = "🍊 BLOX FRUITS V11", TextColor3 = COLORS.Text, TextSize = 14, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = titleBar })

-- Nút thu gọn / đóng
local minimizeBtn = create("TextButton", { Name = "MinimizeBtn", Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -32, 0, 5), BackgroundColor3 = COLORS.Tertiary, Text = "−", TextColor3 = COLORS.Text, TextSize = 18, Font = Enum.Font.GothamBold, AutoButtonColor = false, Parent = titleBar })
corner(minimizeBtn, 6)
local closeBtn = create("TextButton", { Name = "CloseBtn", Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -62, 0, 5), BackgroundColor3 = COLORS.Danger, Text = "×", TextColor3 = COLORS.Text, TextSize = 18, Font = Enum.Font.GothamBold, AutoButtonColor = false, Parent = titleBar })
corner(closeBtn, 6)

-- ============================================================
-- KHU VỰC TAB
-- ============================================================
local tabBar = create("Frame", { Name = "TabBar", Size = UDim2.new(0, 100, 1, -44), Position = UDim2.new(0, 8, 0, 40), BackgroundColor3 = COLORS.Secondary, BorderSizePixel = 0, Parent = mainFrame })
corner(tabBar, 8)
create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4), HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = tabBar })
create("UIPadding", { PaddingTop = UDim.new(0, 6), Parent = tabBar })

local TABS = {
    { Name = "Farm",        Icon = "🌾" },
    { Name = "Teleport",    Icon = "📍" },
    { Name = "PVP / ESP",   Icon = "🎯" },
    { Name = "Boss/Raid",   Icon = "👑" },
    { Name = "Khác",        Icon = "⚙️" },
}

local tabButtons = {}
local tabContents = {}
local contentContainer = create("Frame", { Name = "ContentContainer", Size = UDim2.new(1, -116, 1, -44), Position = UDim2.new(0, 108, 0, 40), BackgroundColor3 = COLORS.Secondary, BorderSizePixel = 0, Parent = mainFrame })
corner(contentContainer, 8)
create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = contentContainer })

-- ============================================================
-- BIẾN TRẠNG THÁI
-- ============================================================
local AutoFarmLevel_On = false
local AutoNoQuest_On = false
local AutoBB_On = false
local AutoKatakuri_On = false
local AutoSeaBeast_On = false
local NoStun_On = false
local FastSkill_On = false
local AimAssist_On = false
local SilentAim_On = false
local DualFlip_On = false
local AntiAdmin_On = false
local isTeleporting = false

-- ============================================================
-- HÀM TẠO NÚT (TOGGLE & BUTTON)
-- ============================================================
local function createToggle(parent, name, callback)
    local row = create("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = COLORS.Tertiary, BorderSizePixel = 0, Parent = parent })
    corner(row, 6)
    create("TextLabel", { Size = UDim2.new(1, -50, 1, 0), Position = UDim2.new(0, 8, 0, 0), BackgroundTransparency = 1, Text = name, TextColor3 = COLORS.Text, TextSize = 12, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
    local toggleBtn = create("TextButton", { Size = UDim2.new(0, 36, 0, 20), Position = UDim2.new(1, -42, 0.5, -10), BackgroundColor3 = Color3.fromRGB(60, 60, 70), Text = "", AutoButtonColor = false, Parent = row })
    corner(toggleBtn, 10)
    local knob = create("Frame", { Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, 2, 0.5, -8), BackgroundColor3 = COLORS.Text, Parent = toggleBtn })
    corner(knob, 8)
    local state = false
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(toggleBtn, TweenInfo.new(0.15), { BackgroundColor3 = state and COLORS.Success or Color3.fromRGB(60, 60, 70) }):Play()
        TweenService:Create(knob, TweenInfo.new(0.15), { Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) }):Play()
        if callback then callback(state) end
    end)
end

local function createButton(parent, text, color, callback)
    local btn = create("TextButton", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = color or COLORS.Tertiary, Text = text, TextColor3 = COLORS.Text, TextSize = 12, Font = Enum.Font.GothamMedium, AutoButtonColor = false, Parent = parent })
    corner(btn, 6)
    btn.MouseButton1Click:Connect(function() if callback then callback() end end)
end

-- ============================================================
-- KHỞI TẠO CÁC TAB
-- ============================================================
for i, tab in ipairs(TABS) do
    local btn = create("TextButton", { Name = tab.Name .. "Tab", Size = UDim2.new(1, -8, 0, 34), BackgroundColor3 = COLORS.Tertiary, Text = tab.Icon .. " " .. tab.Name, TextColor3 = COLORS.TextDim, TextSize = 11, Font = Enum.Font.GothamMedium, AutoButtonColor = false, LayoutOrder = i, Parent = tabBar })
    corner(btn, 6)
    tabButtons[tab.Name] = btn
    local content = create("ScrollingFrame", { Name = tab.Name .. "Content", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = COLORS.Accent, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = contentContainer })
    create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = content })
    tabContents[tab.Name] = content
end

local activeTab = nil
local function switchTab(name)
    if activeTab == name then return end
    for tabName, content in pairs(tabContents) do
        content.Visible = false
        TweenService:Create(tabButtons[tabName], TweenInfo.new(0.1), { BackgroundColor3 = COLORS.Tertiary, TextColor3 = COLORS.TextDim }):Play()
    end
    tabContents[name].Visible = true
    TweenService:Create(tabButtons[name], TweenInfo.new(0.1), { BackgroundColor3 = COLORS.Accent, TextColor3 = COLORS.Text }):Play()
    activeTab = name
end
for name, btn in pairs(tabButtons) do btn.MouseButton1Click:Connect(function() switchTab(name) end) end
switchTab("PVP / ESP")

-- ============================================================
-- HÀM HỖ TRỢ TELEPORT
-- ============================================================
local function TeleportTo(cf)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        pcall(function() player.Character.HumanoidRootPart.CFrame = cf end)
    end
end

local function SyncSea(seaName)
    local args = {[1] = "travel", [2] = seaName}
    pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(args)) end)
end

-- ============================================================
-- LOGIC: AUTO FARM
-- ============================================================
task.spawn(function()
    while true do
        task.wait(0.4) 
        
        if AutoFarmLevel_On then
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                local target = nil local shortest = 3000
                for _, v in pairs(workspace:GetChildren()) do
                    if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 and v:FindFirstChild("HumanoidRootPart") then
                        if not Players:GetPlayerFromCharacter(v) and v.Name ~= "Blackbeard" then
                            local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
                            if d < shortest then shortest = d target = v end
                        end
                    end
                end
                if target then
                    hrp.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4)
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then pcall(function() tool:Activate() end) end
                end
            end
        end
        
        if AutoBB_On or AutoKatakuri_On or AutoSeaBeast_On then
            local mobName = AutoBB_On and "Blackbeard" or (AutoKatakuri_On and "Katakuri" or "Sea Beast")
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                for _, v in pairs(workspace:GetChildren()) do
                    if v.Name:find(mobName) and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                        hrp.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 0, 4)
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool then pcall(function() tool:Activate() end) end
                        break
                    end
                end
            end
        end

        if AutoNoQuest_On then pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("CommF_", "AcceptQuest") end) end
        
        if NoStun_On or FastSkill_On then
            local char = player.Character
            if char then
                for _, v in pairs(char:GetChildren()) do
                    if NoStun_On and v:IsA("BoolValue") and (v.Name == "Stunned" or v.Name == "Stun") then v:Destroy() end
                    if FastSkill_On and v:IsA("Tool") then pcall(function() v:Activate() end) end
                end
            end
        end
    end
end)

-- ============================================================
-- LOGIC: AIM ASSIST (KHÔNG KHÓA CAMERA)
-- ============================================================
RunService.RenderStepped:Connect(function()
    if AimAssist_On or SilentAim_On then
        local nearest = nil 
        local dist = math.huge
        local center = Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)
        
        -- Tìm người chơi gần tâm màn hình nhất
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                local pos, onScreen = camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                if onScreen then
                    local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if mag < dist then dist = mag nearest = p.Character.HumanoidRootPart end
                end
            end
        end
        
        -- Nếu tìm thấy mục tiêu
        if nearest then
            local targetPos = nearest.Position
            -- Aim Assist: Camera tự động lia nhẹ về phía mục tiêu (Tốc độ 0.3 để mượt)
            if AimAssist_On then
                local newCFrame = CFrame.new(camera.CFrame.Position, targetPos)
                camera.CFrame = camera.CFrame:Lerp(newCFrame, 0.3)
            end
            
            -- Silent Aim: Gửi lệnh tự động bắn/chém vào mục tiêu
            if SilentAim_On then
                local char = player.Character
                if char then
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then 
                        -- Lưu ý: Lệnh này chỉ hoạt động nếu vũ khí của bạn là loại có thể bắn/chém
                        pcall(function() tool:Activate() end) 
                    end
                end
            end
        end
    end
end)

-- ============================================================
-- LOGIC: ANTI ADMIN
-- ============================================================
local function HopServer()
    if isTeleporting then return end
    isTeleporting = true
    local noti = create("TextLabel", {Size = UDim2.new(0, 300, 0, 50), Position = UDim2.new(0.5, -150, 0.1, 0), BackgroundColor3 = COLORS.Danger, TextColor3 = COLORS.Text, Text = "⚠️ PHÁT HIỆN ADMIN - ĐANG ĐỔI SERVER!", TextSize = 14, Font = Enum.Font.GothamBold, Parent = screenGui})
    corner(noti, 8)
    task.wait(1.5)
    pcall(function()
        local code = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        for _, srv in pairs(code.data) do
            if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, player)
                break
            end
        end
    end)
    isTeleporting = false
end

task.spawn(function()
    while true do
        task.wait(3)
        if AntiAdmin_On then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= player then
                    local nameLower = string.lower(p.Name)
                    local keywords = {"admin", "mod", "owner", "dev"}
                    for _, kw in ipairs(keywords) do
                        if string.find(nameLower, kw) then HopServer() break end
                    end
                end
            end
        end
    end
end)

-- ============================================================
-- NỘI DUNG TAB: FARM
-- ============================================================
local farmContent = tabContents["Farm"]
create("TextLabel", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "⚙️ FARM SETTINGS", TextColor3 = COLORS.Accent, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = farmContent})
create("TextLabel", {Size = UDim2.new(1, 0, 0, 25), BackgroundTransparency = 1, Text = "👉 Cầm vũ khí muốn farm lên tay!", TextColor3 = COLORS.TextDim, TextSize = 10, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = farmContent})
createToggle(farmContent, "Auto Farm Level (Tự tìm quái)", function(state) AutoFarmLevel_On = state end)
createToggle(farmContent, "Auto Farm No Quest", function(state) AutoNoQuest_On = state end)

-- ============================================================
-- NỘI DUNG TAB: TELEPORT
-- ============================================================
local tpContent = tabContents["Teleport"]
create("TextLabel", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "📍 TELEPORT & SYNC", TextColor3 = COLORS.Accent, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = tpContent})
create("TextLabel", {Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, Text = "--- Đồng bộ Sea ---", TextColor3 = COLORS.TextDim, TextSize = 10, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = tpContent})
createButton(tpContent, "🌊 Đồng bộ Sea 1", COLORS.Tertiary, function() SyncSea("Sea1") end)
createButton(tpContent, "🌊 Đồng bộ Sea 2", COLORS.Tertiary, function() SyncSea("Sea2") end)
createButton(tpContent, "🌊 Đồng bộ Sea 3", COLORS.Tertiary, function() SyncSea("Sea3") end)
create("TextLabel", {Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, Text = "--- Teleport Đảo / Rương ---", TextColor3 = COLORS.TextDim, TextSize = 10, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = tpContent})
createButton(tpContent, "🏝️ Đảo Khởi Đầu", COLORS.Tertiary, function() TeleportTo(CFrame.new(1070, 15, 960)) end)
createButton(tpContent, "🏝️ Đảo Marine Ford", COLORS.Tertiary, function() TeleportTo(CFrame.new(-3000, 15, -500)) end)
createButton(tpContent, "💰 Tìm Rương Gần Nhất", COLORS.Tertiary, function()
    for _, v in pairs(workspace:GetChildren()) do
        if v.Name == "Chest" or v.Name:find("Chest") then
            if v:FindFirstChild("HumanoidRootPart") then TeleportTo(v.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)) break end
        end
    end
end)
create("TextLabel", {Size = UDim2.new(1, 0, 0, 15), BackgroundTransparency = 1, Text = "--- Teleport Raid ---", TextColor3 = COLORS.TextDim, TextSize = 10, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = tpContent})
createButton(tpContent, "👑 Đến Phòng Raid", COLORS.Tertiary, function() TeleportTo(CFrame.new(-600, 50, 3000)) end)

-- ============================================================
-- NỘI DUNG TAB: PVP (ĐÃ SỬA THEO YÊU CẦU)
-- ============================================================
local pvpContent = tabContents["PVP / ESP"]
create("TextLabel", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "🎯 PVP SETTINGS", TextColor3 = COLORS.Accent, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = pvpContent})

-- Đã thay đổi tên nút cho đúng chức năng
createToggle(pvpContent, "Aim Assist (Hỗ trợ kéo góc)", function(s) AimAssist_On = s end)
createToggle(pvpContent, "Silent Aim (Tự động bắn)", function(s) SilentAim_On = s end)
createToggle(pvpContent, "Fast Súng Dual Flip", function(s) DualFlip_On = s end)
createToggle(pvpContent, "No Stun (Kháng Choáng)", function(s) NoStun_On = s end)
createToggle(pvpContent, "Fast Skill (Hồi Chiêu)", function(s) FastSkill_On = s end)

-- ============================================================
-- NỘI DUNG TAB: BOSS / RAID
-- ============================================================
local bossContent = tabContents["Boss/Raid"]
create("TextLabel", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "👑 BOSS & RAID", TextColor3 = COLORS.Accent, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = bossContent})
createToggle(bossContent, "Auto Râu Đen (Blackbeard)", function(s) AutoBB_On = s end)
createToggle(bossContent, "Auto Katakuri", function(s) AutoKatakuri_On = s end)
createToggle(bossContent, "Auto Sea Beast", function(s) AutoSeaBeast_On = s end)
createButton(bossContent, "🎁 Nhận God's Chalice", COLORS.Accent, function() pcall(function() local args = {[1] = "CursedShip", [2] = "GetChalice"} ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(args)) end) end)

-- ============================================================
-- NỘI DUNG TAB: KHÁC
-- ============================================================
local khacContent = tabContents["Khác"]
create("TextLabel", {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "⚙️ KHÁC", TextColor3 = COLORS.Accent, TextSize = 12, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = khacContent})
createToggle(khacContent, "Tự động đổi Server gặp Admin", function(s) AntiAdmin_On = s end)
createButton(khacContent, "🔄 Đổi Server Ngay", COLORS.Accent, function() HopServer() end)

-- ============================================================
-- XỬ LÝ KÉO THẢ, THU GỌN, ĐÓNG
-- ============================================================
local dragging = false
local dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true dragStart = input.Position startPos = mainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Size = UDim2.new(0, 340, 0, 36) }):Play()
        tabBar.Visible = false contentContainer.Visible = false minimizeBtn.Text = "+"
    else
        TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad), { Size = UDim2.new(0, 340, 0, 420) }):Play()
        tabBar.Visible = true contentContainer.Visible = true minimizeBtn.Text = "−"
    end
end)

closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

print("[BloxFruitsMenu] Bản V11 (Aim Assist) đã load thành công!")
