if _G.loading and _G.atlas and _G.atlas.Parent then
    return
end
_G.loading = true

if type(getthreadidentity) ~= "function" or getthreadidentity() < 8 then
    local starterGui = game:GetService("StarterGui")
    local safeStarterGui = if type(cloneref) == "function" then cloneref(starterGui) else starterGui
    safeStarterGui:SetCore("SendNotification", {
        Title = "Warning",
        Text = "Your executor is not supported.",
        Duration = 10,
    })
    _G.loading = false
    return
end

local repoRaw = "https://raw.githubusercontent.com/Mhna3112/atlas-bss-by-mhna/main/"

if type(isfile) == "function" and type(writefile) == "function" then
    local okPhoto, hasPhoto = pcall(isfile, "AtlasPhoto.jpg")
    if not okPhoto or not hasPhoto then
        local okDl, photoData = pcall(function()
            return game:HttpGet(repoRaw .. "AtlasPhoto.jpg")
        end)
        if okDl and type(photoData) == "string" and #photoData > 0 then
            pcall(writefile, "AtlasPhoto.jpg", photoData)
        end
    end
end

local localPaths = {
    "01_AtlasBSS_Main.lua",
    "final Atlas bss/01_AtlasBSS_Main.lua",
}

local source = nil
if type(isfile) == "function" and type(readfile) == "function" then
    for _, path in ipairs(localPaths) do
        local ok, exists = pcall(isfile, path)
        if ok and exists then
            local readOk, content = pcall(readfile, path)
            if readOk and type(content) == "string" and #content > 0 then
                source = content
                break
            end
        end
    end
end

if not source then
    local ok, remote = pcall(function()
        return game:HttpGet(repoRaw .. "01_AtlasBSS_Main.lua")
    end)
    if not ok or type(remote) ~= "string" or #remote == 0 then
        _G.loading = false
        error("Atlas BSS: failed to fetch remote script")
    end
    source = remote
end

local chunk, compileErr = loadstring(source)
if type(chunk) ~= "function" then
    _G.loading = false
    error("Atlas BSS: failed to compile main script: " .. tostring(compileErr))
end

local runOk, runErr = pcall(chunk)
if not runOk then
    _G.loading = false
    error(runErr)
end
