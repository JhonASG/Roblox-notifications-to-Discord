--Services
local Players = game:GetService('Players')

--Variables
local GameManager = {}

--Function
function GameManager.GetIfIsAPlayer(raycastResult)
	if not raycastResult then return end
	if not raycastResult.Parent then return end
	if not raycastResult.Parent.Parent then return end
	local isPlayer
	
	if raycastResult.Parent.Parent.Name == "Workspace" then
		isPlayer = Players:FindFirstChild(raycastResult.Parent.Name)
	else
		isPlayer = Players:FindFirstChild(raycastResult.Parent.Parent.Name)
	end

	return isPlayer
end

return GameManager