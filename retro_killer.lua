-- RETRO SLASHER KILLER
-- Just A Baseplate | Delta Executor
-- Procedural Retro Animations (PS1 style)

local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

hum.WalkSpeed = 10

pcall(function()
    if char:FindFirstChild("Animate") then
        char.Animate:Destroy()
    end
end)

local rArm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightHand")

-- ESPADA RETRO
local sword = Instance.new("Part", char)
sword.Size = Vector3.new(0.3,5,0.3)
sword.Color = Color3.fromRGB(150,150,150)
sword.Material = Enum.Material.Metal
sword.CanCollide = false

local weld = Instance.new("Weld", sword)
weld.Part0 = rArm
weld.Part1 = sword
weld.C0 = CFrame.new(0,-1.5,0)

-- CONTROLE
local busy = false
local function waitFrames(n)
    for i=1,n do task.wait() end
end

-- GOLPE LEVE
local function light()
    if busy then return end
    busy = true
    for i=1,10 do
        weld.C0 *= CFrame.Angles(0, math.rad(12), 0)
        waitFrames(1)
    end
    busy = false
end

-- GOLPE PESADO
local function heavy()
    if busy then return end
    busy = true
    for i=1,6 do
        weld.C0 *= CFrame.Angles(math.rad(-10),0,0)
        waitFrames(1)
    end
    for i=1,6 do
        weld.C0 *= CFrame.Angles(math.rad(20),0,0)
        waitFrames(1)
    end
    busy = false
end

-- COMBO
local function combo()
    if busy then return end
    busy = true
    for hit=1,3 do
        for i=1,6 do
            weld.C0 *= CFrame.Angles(0,math.rad(15),0)
            waitFrames(1)
        end
        waitFrames(5)
    end
    busy = false
end

-- FINALIZAÇÃO
local function finisher()
    if busy then return end
    busy = true

    local target
    for _,v in pairs(workspace:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v ~= char then
            target = v
            break
        end
    end
    if not target then busy=false return end

    local thrp = target:FindFirstChild("HumanoidRootPart")
    local th = target:FindFirstChild("Humanoid")
    if not thrp then busy=false return end

    hrp.CFrame = thrp.CFrame * CFrame.new(0,0,-2)

    -- estocada
    for i=1,10 do
        weld.C0 *= CFrame.new(0,0,-0.2)
        waitFrames(1)
    end

    waitFrames(15)

    -- chute
    local bv = Instance.new("BodyVelocity", thrp)
    bv.Velocity = hrp.CFrame.LookVector * 90 + Vector3.new(0,30,0)
    bv.MaxForce = Vector3.new(1e6,1e6,1e6)
    task.delay(0.3,function() bv:Destroy() end)

    th.Health = 0
    busy = false
end

-- HUD
local gui = Instance.new("ScreenGui", plr.PlayerGui)

local function button(txt,y,func)
    local b = Instance.new("TextButton", gui)
    b.Size = UDim2.new(0,180,0,40)
    b.Position = UDim2.new(0,20,0,y)
    b.Text = txt
    b.BackgroundColor3 = Color3.fromRGB(25,25,25)
    b.TextColor3 = Color3.new(1,1,1)
    b.MouseButton1Click:Connect(func)
end

button("Golpe Leve",300,light)
button("Golpe Pesado",350,heavy)
button("Combo",400,combo)
button("Finalização",450,finisher)

print("RETRO SLASHER CARREGADO")
