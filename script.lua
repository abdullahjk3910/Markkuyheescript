-- [[ MM2 PRO MENU - โดย Mark Shop (FIXED ESP) ]] --

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UIStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")
local ESPBtn = Instance.new("TextButton")
local WarpBtn = Instance.new("TextButton")
local LockBtn = Instance.new("TextButton")
local AutoShootBtn = Instance.new("TextButton")

-- [ ตั้งค่าหน้าจอ ]
ScreenGui.Parent = game:GetService("CoreGui")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Position = UDim2.new(0.5, -100, 0.4, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 260)
MainFrame.Active = true
MainFrame.Draggable = true

-- [ เส้นขอบสีรุ้ง RGB ]
UIStroke.Parent = MainFrame
UIStroke.Thickness = 3
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Text = "โดย Mark Shop"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 22
Title.Font = Enum.Font.SourceSansBold
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

-- [ ระบบ FOV Circle สีรุ้ง ]
local FOVring = Drawing.new("Circle")
FOVring.Visible = true
FOVring.Thickness = 2
FOVring.Radius = 150
FOVring.Filled = false
FOVring.Color = Color3.fromRGB(255, 255, 255)
FOVring.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)

-- [ Loop สีรุ้ง RGB ]
task.spawn(function()
    while true do
        local hue = tick() % 5 / 5
        local color = Color3.fromHSV(hue, 1, 1)
        UIStroke.Color = color
        Title.TextColor3 = color
        FOVring.Color = color
        task.wait()
    end
end)

-- [ ตัวแปรสถานะ ]
_G.ESP = false
_G.AimLock = false
_G.AutoShoot = false

local function getMurderer()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v.Character and (v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")) then
            return v
        end
    end
    return nil
end

-- 1. ปุ่ม ESP (แก้บัคเปิด/ปิด)
ESPBtn.Parent = MainFrame
ESPBtn.Size = UDim2.new(1, -20, 0, 40)
ESPBtn.Position = UDim2.new(0, 10, 0, 55)
ESPBtn.Text = "เปิดมองบทบาท: ปิด"
ESPBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ESPBtn.TextColor3 = Color3.new(1,1,1)

ESPBtn.MouseButton1Click:Connect(function()
    _G.ESP = not _G.ESP
    ESPBtn.Text = _G.ESP and "เปิดมองบทบาท: เปิด" or "เปิดมองบทบาท: ปิด"
    
    -- ถ้ากดปิด ให้สั่งลบทิ้งทันทีทุกอย่างที่เป็น ESP
    if not _G.ESP then
        for _, v in pairs(game.Players:GetPlayers()) do
            if v.Character then
                local hl = v.Character:FindFirstChild("Mark_ESP")
                if hl then hl:Destroy() end
            end
        end
        -- ลบ ESP ปืนด้วย
        local gunDrop = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
        if gunDrop then
            local gHl = gunDrop:FindFirstChild("Mark_GunESP")
            if gHl then gHl:Destroy() end
        end
    end
end)

-- 2. ปุ่มวาร์ปปืน
WarpBtn.Parent = MainFrame
WarpBtn.Size = UDim2.new(1, -20, 0, 40)
WarpBtn.Position = UDim2.new(0, 10, 0, 105)
WarpBtn.Text = "วาร์ปไปเก็บปืน"
WarpBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
WarpBtn.TextColor3 = Color3.new(1,1,1)

WarpBtn.MouseButton1Click:Connect(function()
    local gun = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
    if gun and game.Players.LocalPlayer.Character then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = gun.CFrame
    end
end)

-- 3. ปุ่มล็อกเป้า
LockBtn.Parent = MainFrame
LockBtn.Size = UDim2.new(1, -20, 0, 40)
LockBtn.Position = UDim2.new(0, 10, 0, 155)
LockBtn.Text = "ล็อกเป้าถาวร: ปิด"
LockBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
LockBtn.TextColor3 = Color3.new(1,1,1)

LockBtn.MouseButton1Click:Connect(function()
    _G.AimLock = not _G.AimLock
    LockBtn.Text = _G.AimLock and "ล็อกเป้าถาวร: เปิด" or "ล็อกเป้าถาวร: ปิด"
end)

-- 4. ปุ่มยิงอัตโนมัติ
AutoShootBtn.Parent = MainFrame
AutoShootBtn.Size = UDim2.new(1, -20, 0, 40)
AutoShootBtn.Position = UDim2.new(0, 10, 0, 205)
AutoShootBtn.Text = "ยิงอัตโนมัติ: ปิด"
AutoShootBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
AutoShootBtn.TextColor3 = Color3.new(1,1,1)

AutoShootBtn.MouseButton1Click:Connect(function()
    _G.AutoShoot = not _G.AutoShoot
    AutoShootBtn.Text = _G.AutoShoot and "ยิงอัตโนมัติ: เปิด" or "ยิงอัตโนมัติ: ปิด"
end)

-- [ ระบบเบื้องหลัง ]
task.spawn(function()
    while true do
        local target = getMurderer()
        
        if _G.ESP then
            -- ESP ตัวละคร (เช็คซ้ำเพื่อให้มั่นใจว่าติด)
            for _, v in pairs(game.Players:GetPlayers()) do
                if v ~= game.Players.LocalPlayer and v.Character then
                    local isMurd = v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")
                    local isSher = v.Backpack:FindFirstChild("Gun") or v.Character:FindFirstChild("Gun")
                    
                    if isMurd or isSher then
                        local hl = v.Character:FindFirstChild("Mark_ESP") or Instance.new("Highlight")
                        hl.Name = "Mark_ESP"
                        hl.Parent = v.Character
                        hl.FillTransparency = 0.4
                        hl.Enabled = true
                        
                        if isMurd then 
                            hl.FillColor = Color3.fromRGB(255, 0, 0) -- แดง
                        else 
                            hl.FillColor = Color3.fromRGB(0, 191, 255) -- ฟ้า
                        end
                    else
                        -- ถ้าไม่ใช่บทบาทสำคัญให้เอาออก
                        local oldHl = v.Character:FindFirstChild("Mark_ESP")
                        if oldHl then oldHl:Destroy() end
                    end
                end
            end

            -- ESP ปืนตก (สีเหลือง)
            local gunDrop = workspace:FindFirstChild("GunDrop", true) or workspace:FindFirstChild("DroppedGun", true)
            if gunDrop then
                local gHl = gunDrop:FindFirstChild("Mark_GunESP") or Instance.new("Highlight", gunDrop)
                gHl.Name = "Mark_GunESP"
                gHl.FillColor = Color3.fromRGB(255, 255, 0)
                gHl.FillTransparency = 0.2
                gHl.Enabled = true
            end
        end

        if _G.AimLock and target and target.Character then
            workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, target.Character.HumanoidRootPart.Position)
        end

        if _G.AutoShoot and target then
            local gun = game.Players.LocalPlayer.Character:FindFirstChild("Gun")
            if gun then task.defer(function() gun:Activate() end) end
        end
        
        FOVring.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
        task.wait(0.2) -- เพิ่มเวลานิดหน่อยเพื่อให้ระบบไม่ทำงานหนักจนค้าง
    end
end)

