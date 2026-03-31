-- [[ QOTI HUB V8 | THE ULTIMATE VERSION - حقوق قوطي ]] --

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "QotiHub_V8_Final"

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera

-- متغيرات التحكم
local noclip = false
local infJump = false
local aimAssist = false
local flying = false
local flySpeed = 50

-- الإطار الرئيسي
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 500, 0, 450)
Main.Position = UDim2.new(0.5, -250, 0.5, -225)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 15)

-- زر "قوطي" المصغر (Mini Mode)
local MiniBtn = Instance.new("TextButton", ScreenGui)
MiniBtn.Size = UDim2.new(0, 65, 0, 65)
MiniBtn.Position = UDim2.new(0.02, 0, 0.5, 0)
MiniBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MiniBtn.Text = "قوطي"
MiniBtn.TextColor3 = Color3.fromRGB(255, 0, 100)
MiniBtn.Font = Enum.Font.GothamBold
MiniBtn.Visible = false
MiniBtn.Active = true
MiniBtn.Draggable = true
Instance.new("UICorner", MiniBtn).CornerRadius = UDim.new(1, 0)
local Stroke = Instance.new("UIStroke", MiniBtn)
Stroke.Color = Color3.fromRGB(255, 0, 100)
Stroke.Thickness = 2

-- العنوان
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, -20, 0, 50)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Text = "QOTI HUB V8 | الإصدار النهائي الشامل"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left

-- زر الإخفاء
local Close = Instance.new("TextButton", Main)
Close.Size = UDim2.new(0, 35, 0, 35)
Close.Position = UDim2.new(1, -45, 0, 10)
Close.Text = "—"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.BackgroundTransparency = 1
Close.TextSize = 20
Close.MouseButton1Click:Connect(function() Main.Visible = false MiniBtn.Visible = true end)
MiniBtn.MouseButton1Click:Connect(function() Main.Visible = true MiniBtn.Visible = false end)

-- الحاوية (Scrolling Frame)
local Scroll = Instance.new("ScrollingFrame", Main)
Scroll.Size = UDim2.new(1, -20, 1, -70)
Scroll.Position = UDim2.new(0, 10, 0, 60)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0, 0, 0, 1200) -- مساحة كبيرة للميزات
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 0, 100)

local List = Instance.new("UIListLayout", Scroll)
List.Padding = UDim.new(0, 10)

-- دالة إنشاء الأقسام
function createSection(name)
    local Lab = Instance.new("TextLabel", Scroll)
    Lab.Size = UDim2.new(1, 0, 0, 30)
    Lab.Text = "─── " .. name .. " ───"
    Lab.TextColor3 = Color3.fromRGB(255, 0, 100)
    Lab.Font = Enum.Font.GothamBold
    Lab.BackgroundTransparency = 1
    Lab.TextSize = 14
end

-- دالة إنشاء التوجل
function addToggle(text, callback)
    local Frame = Instance.new("Frame", Scroll)
    Frame.Size = UDim2.new(1, -10, 0, 45)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Instance.new("UICorner", Frame)
    local L = Instance.new("TextLabel", Frame)
    L.Size = UDim2.new(1, -60, 1, 0)
    L.Position = UDim2.new(0, 15, 0, 0)
    L.Text = text
    L.TextColor3 = Color3.fromRGB(255, 255, 255)
    L.BackgroundTransparency = 1
    L.TextXAlignment = Enum.TextXAlignment.Left
    local B = Instance.new("TextButton", Frame)
    B.Size = UDim2.new(0, 40, 0, 20)
    B.Position = UDim2.new(1, -50, 0.5, -10)
    B.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    B.Text = ""
    Instance.new("UICorner", B).CornerRadius = UDim.new(1, 0)
    local state = false
    B.MouseButton1Click:Connect(function()
        state = not state
        B.BackgroundColor3 = state and Color3.fromRGB(255, 0, 100) or Color3.fromRGB(50, 50, 50)
        callback(state)
    end)
end

-- --- إضافة المميزات ---

createSection("قسم القتال والخلود")
addToggle("مساعد التصويب (Aim Assist)", function(v)
    aimAssist = v
    spawn(function()
        while aimAssist do
            local nearest = nil
            local dist = math.huge
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("Head") then
                    local d = (root.Position - p.Character.Head.Position).Magnitude
                    if d < dist then dist = d nearest = p.Character.Head end
                end
            end
            if nearest then camera.CFrame = CFrame.new(camera.CFrame.Position, nearest.Position) end
            wait()
        end
    end)
end)
addToggle("وضع الخلود (God Mode)", function(v)
    hum.MaxHealth = v and 999999 or 100
    hum.Health = v and 999999 or 100
end)

createSection("قسم الحركة والطيران")
addToggle("طيران قوطي (Fly)", function(v)
    flying = v
    if v then
        local bv = Instance.new("BodyVelocity", root)
        bv.Name = "QotiFly"
        bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        spawn(function()
            while flying do
                bv.Velocity = camera.CFrame.LookVector * flySpeed
                wait()
            end
            bv:Destroy()
        end)
    end
end)
addToggle("اختراق الجدران (Noclip)", function(v) noclip = v end)
addToggle("قفز لا نهائي (Inf Jump)", function(v) infJump = v end)
addToggle("إزالة الجاذبية (No Gravity)", function(v) workspace.Gravity = v and 0 or 196.2 end)

createSection("قسم الكشف والرؤية")
addToggle("كشف اللاعبين (ESP Master)", function(v)
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character then
            if v then
                local h = Instance.new("Highlight", p.Character)
                h.Name = "QotiESP"
                h.FillColor = Color3.fromRGB(255, 0, 100)
            else
                if p.Character:FindFirstChild("QotiESP") then p.Character.QotiESP:Destroy() end
            end
        end
    end
end)
addToggle("إضاءة كاملة (Full Bright)", function(v)
    game.Lighting.Brightness = v and 2 or 1
    game.Lighting.ClockTime = v and 14 or 12
end)

createSection("قسم الانتقال والسبام")
addToggle("انتقال عشوائي (TP Players)", function(v)
    _G.TP = v
    spawn(function()
        while _G.TP do
            for _, p in pairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    root.CFrame = p.Character.HumanoidRootPart.CFrame
                    wait(3)
                end
            end
        end
    end)
end)
addToggle("سبام حقوق قوطي (Chat Spam)", function(v)
    _G.Spam = v
    spawn(function()
        while _G.Spam do
            local msg = "QOTI HUB ON TOP! 🔥"
            game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(msg, "All")
            wait(5)
        end
    end)
end)

createSection("قسم تحسين الأداء")
addToggle("إزالة اللاق (Lag Fixer)", function(v)
    if v then
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("Texture") or v:IsA("Decal") then v:Destroy() end
        end
    end
end)

-- أنظمة التشغيل الخلفية
game:GetService("RunService").Stepped:Connect(function()
    if noclip and char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
game:GetService("UserInputService").JumpRequest:Connect(function()
    if infJump then hum:ChangeState("Jumping") end
end)

print("QOTI HUB V8: النسخة النهائية جاهزة للاستخدام!")
