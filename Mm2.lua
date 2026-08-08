```
-- MM2 Hitbox + ESP + Silent Aim (Sheriff only) - Full optimized
local player = game.Players.LocalPlayer
local rs = game:GetService("RunService")
local players = game:GetService("Players")
local uis = game:GetService("UserInputService")

local gui = Instance.new("ScreenGui")
gui.Name = "MM2Tools"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

-- Main frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 320)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -160)
mainFrame.BackgroundColor3 = Color3.fromRGB(20,20,20)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = gui

local titleBar = Instance.new("TextButton")
titleBar.Size = UDim2.new(1, 0, 0, 25)
titleBar.Position = UDim2.new(0,0,0,0)
titleBar.BackgroundColor3 = Color3.fromRGB(40,40,40)
titleBar.Text = "MM2 Tools [Click to hide]"
titleBar.TextColor3 = Color3.fromRGB(255,255,255)
titleBar.TextScaled = true
titleBar.Font = Enum.Font.SourceSansBold
titleBar.Parent = mainFrame

local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -25)
content.Position = UDim2.new(0, 0, 0, 25)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Size slider
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(0.3, 0, 0, 20)
sizeLabel.Position = UDim2.new(0.05, 0, 0.03, 0)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Size: 1.5"
sizeLabel.TextColor3 = Color3.fromRGB(200,200,200)
sizeLabel.TextScaled = true
sizeLabel.Font = Enum.Font.SourceSans
sizeLabel.Parent = content

local sizeSlider = Instance.new("TextBox")
sizeSlider.Size = UDim2.new(0.5, 0, 0, 20)
sizeSlider.Position = UDim2.new(0.4, 0, 0.03, 0)
sizeSlider.BackgroundColor3 = Color3.fromRGB(60,60,60)
sizeSlider.Text = "1.5"
sizeSlider.TextColor3 = Color3.fromRGB(255,255,255)
sizeSlider.TextScaled = true
sizeSlider.Font = Enum.Font.SourceSans
sizeSlider.ClearTextOnFocus = false
sizeSlider.Parent = content

-- Silent Aim FOV circle size
local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(0.3, 0, 0, 20)
fovLabel.Position = UDim2.new(0.05, 0, 0.16, 0)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "FOV: 200"
fovLabel.TextColor3 = Color3.fromRGB(200,200,200)
fovLabel.TextScaled = true
fovLabel.Font = Enum.Font.SourceSans
fovLabel.Parent = content

local fovSlider = Instance.new("TextBox")
fovSlider.Size = UDim2.new(0.5, 0, 0, 20)
fovSlider.Position = UDim2.new(0.4, 0, 0.16, 0)
fovSlider.BackgroundColor3 = Color3.fromRGB(60,60,60)
fovSlider.Text = "200"
fovSlider.TextColor3 = Color3.fromRGB(255,255,255)
fovSlider.TextScaled = true
fovSlider.Font = Enum.Font.SourceSans
fovSlider.ClearTextOnFocus = false
fovSlider.Parent = content

-- RGB sliders
local rSlider = Instance.new("TextBox")
rSlider.Size = UDim2.new(0.25, 0, 0, 18)
rSlider.Position = UDim2.new(0.05, 0, 0.29, 0)
rSlider.BackgroundColor3 = Color3.fromRGB(200,50,50)
rSlider.Text = "255"
rSlider.TextColor3 = Color3.fromRGB(255,255,255)
rSlider.TextScaled = true
rSlider.Font = Enum.Font.SourceSans
rSlider.ClearTextOnFocus = false
rSlider.Parent = content

local gSlider = Instance.new("TextBox")
gSlider.Size = UDim2.new(0.25, 0, 0, 18)
gSlider.Position = UDim2.new(0.37, 0, 0.29, 0)
gSlider.BackgroundColor3 = Color3.fromRGB(50,200,50)
gSlider.Text = "0"
gSlider.TextColor3 = Color3.fromRGB(255,255,255)
gSlider.TextScaled = true
gSlider.Font = Enum.Font.SourceSans
gSlider.ClearTextOnFocus = false
gSlider.Parent = content

local bSlider = Instance.new("TextBox")
bSlider.Size = UDim2.new(0.25, 0, 0, 18)
bSlider.Position = UDim2.new(0.69, 0, 0.29, 0)
bSlider.BackgroundColor3 = Color3.fromRGB(50,50,200)
bSlider.Text = "0"
bSlider.TextColor3 = Color3.fromRGB(255,255,255)
bSlider.TextScaled = true
bSlider.Font = Enum.Font.SourceSans
bSlider.ClearTextOnFocus = false
bSlider.Parent = content

-- ESP type selector
local espTypeLabel = Instance.new("TextLabel")
espTypeLabel.Size = UDim2.new(0.3, 0, 0, 18)
espTypeLabel.Position = UDim2.new(0.05, 0, 0.43, 0)
espTypeLabel.BackgroundTransparency = 1
espTypeLabel.Text = "ESP: Box"
espTypeLabel.TextColor3 = Color3.fromRGB(200,200,200)
espTypeLabel.TextScaled = true
espTypeLabel.Font = Enum.Font.SourceSans
espTypeLabel.Parent = content

local espTypeBtn = Instance.new("TextButton")
espTypeBtn.Size = UDim2.new(0.4, 0, 0, 22)
espTypeBtn.Position = UDim2.new(0.4, 0, 0.42, 0)
espTypeBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
espTypeBtn.Text = "Box"
espTypeBtn.TextColor3 = Color3.fromRGB(255,255,255)
espTypeBtn.TextScaled = true
espTypeBtn.Font = Enum.Font.SourceSansBold
espTypeBtn.Parent = content

-- Toggles
local outlineBtn = Instance.new("TextButton")
outlineBtn.Size = UDim2.new(0.28, 0, 0, 22)
outlineBtn.Position = UDim2.new(0.05, 0, 0.56, 0)
outlineBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
outlineBtn.Text = "Vis ON"
outlineBtn.TextColor3 = Color3.fromRGB(255,255,255)
outlineBtn.TextScaled = true
outlineBtn.Font = Enum.Font.SourceSansBold
outlineBtn.Parent = content

local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0.28, 0, 0, 22)
espBtn.Position = UDim2.new(0.36, 0, 0.56, 0)
espBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
espBtn.Text = "ESP ON"
espBtn.TextColor3 = Color3.fromRGB(255,255,255)
espBtn.TextScaled = true
espBtn.Font = Enum.Font.SourceSansBold
espBtn.Parent = content

local silentBtn = Instance.new("TextButton")
silentBtn.Size = UDim2.new(0.28, 0, 0, 22)
silentBtn.Position = UDim2.new(0.67, 0, 0.56, 0)
silentBtn.BackgroundColor3 = Color3.fromRGB(70,70,70)
silentBtn.Text = "Silent OFF"
silentBtn.TextColor3 = Color3.fromRGB(255,255,255)
silentBtn.TextScaled = true
silentBtn.Font = Enum.Font.SourceSansBold
silentBtn.Parent = content

-- FOV circle color (separate RGB for FOV)
local fovRLabel = Instance.new("TextLabel")
fovRLabel.Size = UDim2.new(0.08, 0, 0, 16)
fovRLabel.Position = UDim2.new(0.05, 0, 0.7, 0)
fovRLabel.BackgroundTransparency = 1
fovRLabel.Text = "R"
fovRLabel.TextColor3 = Color3.fromRGB(255,0,0)
fovRLabel.TextScaled = true
fovRLabel.Font = Enum.Font.SourceSansBold
fovRLabel.Parent = content

local fovR = Instance.new("TextBox")
fovR.Size = UDim2.new(0.15, 0, 0, 16)
fovR.Position = UDim2.new(0.12, 0, 0.7, 0)
fovR.BackgroundColor3 = Color3.fromRGB(60,60,60)
fovR.Text = "255"
fovR.TextColor3 = Color3.fromRGB(255,255,255)
fovR.TextScaled = true
fovR.Font = Enum.Font.SourceSans
fovR.ClearTextOnFocus = false
fovR.Parent = content

local fovGLabel = Instance.new("TextLabel")
fovGLabel.Size = UDim2.new(0.08, 0, 0, 16)
fovGLabel.Position = UDim2.new(0.32, 0, 0.7, 0)
fovGLabel.BackgroundTransparency = 1
fovGLabel.Text = "G"
fovGLabel.TextColor3 = Color3.fromRGB(0,255,0)
fovGLabel.TextScaled = true
fovGLabel.Font = Enum.Font.SourceSansBold
fovGLabel.Parent = content

local fovG = Instance.new("TextBox")
fovG.Size = UDim2.new(0.15, 0, 0, 16)
fovG.Position = UDim2.new(0.39, 0, 0.7, 0)
fovG.BackgroundColor3 = Color3.fromRGB(60,60,60)
fovG.Text = "0"
fovG.TextColor3 = Color3.fromRGB(255,255,255)
fovG.TextScaled = true
fovG.Font = Enum.Font.SourceSans
fovG.ClearTextOnFocus = false
fovG.Parent = content

local fovBLabel = Instance.new("TextLabel")
fovBLabel.Size = UDim2.new(0.08, 0, 0, 16)
fovBLabel.Position = UDim2.new(0.59, 0, 0.7, 0)
fovBLabel.BackgroundTransparency = 1
fovBLabel.Text = "B"
fovBLabel.TextColor3 = Color3.fromRGB(0,0,255)
fovBLabel.TextScaled = true
fovBLabel.Font = Enum.Font.SourceSansBold
fovBLabel.Parent = content

local fovB = Instance.new("TextBox")
fovB.Size = UDim2.new(0.15, 0, 0, 16)
fovB.Position = UDim2.new(0.66, 0, 0.7, 0)
fovB.BackgroundColor3 = Color3.fromRGB(60,60,60)
fovB.Text = "0"
fovB.TextColor3 = Color3.fromRGB(255,255,255)
fovB.TextScaled = true
fovB.Font = Enum.Font.SourceSans
fovB.ClearTextOnFocus = false
fovB.Parent = content

-- Reset
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(0.2, 0, 0, 22)
resetBtn.Position = UDim2.new(0.4, 0, 0.88, 0)
resetBtn.BackgroundColor3 = Color3.fromRGB(120,30,30)
resetBtn.Text = "Reset"
resetBtn.TextColor3 = Color3.fromRGB(255,255,255)
resetBtn.TextScaled = true
resetBtn.Font = Enum.Font.SourceSansBold
resetBtn.Parent = content

-- State
local size = 1.5
local r = 255; local g = 0; local b = 0
local fovR_val = 255; local fovG_val = 0; local fovB_val = 0
local fovSize = 200
local hitboxVis = true
local espEnabled = true
local silentEnabled = false
local espType = 1 -- 1=Box, 2=Circle, 3=Full, 4=Outline
local espTypes = {"Box", "Circle", "Full", "Outline"}

-- ESP storage
local espObjects = {}
local fovCircle = nil

-- Create FOV circle
local function createFOVCircle()
    if fovCircle then fovCircle:Destroy() end
    local circle = Instance.new("SelectionBox")
    circle.Color3 = Color3.fromRGB(fovR_val, fovG_val, fovB_val)
    circle.LineThickness = 0.03
    circle.Transparency = 0.4
    circle.Parent = gui
    fovCircle = circle
    return circle
end

local function updateFOVCircle()
    if not fovCircle then createFOVCircle() end
    if not silentEnabled then
        if fovCircle then fovCircle.Visible = false end
        return
    end
    if fovCircle then
        fovCircle.Color3 = Color3.fromRGB(fovR_val, fovG_val, fovB_val)
        fovCircle.Visible = true
        -- Attach to mouse or center screen
        local mouse = player:GetMouse()
        if mouse then
            fovCircle.Adornee = nil
            fovCircle.Size = UDim2.new(0, fovSize, 0, fovSize)
            fovCircle.Position = UDim2.new(0, mouse.X - fovSize/2, 0, mouse.Y - fovSize/2)
        end
    end
end

local function clearESP()
    for plr, obj in pairs(espObjects) do
        if obj then obj:Destroy() end
    end
    espObjects = {}
end

local function createESP(plr, type)
    if espObjects[plr] then 
        espObjects[plr]:Destroy()
        espObjects[plr] = nil
    end
    if not plr.Character then return end
    
    local obj
    if type == 1 then -- Box
        obj = Instance.new("SelectionBox")
        obj.Adornee = plr.Character
        obj.Color3 = Color3.fromRGB(r,g,b)
        obj.LineThickness = 0.06
        obj.Transparency = 0.2
    elseif type == 2 then -- Circle (sphere)
        obj = Instance.new("SphereHandleAdornment")
        obj.Adornee = plr.Character
        obj.Color3 = Color3.fromRGB(r,g,b)
        obj.Radius = 2.5
        obj.Transparency = 0.3
    elseif type == 3 then -- Full (box + highlight)
        obj = Instance.new("SelectionBox")
        obj.Adornee = plr.Character
        obj.Color3 = Color3.fromRGB(r,g,b)
        obj.LineThickness = 0.1
        obj.Transparency = 0.0
    elseif type == 4 then -- Outline only (wireframe)
        obj = Instance.new("SelectionBox")
        obj.Adornee = plr.Character
        obj.Color3 = Color3.fromRGB(r,g,b)
        obj.LineThickness = 0.03
        obj.Transparency = 0.6
    end
    if obj then
        obj.Parent = gui
        espObjects[plr] = obj
    end
end

local function removeESP(plr)
    if espObjects[plr] then
        espObjects[plr]:Destroy()
        espObjects[plr] = nil
    end
end

local function isSheriff(plr)
    if plr ~= player then return false end
    if not plr.Character then return false end
    for _, v in ipairs(plr.Character:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("gun") or v.Name:lower():find("pistol") or v.Name:lower():find("revolver")) then
            return true
        end
    end
    for _, v in ipairs(plr.Backpack:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("gun") or v.Name:lower():find("pistol") or v.Name:lower():find("revolver")) then
            return true
        end
    end
    return false
end

local function isMurderer(plr)
    if plr == player then return false end
    if not plr.Character then return false end
    for _, v in ipairs(plr.Character:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("knife") or v.Name:lower():find("dagger") or v.Name:lower():find("blade") or v.Name:lower():find("scythe")) then
            return true
        end
    end
    for _, v in ipairs(plr.Backpack:GetChildren()) do
        if v:IsA("Tool") and (v.Name:lower():find("knife") or v.Name:lower():find("dagger") or v.Name:lower():find("blade") or v.Name:lower():find("scythe")) then
            return true
        end
    end
    return false
end

-- Silent Aim: find nearest murderer in FOV
local function getNearestMurderer()
    if not silentEnabled then return nil end
    if not isSheriff(player) then return nil end
    local mouse = player:GetMouse()
    if not mouse then return nil end
    local center = Vector2.new(mouse.X, mouse.Y)
    local nearest = nil
    local nearestDist = fovSize/2
    
    for _, plr in ipairs(players:GetPlayers()) do
        if isMurderer(plr) and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                local pos, onScreen = camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if dist < nearestDist then
                        nearestDist = dist
                        nearest = plr
                    end
                end
            end
        end
    end
    return nearest
end

-- Override mouse aiming
local camera = workspace.CurrentCamera
local oldGetMouse = player.GetMouse
local function hookMouse()
    if not silentEnabled then return end
    local target = getNearestMurderer()
    if target and target.Character then
        local head = target.Character:FindFirstChild("Head")
        if head then
            local pos, onScreen = camera:WorldToViewportPoint(head.Position)
            if onScreen then
                -- Move mouse to target (silent)
                mousemove(pos.X, pos.Y)
            end
        end
    end
end

-- Main loop
rs.RenderStepped:Connect(function()
    local colorRGB = Color3.fromRGB(r,g,b)
    local fovColorRGB = Color3.fromRGB(fovR_val, fovG_val, fovB_val)
    
    -- Update FOV circle
    if silentEnabled and isSheriff(player) then
        if not fovCircle then createFOVCircle() end
        local mouse = player:GetMouse()
        if mouse and fovCircle then
            fovCircle.Visible = true
            fovCircle.Color3 = fovColorRGB
            fovCircle.Size = UDim2.new(0, fovSize, 0, fovSize)
            fovCircle.Position = UDim2.new(0, mouse.X - fovSize/2, 0, mouse.Y - fovSize/2)
            fovCircle.Adornee = nil
        end
    else
        if fovCircle then fovCircle.Visible = false end
    end
    
    -- ESP and hitbox
    local currentMurderers = {}
    for _, plr in ipairs(players:GetPlayers()) do
        if isMurderer(plr) and plr.Character then
            currentMurderers[plr] = true
            
            -- Hitbox visibility
            if hitboxVis then
                local head = plr.Character:FindFirstChild("Head")
                local torso = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if head then
                    head.Transparency = 0.5
                    head.Color = colorRGB
                    head.BrickColor = BrickColor.new(colorRGB)
                end
                if torso then
                    torso.Transparency = 0.5
                    torso.Color = colorRGB
                    torso.BrickColor = BrickColor.new(colorRGB)
                end
            else
                local head = plr.Character:FindFirstChild("Head")
                local torso = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if head then
                    head.Transparency = 0
                    head.Color = colorRGB
                    head.BrickColor = BrickColor.new(colorRGB)
                end
                if torso then
                    torso.Transparency = 0
                    torso.Color = colorRGB
                    torso.BrickColor = BrickColor.new(colorRGB)
                end
            end
            
            -- ESP
            if espEnabled then
                if not espObjects[plr] then createESP(plr, espType) end
                if espObjects[plr] then
                    espObjects[plr].Color3 = colorRGB
                    espObjects[plr].Adornee = plr.Character
                    espObjects[plr].Visible = true
                end
            else
                removeESP(plr)
            end
        else
            removeESP(plr)
            -- Reset non-murderers
            if plr.Character then
                local head = plr.Character:FindFirstChild("Head")
                local torso = plr.Character:FindFirstChild("UpperTorso") or plr.Character:FindFirstChild("Torso")
                if head and head.Transparency ~= 0 then
                    head.Transparency = 0
                    head.Color = Color3.fromRGB(255,0,0)
                    head.BrickColor = BrickColor.new("Bright red")
                end
                if torso and torso.Transparency ~= 0 then
                    torso.Transparency = 0
                    torso.Color = Color3.fromRGB(255,0,0)
                    torso.BrickColor = BrickColor.new("Bright red")
                end
            end
        end
    end
    
    -- Silent aim hook (mouse movement)
    if silentEnabled and isSheriff(player) then
        local target = getNearestMurderer()
        if target and target.Character then
            local head = target.Character:FindFirstChild("Head")
            if head then
                local pos, onScreen = camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    -- Simulate mouse move (works with most executors)
                    local mouse = player:GetMouse()
                    if mouse then
                        mouse.X = pos.X
                        mouse.Y = pos.Y
                    end
                end
            end
        end
    end
end)

-- Input handlers
sizeSlider.FocusLost:Connect(function()
    local val = tonumber(sizeSlider.Text)
    if val and val >= 0.5 and val <= 5 then
        size = val
        sizeLabel.Text = "Size: " .. string.format("%.1f", val)
        clearESP()
    else
        sizeSlider.Text = string.format("%.1f", size)
    end
end)

fovSlider.FocusLost:Connect(function()
    local val = tonumber(fovSlider.Text)
    if val and val >= 20 and val <= 500 then
        fovSize = val
        fovLabel.Text = "FOV: " .. tostring(val)
    else
        fovSlider.Text = tostring(fovSize)
    end
end)

rSlider.FocusLost:Connect(function()
    local val = tonumber(rSlider.Text)
    if val and val >= 0 and val <= 255 then r = math.floor(val) else rSlider.Text = tostring(r) end
end)
gSlider.FocusLost:Connect(function()
    local val = tonumber(gSlider.Text)
    if val and val >= 0 and val <= 255 then g = math.floor(val) else gSlider.Text = tostring(g) end
end)
bSlider.FocusLost:Connect(function()
    local val = tonumber(bSlider.Text)
    if val and val >= 0 and val <= 255 then b = math.floor(val) else bSlider.Text = tostring(b) end
end)

fovR.FocusLost:Connect(function()
    local val = tonumber(fovR.Text)
    if val and val >= 0 and val <= 255 then fovR_val = math.floor(val) else fovR.Text = tostring(fovR_val) end
end)
fovG.FocusLost:Connect(function()
    local val = tonumber(fovG.Text)
    if val and val >= 0 and val <= 255 then fovG_val = math.floor(val) else fovG.Text = tostring(fovG_val) end
end)
fovB.FocusLost:Connect(function()
    local val = tonumber(fovB.Text)
    if val and val >= 0 and val <= 255 then fovB_val = math.floor(val) else fovB.Text = tostring(fovB_val) end
end)

outlineBtn.MouseButton1Click:Connect(function()
    hitboxVis = not hitboxVis
    outlineBtn.Text = hitboxVis and "Vis ON" or "Vis OFF"
end)

espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espBtn.Text = espEnabled and "ESP ON" or "ESP OFF"
    if not espEnabled then clearESP() end
end)

silentBtn.MouseButton1Click:Connect(function()
    silentEnabled = not silentEnabled
    silentBtn.Text = silentEnabled and "Silent ON" or "Silent OFF"
    if not silentEnabled and fovCircle then
        fovCircle.Visible = false
    end
end)

espTypeBtn.MouseButton1Click:Connect(function()
    espType = espType % 4 + 1
    espTypeBtn.Text = espTypes[espType]
    clearESP()
end)

resetBtn.MouseButton1Click:Connect(function()
    size = 1.5; r = 255; g = 0; b = 0
    fovSize = 200; fovR_val = 255; fovG_val = 0; fovB_val = 0
    hitboxVis = true; espEnabled = true; silentEnabled = false; espType = 1
    sizeSlider.Text = "1.5"; sizeLabel.Text = "Size: 1.5"
    fovSlider.Text = "200"; fovLabel.Text = "FOV: 200"
    rSlider.Text = "255"; gSlider.Text = "0"; bSlider.Text = "0"
    fovR.Text = "255"; fovG.Text = "0"; fovB.Text = "0"
    outlineBtn.Text = "Vis ON"; espBtn.Text = "ESP ON"; silentBtn.Text = "Silent OFF"
    espTypeBtn.Text = "Box"
    clearESP()
    if fovCircle then fovCircle.Visible = false end
end)

-- Minimize toggle
local minimized = false
titleBar.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    mainFrame.Size = minimized and UDim2.new(0, 320, 0, 25) or UDim2.new(0, 320, 0, 320)
    titleBar.Text = minimized and "[+] MM2 Tools" or "MM2 Tools [Click to hide]"
end)

-- Cleanup
player.CharacterRemoving:Connect(clearESP)
```
