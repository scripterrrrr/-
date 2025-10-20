local P = game.Players.LocalPlayer
local PG = P:WaitForChild("PlayerGui")
local RS = game:GetService("RunService")
local A = "DStep"
local H = 200 
local D = false 
local h = 0 
local OC = nil 

local C = Instance.new("ScreenGui")
C.Parent = PG

local T = Instance.new("TextButton")
T.Name = "Desync"
T.Size = UDim2.new(0, 150, 0, 50)
T.Position = UDim2.new(0.8, -75, 0.9, -25) 
T.TextColor3 = Color3.fromRGB(255, 255, 255)
T.Text = "Desync" 
T.Font = Enum.Font.SourceSansBold
T.TextSize = 20
T.Parent = C

local function R(dt)
 h = h + dt * 0.1 
 if h >= 1 then
 h = 0
 end
 T.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
end

RS:BindToRenderStep("RStep", Enum.RenderPriority.Camera.Value + 1, R)

local function loop()
 if not D or not P.Character or not P.Character:FindFirstChild("HumanoidRootPart") then return end

 local HRP = P.Character.HumanoidRootPart
 if not HRP then return end

 local UC = OC - Vector3.new(0, H, 0)

 pcall(function()
 HRP.CFrame = UC
 end)

 HRP.CFrame = OC
end

local function stop()
 if RS:IsBound(A) then
 RS:UnbindFromRenderStep(A)
 end
 D = false

 local char = P.Character
 if char and char:FindFirstChild("HumanoidRootPart") then
 char.HumanoidRootPart.Anchored = false 
 end
 T.Text = "Desync"
end

local function start(char)
 if D then return end 

 local HRP = char:WaitForChild("HumanoidRootPart", 5)
 if not HRP then return end

 D = true 
 OC = HRP.CFrame.Position
 HRP.Anchored = true

 RS:BindToRenderStep(A, Enum.RenderPriority.Heartbeat.Value, loop)
 T.Text = "Active"
end

T.MouseButton1Click:Connect(function()
 if D then
 stop()
 else
 start(P.Character or P.CharacterAdded:Wait())
 end
end)

P.CharacterAdded:Connect(function(char)
 if D then
 stop() 
 wait(0.5) 
 start(char)
 end
end)
