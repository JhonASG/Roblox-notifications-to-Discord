--!strict
local HttpService = game:GetService("HttpService")

export type DiscordService = {
	SendMessage: (webhookUrl: string, content: string | { [string]: any }) -> (boolean, string?),
}

local DiscordService = {}

-- Constants
local PROXY_URL_PATTERN = "https://webhook.lewisakura.moe/"
local DISCORD_URL_PATTERN = "https://discord.com/"
local DISCORD_APP_URL_PATTERN = "https://discordapp.com/"
local MAX_RETRIES = 3

--- Sends a message to a Discord webhook using the Hyra proxy with retries.
--- @param webhookUrl string The original Discord webhook URL.
--- @param content string | table The content to send. Can be a string message or a table representing an embed.
--- @return boolean success, string? error
function DiscordService.SendMessage(webhookUrl: string, content: string | { [string]: any }): (boolean, string?)
	-- Validate inputs
	if type(webhookUrl) ~= "string" or webhookUrl == "" then
		return false, "Invalid webhookUrl"
	end

	-- Sanitize URL: Remove whitespace
	webhookUrl = webhookUrl:gsub("%s+", "")

	-- Replace discord.com with Hyra proxy
	local proxiedUrl = webhookUrl
	if proxiedUrl:find(DISCORD_URL_PATTERN) then
		proxiedUrl = proxiedUrl:gsub(DISCORD_URL_PATTERN:gsub("%.", "%%."), PROXY_URL_PATTERN)
	elseif proxiedUrl:find(DISCORD_APP_URL_PATTERN) then
		proxiedUrl = proxiedUrl:gsub(DISCORD_APP_URL_PATTERN:gsub("%.", "%%."), PROXY_URL_PATTERN)
	end
	
	-- If the URL doesn't look like a proxied URL or a discord URL, we might have an issue, 
	-- but we'll try to send it anyway in case it's a pre-formatted proxy.

	-- Prepare the payload
	local payload
	if type(content) == "string" then
		payload = { content = content }
	elseif type(content) == "table" then
		payload = content
	else
		return false, "Invalid content type"
	end

	local encodedPayload
	local success, jsonError = pcall(function()
		encodedPayload = HttpService:JSONEncode(payload)
	end)

	if not success then
		return false, "JSON Encode failed: " .. tostring(jsonError)
	end

	-- Send the request with retries
	local lastError
	for i = 1, MAX_RETRIES do
		local requestSuccess, response = pcall(function()
			return HttpService:PostAsync(proxiedUrl, encodedPayload)
		end)

		if requestSuccess then
			return true, nil
		else
			lastError = tostring(response)
			-- Verify if it's a DNS error specifically
			if lastError:find("DnsResolve") or lastError:find("ConnectFail") then
				warn(string.format("[DiscordService] Attempt %d failed: DNS/Connection error to %s.", i, proxiedUrl))
			else
				-- If it's a 4xx or 5xx that isn't transient, maybe we shouldn't retry? 
				-- But for simplicity and robustness against 500s, we retry.
				warn(string.format("[DiscordService] Attempt %d failed: %s", i, lastError))
			end
			task.wait(1) -- Wait 1 second before retrying
		end
	end

	return false, "Failed after " .. MAX_RETRIES .. " attempts. Last error: " .. tostring(lastError)
end

return DiscordService