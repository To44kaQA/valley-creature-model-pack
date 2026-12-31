-- Local, reusable preview controller for a Roblox ViewportFrame.
-- Only one clone is kept alive at a time. Source models are never modified.
local Gallery = {}
Gallery.__index = Gallery

function Gallery.new(viewport)
	assert(viewport:IsA("ViewportFrame"), "Expected a ViewportFrame")
	local world = Instance.new("WorldModel")
	world.Name = "PreviewWorld"
	world.Parent = viewport
	local camera = Instance.new("Camera")
	camera.Name = "PreviewCamera"
	camera.FieldOfView = 42
	camera.Parent = viewport
	viewport.CurrentCamera = camera
	viewport.Ambient = Color3.fromRGB(165, 165, 185)
	viewport.LightColor = Color3.fromRGB(255, 239, 220)
	viewport.LightDirection = Vector3.new(-1, -1, -0.7)
	return setmetatable({viewport = viewport, world = world, camera = camera,
		model = nil, radius = 1, angle = math.rad(30), elevation = math.rad(12), zoom = 1}, Gallery)
end

function Gallery:clear()
	if self.model then self.model:Destroy(); self.model = nil end
end

function Gallery:frame()
	local aspect = self.viewport.AbsoluteSize.X/math.max(1, self.viewport.AbsoluteSize.Y)
	local vfov = math.rad(self.camera.FieldOfView/2)
	local hfov = math.atan(math.tan(vfov)*math.max(0.2, aspect))
	local distance = self.radius / math.sin(math.min(vfov, hfov)) * 1.12 * self.zoom
	local horizontal = distance * math.cos(self.elevation)
	local eye = Vector3.new(horizontal*math.sin(self.angle), distance*math.sin(self.elevation), horizontal*math.cos(self.angle))
	self.camera.CFrame = CFrame.lookAt(eye, Vector3.zero)
end

function Gallery:show(source)
	assert(source:IsA("Model"), "Expected a Model")
	self:clear()
	local copy = source:Clone()
	local partCount, jointCount = 0, 0
	for _, object in ipairs(copy:GetDescendants()) do
		if object:IsA("BaseScript") or object:IsA("ModuleScript") then
			object:Destroy()
		elseif object:IsA("BasePart") then
			partCount += 1
			object.Anchored = true
			object.CanCollide = false
			object.CanTouch = false
			object.CanQuery = false
		elseif object:IsA("JointInstance") then
			jointCount += 1
		end
	end
	if partCount == 0 then
		copy:Destroy()
		return nil, "No BaseParts found"
	end
	copy.Parent = self.world
	local bounds, size = copy:GetBoundingBox()
	copy:PivotTo(CFrame.new(-bounds.Position) * copy:GetPivot())
	self.model = copy
	self.radius = math.max(0.5, size.Magnitude/2)
	self.angle = math.rad(30)
	self.zoom = 1
	self:frame()
	return {name = source.Name, parts = partCount, joints = jointCount, size = size}
end

function Gallery:rotate(radians)
	self.angle = (self.angle + radians) % (math.pi*2)
	if self.model then self:frame() end
end

function Gallery:setZoom(value)
	self.zoom = math.clamp(value, 0.65, 2.5)
	if self.model then self:frame() end
end

function Gallery:destroy()
	self:clear()
	if self.viewport.CurrentCamera == self.camera then self.viewport.CurrentCamera = nil end
	self.camera:Destroy()
	self.world:Destroy()
end

return Gallery
