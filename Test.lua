local part = script.Parent
local FLING_POWER = 2500

part.Touched:Connect(function(hit)
	local character = hit.Parent
	if not character then return end

	local humanoid = character:FindFirstChild("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")

	if humanoid and root then
		local direction = (root.Position - part.Position).Unit
		local impulse = (direction + Vector3.new(0, 0.75, 0)).Unit * FLING_POWER * root.AssemblyMass

		root:ApplyImpulse(impulse)
	end
end)
