--[[ 
    BLOX FRUITS MULTI-TOOL MENU - BẢN NÂNG CẤP V6 
    (Thêm Auto Raid - Code đã được tách dòng dễ nhìn)
]]

-- ==========================================
-- KHAI BÁO SERVICES & BIẾN TOÀN CỤC
-- ==========================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local pl = Players.LocalPlayer 
local pg = pl:WaitForChild("PlayerGui")

-- Xóa GUI cũ nếu đã tồn tại
local oldGui = pg:FindFirstChild("BFM")
if oldGui then 
    oldGui:Destroy() 
end

-- Bảng màu
local C = {
    N = Color3.fromRGB(25, 25, 30),    -- Nền chính
    P = Color3.fromRGB(35, 35, 42),    -- Nền phụ
    B = Color3.fromRGB(50, 50, 62),    -- Nút bấm
    A = Color3.fromRGB(0, 170, 255),   -- Màu nhấn (Xanh dương)
    T = Color3.fromRGB(240, 240, 240), -- Chữ trắng
    D = Color3.fromRGB(170, 170, 180), -- Chữ xám
    R = Color3.fromRGB(220, 60, 60),   -- Đỏ (Đóng/Cảnh báo)
    G = Color3.fromRGB(0, 200, 100)    -- Xanh lá (Bật)
}

-- Hàm tiện ích tạo Instance
local function n(class, props)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v 
    end
    return obj
end

-- Hàm bo góc
local function r(parent, radius)
    n("UICorner", {CornerRadius = UDim.new(0, radius or 8), Parent = parent})
end

-- ==========================================
-- TẠO GIAO DIỆN CHÍNH (GUI)
-- ==========================================
local g = n("ScreenGui", {Name = "BFM", ResetOnSpawn = false, IgnoreGuiInset = true, Parent = pg})
local m = n("Frame", {Size = UDim2.new(0, 340, 0, 420), Position = UDim2.new(0.5, -170, 0.5, -210), BackgroundColor3 = C.N, BorderSizePixel = 0, Parent = g})
r(m, 12)
n("UIStroke", {Color = C.P, Thickness = 1, Parent = m})

-- Thanh tiêu đề
local tb = n("Frame", {Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.P, BorderSizePixel = 0, Parent = m})
r(tb, 12)
n("TextLabel", {Size = UDim2.new(1, -100, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Text = "🍊 BLOX FRUITS PVP V6", TextColor3 = C.T, TextSize = 15, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = tb})

-- Nút thu gọn / đóng
local mn = n("TextButton", {Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(1, -80, 0, 4), BackgroundColor3 = C.B, Text = "−", TextColor3 = C.T, TextSize = 22, Font = Enum.Font.GothamBold, AutoButtonColor = false, Parent = tb})
r(mn, 8)

local cl = n("TextButton", {Size = UDim2.new(0, 34, 0, 34), Position = UDim2.new(1, -42, 0, 4), BackgroundColor3 = C.R, Text = "×", TextColor3 = C.T, TextSize = 22, Font = Enum.Font.GothamBold, AutoButtonColor = false, Parent = tb})
r(cl, 8)

-- Thanh chứa Tab (Bên trái)
local bar = n("Frame", {Size = UDim2.new(0, 100, 1, -50), Position = UDim2.new(0, 8, 0, 46), BackgroundColor3 = C.P, BorderSizePixel = 0, Parent = m})
r(bar, 8)
n("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5), HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = bar})
n("UIPadding", {PaddingTop = UDim.new(0, 8), Parent = bar})

-- Khung chứa nội dung (Bên phải)
local box = n("Frame", {Size = UDim2.new(1, -116, 1, -50), Position = UDim2.new(0, 108, 0, 46), BackgroundColor3 = C.P, BorderSizePixel = 0, Parent = m})
r(box, 8)
n("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = box})

-- Danh sách Tab
local tabs = {
    {"Farm", "🌾"},
    {"Teleport", "📍"},
    {"PVP / ESP", "🎯"},
    {"Boss & Event", "👑"},
    {"Khác", "⚙️"}
}

local bt = {} -- Lưu nút tab
local ct = {} -- Lưu khung nội dung

for i, t in ipairs(tabs) do
    local b = n("TextButton", {Size = UDim2.new(1, -10, 0, 38), BackgroundColor3 = C.B, Text = t[2] .. "\n" .. t[1], TextColor3 = C.D, TextSize = 11, Font = Enum.Font.GothamMedium, AutoButtonColor = false, LayoutOrder = i, Parent = bar})
    r(b, 8)
    bt[t[1]] = b
    
    local s = n("ScrollingFrame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 6, ScrollBarImageColor3 = C.A, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false, Parent = box})
    n("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8), Parent = s})
    ct[t[1]] = s 
end

-- Hàm chuyển Tab
local cur = nil
local function sw(nm)
    if cur == nm then return end 
    for k, v in pairs(ct) do 
        v.Visible = false 
        TweenService:Create(bt[k], TweenInfo.new(.1), {BackgroundColor3 = C.B, TextColor3 = C.D}):Play()
    end 
    ct[nm].Visible = true 
    TweenService:Create(bt[nm], TweenInfo.new(.1), {BackgroundColor3 = C.A, TextColor3 = C.T}):Play()
    cur = nm 
end

for k, v in pairs(bt) do 
    v.MouseButton1Click:Connect(function() sw(k) end) 
end 
sw("Boss & Event")

-- Hàm tạo Nút Gạt (Toggle)
local function tog(par, tx, cb)
    local f = n("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.B, BorderSizePixel = 0, Parent = par})
    r(f, 8)
    n("TextLabel", {Size = UDim2.new(1, -60, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = tx, TextColor3 = C.T, TextSize = 13, Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Left, Parent = f})
    local b = n("TextButton", {Size = UDim2.new(0, 46, 0, 26), Position = UDim2.new(1, -54, 0.5, -13), BackgroundColor3 = Color3.fromRGB(70, 70, 82), Text = "", AutoButtonColor = false, Parent = f})
    r(b, 13)
    local k = n("Frame", {Size = UDim2.new(0, 20, 0, 20), Position = UDim2.new(0, 3, 0.5, -10), BackgroundColor3 = C.T, Parent = b})
    r(k, 10)
    local st = false 
    b.MouseButton1Click:Connect(function()
        st = not st 
        TweenService:Create(b, TweenInfo.new(.15), {BackgroundColor3 = st and C.G or Color3.fromRGB(70, 70, 82)}):Play()
        TweenService:Create(k, TweenInfo.new(.15), {Position = st and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)}):Play()
        if cb then cb(st) end 
    end)
end

-- Hàm tạo Nút Bấm (Button)
local function btn(par, tx, cb)
    local b = n("TextButton", {Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = C.A, Text = tx, TextColor3 = C.T, TextSize = 13, Font = Enum.Font.GothamMedium, AutoButtonColor = false, Parent = par})
    r(b, 8)
    b.MouseButton1Click:Connect(function() 
        if cb then cb() end 
    end)
end

-- ==========================================
-- CÁC BIẾN LƯU TRẠNG THÁI TÍNH NĂNG
-- ==========================================
local AntiAdmin_On = false
local isTeleporting = false

local ESP_On = false
local ESP_HP_On = false
local ESP_Drawings = {}

local Aimbot_Gun_On = false
local Aimbot_Skill_On = false
local Aimfox_On = false

local DualFlip_On = false
local AutoBB_On = false
local AutoChalice_On = false
local AutoSeaBeast_On = false
local AutoKatakuri_On = false
local NoStun_On = false
local FastSkill_On = false
local AutoRaid_On = false

-- ==========================================
-- HÀM XỬ LÝ LOGIC (ANTI ADMIN, HOP SERVER)
-- ==========================================
local function HopServer()
    if isTeleporting then return end
    isTeleporting = true
    
    local noti = n("TextLabel", {Size = UDim2.new(0, 300, 0, 50), Position = UDim2.new(0.5, -150, 0.1, 0), BackgroundColor3 = C.R, TextColor3 = C.T, Text = "⚠️ PHÁT HIỆN ADMIN - ĐANG ĐỔI SERVER!", TextSize = 14, Font = Enum.Font.GothamBold, Parent = g})
    r(noti, 8)
    
    task.wait(1.5)
    
    local success, err = pcall(function()
        local code = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        for _, srv in pairs(code.data) do
            if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, pl)
                break
            end
        end
    end)
    
    if not success then 
        pcall(function() TeleportService:Teleport(game.PlaceId, pl) end) 
    end
end

-- Vòng lặp quét Admin
task.spawn(function()
    while true do
        task.wait(3)
        if AntiAdmin_On and not isTeleporting then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= pl then
                    local nameLower = string.lower(p.Name)
                    local displayLower = string.lower(p.DisplayName)
                    local keywords = {"admin", "mod", "owner", "dev", "staff", "youtuber", "creator"}
                    
                    for _, kw in ipairs(keywords) do
                        if string.find(nameLower, kw) or string.find(displayLower, kw) then
                            print("[AntiAdmin] Phát hiện Admin:", p.Name)
                            HopServer()
                            break
                        end
                    end
                end
            end
        end
    end
end)

-- ==========================================
-- LOGIC ESP & AIMBOT
-- ==========================================
local function CreateESP(targetPlayer)
    if targetPlayer == pl then return end
    if ESP_Drawings[targetPlayer] then return end
    
    local box = Drawing.new("Square")
    box.Thickness = 1
    box.Color = Color3.fromRGB(255, 0, 0)
    box.Filled = false
    box.Visible = false
    
    local name = Drawing.new("Text")
    name.Size = 16
    name.Center = true
    name.Outline = true
    name.Color = Color3.fromRGB(255, 255, 255)
    name.Visible = false
    
    local hpBar = Drawing.new("Square")
    hpBar.Thickness = 1
    hpBar.Color = Color3.fromRGB(0, 255, 0)
    hpBar.Filled = true
    hpBar.Visible = false
    
    ESP_Drawings[targetPlayer] = {Box = box, Name = name, HP = hpBar}
end

RunService.RenderStepped:Connect(function()
    -- Vẽ ESP
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= pl and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") then
            if not ESP_Drawings[p] then CreateESP(p) end
            
            local draw = ESP_Drawings[p]
            local hrp = p.Character.HumanoidRootPart
            local hum = p.Character.Humanoid
            local head = p.Character:FindFirstChild("Head")
            
            if ESP_On and head then
                local pos, onScreen = camera:WorldToViewportPoint(hrp.Position)
                local headPos = camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                
                if onScreen then
                    local height = math.abs(headPos.Y - pos.Y) * 2
                    local width = height / 2
                    
                    draw.Box.Size = Vector2.new(width, height)
                    draw.Box.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                    draw.Box.Visible = true
                    
                    draw.Name.Text = p.Name
                    draw.Name.Position = Vector2.new(pos.X, pos.Y - height/2 - 20)
                    draw.Name.Visible = true
                    
                    if ESP_HP_On then
                        local hpPerc = hum.Health / hum.MaxHealth
                        draw.HP.Size = Vector2.new(4, height * hpPerc)
                        draw.HP.Position = Vector2.new(pos.X - width/2 - 8, pos.Y - height/2 + (height * (1 - hpPerc)))
                        draw.HP.Visible = true
                    else 
                        draw.HP.Visible = false 
                    end
                else
                    draw.Box.Visible = false 
                    draw.Name.Visible = false 
                    draw.HP.Visible = false
                end
            else
                draw.Box.Visible = false 
                draw.Name.Visible = false 
                draw.HP.Visible = false
            end
        end
    end

    -- Xử lý Aimbot
    if Aimbot_Gun_On or Aimbot_Skill_On or Aimfox_On then
        local nearest = nil 
        local dist = math.huge
        local center = Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)
        
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= pl and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                local pos, onScreen = camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
                if onScreen then
                    local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if mag < dist then 
                        dist = mag 
                        nearest = p.Character.HumanoidRootPart 
                    end
                end
            end
        end
        
        if nearest then
            local newCFrame = CFrame.new(camera.CFrame.Position, nearest.Position)
            if Aimfox_On then 
                camera.CFrame = camera.CFrame:Lerp(newCFrame, 0.2)
            else 
                camera.CFrame = newCFrame 
            end
        end
    end
end)

-- ==========================================
-- LOGIC AUTO BOSS, CHALICE, RAID & UTILITY
-- ==========================================
local function AutoFarmMob(mobName, distLimit)
    local char = pl.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    local hrp = char.HumanoidRootPart
    local target = nil
    local shortest = distLimit or 2000

    for _, v in pairs(workspace.Enemies:GetChildren()) do
        if v.Name:find(mobName) and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
            local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
            if d < shortest then 
                shortest = d 
                target = v 
            end
        end
    end

    if target then
        hrp.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then 
            pcall(function() tool:Activate() end) 
        end
    end
end

local function AutoChalice()
    local chalices = {"God's Chalice", "Chocolate Chalice"}
    for _, itemName in ipairs(chalices) do
        local hasItem = false
        for _, v in pairs(pl.Backpack:GetChildren()) do
            if v.Name == itemName then 
                hasItem = true 
                break 
            end
        end
        for _, v in pairs(pl.Character:GetChildren()) do
            if v.Name == itemName then 
                hasItem = true 
                break 
            end
        end
        
        if hasItem then
            local npc = workspace:FindFirstChild("Dr. T") or workspace:FindFirstChild("Doctor")
            if npc and npc:FindFirstChild("HumanoidRootPart") then
                pl.Character.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame
                task.wait(0.5)
                local args = {[1] = "CursedShip", [2] = "GetChalice"}
                pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(args)) end)
            end
        end
    end
end

local function AntiStun()
    local char = pl.Character
    if char then
        for _, v in pairs(char:GetChildren()) do
            if v:IsA("BoolValue") and (v.Name == "Stunned" or v.Name == "Stun" or v.Name:find("Stun")) then
                v:Destroy()
            end
        end
    end
end

local function SpeedUpSkills()
    local char = pl.Character
    if char then
        for _, tool in pairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                for _, v in pairs(tool:GetChildren()) do
                    if v:IsA("NumberValue") and v.Name:lower():find("cool") then
                        v.Value = 0
                    end
                end
            end
        end
    end
end

-- Logic Auto Raid
local function AutoRaid()
    local char = pl.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    
    -- Tự động tìm Chip trong balo
    local hasChip = false
    for _, v in pairs(pl.Backpack:GetChildren()) do
        if v.Name:find("Fruit") or v.Name:find("Chip") then 
            hasChip = true 
            break 
        end
    end
    
    -- Nếu có Chip, tiến hành vào phòng Raid (Ví dụ: Law)
    if hasChip then
        local npc = workspace:FindFirstChild("Law") -- Tên NPC Law
        if npc and npc:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = npc.HumanoidRootPart.CFrame
            task.wait(0.5)
            local args = {[1] = "Raids", [2] = "StartRaid"} -- Lệnh vào Raid
            pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(args)) end)
        end
    end
    
    -- Tự động đánh quái trong Raid
    AutoFarmMob("Raid", 5000)
end

-- Vòng lặp thực thi Auto
task.spawn(function()
    while true do
        task.wait(0.1)
        
        if DualFlip_On then
            local char = pl.Character
            if char then
                local tool = char:FindFirstChildOfClass("Tool")
                if tool and string.find(string.lower(tool.Name), "dual") then 
                    pcall(function() tool:Activate() end) 
                end
            end
        end
        
        if AutoBB_On then AutoFarmMob("Blackbeard", 5000) end
        if AutoKatakuri_On then AutoFarmMob("Katakuri", 5000) end
        if AutoSeaBeast_On then AutoFarmMob("Sea Beast", 10000) end
        if AutoChalice_On then AutoChalice() end
        if NoStun_On then AntiStun() end
        if FastSkill_On then SpeedUpSkills() end
        if AutoRaid_On then AutoRaid() end
        
    end
end)

-- ==========================================
-- GIAO DIỆN TAB: BOSS & EVENT
-- ==========================================
local bossUI = ct["Boss & Event"]
n("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "👑 BOSS & SỰ KIỆN", TextColor3 = C.A, TextSize = 13, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = bossUI})

uto Katakuri", function(s) AutoKatakuri_On = s end)
tog(bossUI, "Auto Sea Beast", function(s) AutoSeaBeast_On = s end)
tog(bossUI, "Auto Nộp God's/Chocolate Chalice", function(s) AutoChalice_On = s end)
tog(bossUI, "Auto Raid (Tự vào & Đánh)", function(s) AutoRaid_On = s end)

btn(bossUI, "🎁 Nhận God's Chalice Ngay", function()
    pcall(function()
        local args = {[1] = "CursedShip", [2] = "GetChalice"}
        ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(args))
    end)
end)

-- ==========================================
-- GIAO DIỆN TAB: PVP / ESP
-- ==========================================
local pvp = ct["PVP / ESP"]
n("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "🎯 TÍNH NĂNG PVP & ESP", TextColor3 = C.A, TextSize = 13, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = pvp})

tog(pvp, "ESP Người Chơi", function(s) ESP_On = s end)
tog(pvp, "ESP Thanh Máu (HP)", function(s) ESP_HP_On = s end)
tog(pvp, "Aimbot Súng (Gun)", function(s) Aimbot_Gun_On = s end)
tog(pvp, "Aimbot Chiêu (Skill)", function(s) Aimbot_Skill_On = s end)
tog(pvp, "Aimfox (Hỗ trợ ngắm)", function(s) Aimfox_On = s end)
tog(pvp, "Fast Súng Dual Flip", function(s) DualFlip_On = s end)
tog(pvp, "No Stun (Kháng Choáng)", function(s) NoStun_On = s end)
tog(pvp, "Fast Skill (Hồi Chiêu Nhanh)", function(s) FastSkill_On = s end)

-- ==========================================
-- GIAO DIỆN TAB: FARM
-- ==========================================
local farm = ct["Farm"]
n("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "⚙️ CÀI ĐẶT FARM", TextColor3 = C.A, TextSize = 13, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = farm})

tog(farm, "Tự động farm level", function(x) print("Farm Level:", x) end)
btn(farm, "🚀 Bắt đầu farm", function() print("Bắt đầu farm") end)

-- ==========================================
-- GIAO DIỆN TAB: TELEPORT
-- ==========================================
local tp = ct["Teleport"]
n("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "📍 DỊCH CHUYỂN", TextColor3 = C.A, TextSize = 13, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = tp})

local DAO = {"Đảo Khởi Đầu", "Marine Ford", "Đảo Trên Trời", "Nhà Tù", "Đấu Trường", "Đảo Tuyết", "Tàu Ma", "Quái Biển", "Đảo Hydra"}
for _, tenDao in ipairs(DAO) do 
    btn(tp, "➤ " .. tenDao, function() print("TP:", tenDao) end) 
end

-- ==========================================
-- GIAO DIỆN TAB: KHÁC
-- ==========================================
local khac = ct["Khác"]
n("TextLabel", {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = "⚙️ CÀI ĐẶT KHÁC", TextColor3 = C.A, TextSize = 13, Font = Enum.Font.GothamBold, TextXAlignment = Enum.TextXAlignment.Left, Parent = khac})

tog(khac, "Tự động đổi Server khi gặp Admin", function(s) AntiAdmin_On = s end)
btn(khac, "🔄 Đổi Server Ngay (Hop)", function() HopServer() end)

-- ==========================================
-- KÉO THẢ, THU GỌN VÀ ĐÓNG MENU
-- ==========================================
local dr = false 
local p0, v0

tb.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then 
        dr = true 
        p0 = i.Position 
        v0 = m.Position 
        i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then 
                dr = false 
            end 
        end)
    end 
end)

UserInputService.InputChanged:Connect(function(i)
    if dr and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then 
        local d = i.Position - p0 
        m.Position = UDim2.new(v0.X.Scale, v0.X.Offset + d.X, v0.Y.Scale, v0.Y.Offset + d.Y)
    end 
end)

-- Nút thu gọn
local mini = false
mn.MouseButton1Click:Connect(function()
    mini = not mini 
    TweenService:Create(m, TweenInfo.new(.25), {Size = mini and UDim2.new(0, 340, 0, 42) or UDim2.new(0, 340, 0, 420)}):Play()
    bar.Visible = not mini 
    box.Visible = not mini 
    mn.Text = mini and "+" or "−"
end)

-- Nút đóng
cl.MouseButton1Click:Connect(function() 
    g:Destroy() 
end)

print("[BFM] Bản V6 (Auto Raid) đã load thành công!")
