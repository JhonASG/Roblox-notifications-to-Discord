--!strict
local Workspace = game:GetService("Workspace")
local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--Folder Modules
local folderModulesRS = ReplicatedStorage:WaitForChild("Modules")
--Script Modules
local discordServiceModule = ServerScriptService:WaitForChild("DiscordService")
local gameModule = folderModulesRS:WaitForChild("GameModule")
--Modules
local DiscordService = require(discordServiceModule)
local GameManager = require(gameModule)

-- Configuration
-- TODO: Replace with the actual Webhook URL provided by the user
local WEBHOOK_URL = "https://discord.com/api/webhooks/1449524611845984287/kKXZfhbUcHL5IhFvzFioP49w6cqI68HPFYNCDXZxrNegMr5eic-3aCDGTzump8Y3JjUd"
local PART_NAME = "SendNotification"
local COOLDOWN = 10 -- Seconds between notifications

local lastTrigger = 0

--- Trigger the discord notification
local function triggerNotification(player: Player)
	local currentTime = os.time()
	if currentTime - lastTrigger < COOLDOWN then
		return -- Cooldown active
	end

	lastTrigger = currentTime
	
	print("Sending notification for player: " .. player.Name)

	local success, err = DiscordService.SendMessage(WEBHOOK_URL, {
		content = "Notification triggered by " .. player.Name,
		embeds = {
			{
				title = "Notification Alert",
				description = "Player **" .. player.Name .. "** touched the notification part.",
				color = 5814783, -- Blurple
				timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
			}
		}
	})

	if success then
		print("Notification sent successfully.")
	else
		warn("Failed to send notification: " .. tostring(err))
	end
end

--- Handle the part touch event
local function onPartTouched(hit: BasePart, part: BasePart)
	local player = GameManager.GetIfIsAPlayer(hit)
	if player then
		triggerNotification(player)
	end
end

-- Initialize Listeners
local function initialize()
	-- Look for the part in Workspace
	local part = Workspace:FindFirstChild(PART_NAME)
	
	if part and part:IsA("BasePart") then
		part.Touched:Connect(function(hit)
			onPartTouched(hit, part)
		end)
		print("Connected to " .. PART_NAME)
	else
		warn("Part '" .. PART_NAME .. "' not found in Workspace.")
		-- Helper to connect if it's added later (streaming enabled or dynamic loading)
		Workspace.ChildAdded:Connect(function(child)
			if child.Name == PART_NAME and child:IsA("BasePart") then
				child.Touched:Connect(function(hit)
					onPartTouched(hit, child)
				end)
				print("Connected to " .. PART_NAME .. " (late binding)")
			end
		end)
	end
end

initialize()