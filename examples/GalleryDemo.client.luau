-- LocalScript: install under StarterPlayerScripts in a clean test place.
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Gallery = require(RS:WaitForChild("ValleyModelTools"):WaitForChild("ModelGallery"))
local folder = RS:WaitForChild("ValleyCreatureModels")
local names = {["Small-Guardian"]="Малый страж",["Shard-Golem"]="Осколок",
	Marionette="Марионетка",["Marsh-Shadow"]="Болотная тень"}
local models = {}
for _, m in ipairs(folder:GetChildren()) do
	if m:IsA("Model") then table.insert(models, m) end
end
table.sort(models, function(a,b) return a.Name < b.Name end)
assert(#models > 0, "Import at least one model into ValleyCreatureModels")

local gui = Instance.new("ScreenGui")
gui.Name = "ValleyGallery"
gui.ResetOnSpawn = false
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
local shell = Instance.new("Frame")
shell.AnchorPoint = Vector2.new(.5,.5)
shell.Position = UDim2.fromScale(.5,.5)
shell.Size = UDim2.fromScale(.92,.88)
shell.BackgroundColor3 = Color3.fromRGB(19,25,40)
shell.Parent = gui
Instance.new("UICorner",shell).CornerRadius = UDim.new(0,12)
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-24,0,42)
title.Position = UDim2.fromOffset(12,4)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(245,229,188)
title.TextScaled = true
title.Parent = shell
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1,-24,0,32)
info.Position = UDim2.new(0,12,1,-86)
info.BackgroundTransparency = 1
info.Font = Enum.Font.Gotham
info.TextColor3 = Color3.fromRGB(205,218,235)
info.TextScaled = true
info.Parent = shell
local viewport = Instance.new("ViewportFrame")
viewport.Size = UDim2.new(1,-24,1,-146)
viewport.Position = UDim2.fromOffset(12,50)
viewport.BackgroundColor3 = Color3.fromRGB(39,44,59)
viewport.Parent = shell
Instance.new("UICorner",viewport).CornerRadius = UDim.new(0,8)
local controls = Instance.new("Frame")
controls.Size = UDim2.new(1,-24,0,44)
controls.Position = UDim2.new(0,12,1,-48)
controls.BackgroundTransparency = 1
controls.Parent = shell
local layout = Instance.new("UIListLayout",controls)
layout.FillDirection = Enum.FillDirection.Horizontal
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Padding = UDim.new(0,6)
local function button(label, callback)
	local b=Instance.new("TextButton")
	b.Text=label; b.Font=Enum.Font.GothamBold; b.TextScaled=true
	b.TextColor3=Color3.new(1,1,1)
	b.BackgroundColor3=Color3.fromRGB(50,69,96)
	b.Size=UDim2.new(.19,-4,1,0)
	b.Parent=controls
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
	b.Activated:Connect(callback)
	return b
end
local gallery = Gallery.new(viewport)
local i=1
local autoRotate=true
local function show()
	local result, err = gallery:show(models[i])
	title.Text = names[models[i].Name] or models[i].Name
	if not result then info.Text = err; return end
	info.Text = string.format("%d / %d  •  %d деталей  •  %d соединений",i,#models,result.parts,result.joints)
end
button("‹",function() i=(i-2)%#models+1;show() end)
button("›",function() i=i%#models+1;show() end)
button("−",function() gallery:setZoom(gallery.zoom*1.15) end)
button("+",function() gallery:setZoom(gallery.zoom/1.15) end)
local rotateButton
rotateButton=button("Спин",function()
	autoRotate=not autoRotate
	rotateButton.Text=autoRotate and "Спин" or "Стоп"
end)
local connection=RunService.RenderStepped:Connect(function(dt)
	if autoRotate then gallery:rotate(math.min(dt,.1)*.35) end
end)
local resizeConnection=viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
	if gallery.model then gallery:frame() end
end)
gui.Destroying:Connect(function()
	connection:Disconnect()
	resizeConnection:Disconnect()
	gallery:destroy()
end)
show()
