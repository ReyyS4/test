-- Potent RobRun loader. Replace USER/REPO/BRANCH with your GitHub details.
local SCRIPT_URL = "https://raw.githubusercontent.com/USER/REPO/BRANCH/main.lua"

local response = request({ Url = SCRIPT_URL .. "?t=" .. os.time(), Method = "GET" })
if not response or response.StatusCode ~= 200 then
	return warn("Failed to download script: " .. tostring(response and response.StatusCode))
end

local compiled, compileError = loadstring(response.Body)
if not compiled then
	return warn("Failed to compile script: " .. tostring(compileError))
end

compiled()
