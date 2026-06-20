-- DTEX GALAXY V9.0 (NEON CUTE DEV HUB)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")

------------------------------------------------
-- COLORS NEON STYLE
------------------------------------------------
local bg = Color3.fromRGB(20, 20, 30)
local neon1 = Color3.fromRGB(170, 120, 255)
local neon2 = Color3.fromRGB(120, 220, 255)
local btn = Color3.fromRGB(35, 35, 50)

------------------------------------------------
-- VALUES
------------------------------------------------
local speed = 16
local jump = 50

local noclip = false
local fly = false
local infJump = false
local esp = false
local reverse = false

local flySpeed = 50
local flyVel

------------------------------------------------
-- GUI
------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "DtexGalaxyV9"
gui.ResetOnSpawn = false
gui.Parent = lp:WaitForChild("PlayerGui")

------------------------------------------------
-- DRAG BUTTON 💩
------------------------------------------------
local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.new(0,55,0,55)
openBtn.Position = UDim2.new(0,20,0.5,-25)
openBtn.BackgroundColor3 = neon1
openBtn.Text = "💩"
openBtn.TextSize = 20
openBtn.Parent = gui
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1,0)

local dragging, dragStart, startPos

openBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = i.Position
        startPos = openBtn.Position
    end
end)

openBtn.InputEnded:Connect(function()
    dragging = false
end)

UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local delta = i.Position - dragStart
        openBtn.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

------------------------------------------------
-- MAIN FRAME
------------------------------------------------
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 360)
frame.Position = UDim2.new(0.5, -140, 0.5, -180)
frame.BackgroundColor3 = bg
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0,14)

local stroke = Instance.new("UIStroke", frame)
stroke.Color = neon1
stroke.Thickness = 2

------------------------------------------------
-- OPEN ANIMATION
------------------------------------------------
local function open()
    frame.Visible = true
    frame.Size = UDim2.new(0,0,0,0)

    TweenService:Create(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
        Size = UDim2.new(0,280,0,360)
    }):Play()
end

local function close()
    local t = TweenService:Create(frame, TweenInfo.new(0.2), {
        Size = UDim2.new(0,0,0,0)
    })
    t:Play()
    t.Completed:Wait()
    frame.Visible = false
end

openBtn.MouseButton1Click:Connect(function()
    if frame.Visible then close() else open() end
end)

------------------------------------------------
-- TITLE
------------------------------------------------
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "✨ DTEX GALAXY V9.0 ✨"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = frame

------------------------------------------------
-- APPLY
------------------------------------------------
local function apply()
    hum.WalkSpeed = speed
    hum.JumpPower = jump
end

------------------------------------------------
-- SPEED / JUMP
------------------------------------------------
local function adjust(name, y, get, set, step)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(0.9,0,0,34)
    f.Position = UDim2.new(0.05,0,0,y)
    f.BackgroundColor3 = btn
    f.Parent = frame
    Instance.new("UICorner", f)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.4,0,1,0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(255,255,255)
    label.Parent = f

    local minus = Instance.new("TextButton")
    minus.Size = UDim2.new(0,28,0,24)
    minus.Position = UDim2.new(0.45,0,0.2,0)
    minus.Text = "-"
    minus.BackgroundColor3 = neon2
    minus.Parent = f
    Instance.new("UICorner", minus).CornerRadius = UDim.new(0,6)

    local value = Instance.new("TextLabel")
    value.Size = UDim2.new(0,55,1,0)
    value.Position = UDim2.new(0.6,0,0,0)
    value.BackgroundTransparency = 1
    value.Text = tostring(get())
    value.TextColor3 = Color3.fromRGB(255,255,255)
    value.Parent = f

    local plus = Instance.new("TextButton")
    plus.Size = UDim2.new(0,28,0,24)
    plus.Position = UDim2.new(0.82,0,0.2,0)
    plus.Text = "+"
    plus.BackgroundColor3 = neon1
    plus.Parent = f
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0,6)

    minus.MouseButton1Click:Connect(function()
        set(-step)
        value.Text = tostring(get())
        apply()
    end)

    plus.MouseButton1Click:Connect(function()
        set(step)
        value.Text = tostring(get())
        apply()
    end)
end

adjust("Speed", 45,
function() return speed end,
function(v)
    speed = math.clamp(speed + v, 8, 30)
end,1)

adjust("Jump", 90,
function() return jump end,
function(v)
    jump = math.clamp(jump + v, 20, 120)
end,5)

apply()

------------------------------------------------
-- NOCLIP (V9 FIXED)
------------------------------------------------
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(0.9,0,0,32)
noclipBtn.Position = UDim2.new(0.05,0,0,135)
noclipBtn.Text = "Noclip OFF"
noclipBtn.BackgroundColor3 = btn
noclipBtn.TextColor3 = Color3.fromRGB(255,255,255)
noclipBtn.Parent = frame
Instance.new("UICorner", noclipBtn).CornerRadius = UDim.new(0,10)

noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    noclipBtn.Text = noclip and "Noclip ON" or "Noclip OFF"
end)

RunService.Stepped:Connect(function()
    if noclip and char then
        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

------------------------------------------------
-- FLY (DEV FUN)
------------------------------------------------
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.9,0,0,32)
flyBtn.Position = UDim2.new(0.05,0,0,175)
flyBtn.Text = "Fly DEV OFF"
flyBtn.BackgroundColor3 = btn
flyBtn.Parent = frame
Instance.new("UICorner", flyBtn).CornerRadius = UDim.new(0,10)

flyBtn.MouseButton1Click:Connect(function()
    fly = not fly
    flyBtn.Text = fly and "Fly DEV ON" or "Fly DEV OFF"

    local hrp = char:FindFirstChild("HumanoidRootPart")
    if fly then
        flyVel = Instance.new("BodyVelocity", hrp)
        flyVel.MaxForce = Vector3.new(1,1,1) * math.huge
    else
        if flyVel then flyVel:Destroy() end
    end
end)

RunService.RenderStepped:Connect(function()
    if fly and char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        flyVel.Velocity = workspace.CurrentCamera.CFrame.LookVector * flySpeed
    end
end)

------------------------------------------------
-- INF JUMP
------------------------------------------------
UIS.JumpRequest:Connect(function()
    if infJump then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

------------------------------------------------
-- ESP
------------------------------------------------
local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0.9,0,0,32)
espBtn.Position = UDim2.new(0.05,0,0,215)
espBtn.Text = "ESP OFF"
espBtn.BackgroundColor3 = btn
espBtn.Parent = frame
Instance.new("UICorner", espBtn).CornerRadius = UDim.new(0,10)

espBtn.MouseButton1Click:Connect(function()
    esp = not esp
    espBtn.Text = esp and "ESP ON" or "ESP OFF"

    if esp then
        for _,p in pairs(Players:GetPlayers()) do
            if p ~= lp and p.Character and p.Character:FindFirstChild("Head") then
                local bb = Instance.new("BillboardGui", p.Character.Head)
                bb.Size = UDim2.new(0,100,0,25)
                bb.AlwaysOnTop = true

                local t = Instance.new("TextLabel", bb)
                t.Size = UDim2.new(1,0,1,0)
                t.BackgroundTransparency = 1
                t.TextColor3 = neon2

                RunService.RenderStepped:Connect(function()
                    if p.Character then
                        t.Text = p.Name
                    end
                end)
            end
        end
    end
end)

------------------------------------------------
-- REVERSE WALK
------------------------------------------------
local reverseBtn = Instance.new("TextButton")
reverseBtn.Size = UDim2.new(0.9,0,0,32)
reverseBtn.Position = UDim2.new(0.05,0,0,255)
reverseBtn.Text = "Reverse OFF"
reverseBtn.BackgroundColor3 = btn
reverseBtn.Parent = frame
Instance.new("UICorner", reverseBtn).CornerRadius = UDim.new(0,10)

reverseBtn.MouseButton1Click:Connect(function()
    reverse = not reverse
    reverseBtn.Text = reverse and "Reverse ON" or "Reverse OFF"
end)

RunService.RenderStepped:Connect(function()
    if reverse and char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(180), 0)
    end
end)

------------------------------------------------
-- RESET ALL
------------------------------------------------
local reset = Instance.new("TextButton")
reset.Size = UDim2.new(0.9,0,0,32)
reset.Position = UDim2.new(0.05,0,0,295)
reset.Text = "RESET ALL"
reset.BackgroundColor3 = neon1
reset.Parent = frame
Instance.new("UICorner", reset).CornerRadius = UDim.new(0,10)

reset.MouseButton1Click:Connect(function()
    speed = 16
    jump = 50
    noclip = false
    fly = false
    infJump = false
    esp = false
    reverse = false
    apply()
    frame.Visible = false
end)

------------------------------------------------
-- RESPAWN FIX
------------------------------------------------
lp.CharacterAdded:Connect(function(c)
    char = c
    hum = c:WaitForChild("Humanoid")
    apply()
end)
