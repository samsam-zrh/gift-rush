-- Player readiness gates entry; optional textures load through the engine normally.
local Players=game:GetService('Players')
local RS=game:GetService('ReplicatedStorage')
local p=Players.LocalPlayer
local playerGui=p:WaitForChild('PlayerGui')
script.Parent:RemoveDefaultLoadingScreen()
local legacy=playerGui:WaitForChild('Loading',10)
if legacy then legacy:Destroy() end
local gui=Instance.new('ScreenGui');gui.Name='GiftRushLoading';gui.DisplayOrder=20;gui.Parent=playerGui
local text=Instance.new('TextLabel');text.AnchorPoint=Vector2.new(.5,.5);text.Position=UDim2.fromScale(.5,.5);text.Size=UDim2.fromOffset(300,70);text.BackgroundColor3=Color3.fromRGB(255,248,229);text.TextColor3=Color3.fromRGB(38,27,57);text.Font=Enum.Font.GothamBold;text.TextSize=18;text.Text='On prépare les cadeaux…';text.Parent=gui
local corner=Instance.new('UICorner');corner.CornerRadius=UDim.new(0,16);corner.Parent=text
while not p:GetAttribute('loaded') or not RS:FindFirstChild('GiftRush') or not RS.GiftRush:FindFirstChild('Request') do task.wait(.1) end
shared.gameLoaded=true
gui:Destroy()
