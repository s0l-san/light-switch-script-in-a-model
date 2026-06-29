local model = script.Parent.Parent
local switch = script.Parent
local light = model:FindFirstChild("Light")
local clickdetector = Instance.new("ClickDetector", switch)
local counter = 0
local function green()
	local Lights = Instance.new("PointLight")
	Lights.Name = "Lightt"
	Lights.Parent = light
	Lights.Range = 24
	switch.Color = Color3.fromRGB(0, 255, 0)
	switch.Material = "Neon"
	counter += 1
	return Lights
end
local function red()
	local lightt = light:FindFirstChild("Lightt")
	lightt:Destroy()
	switch.Color = Color3.fromRGB(255, 0, 4)
	counter -= 1
end
clickdetector.MouseClick:Connect(function()
	if counter >= 1 then
		red()
	end
	green()

	print("button clicked")
	task.wait(1)

	return red()
end)
