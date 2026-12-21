-- ==========================================================
-- SKY FIGHTER | MASTER OBSIDIAN SCRIPT v15
-- Tap zone moved far right edge + manual Tap X/Y sliders
-- ==========================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
if not LocalPlayer then return end

-- ===== UI PARENT =====
local function getUiParent()
    local parent
    pcall(function() if type(gethui) == "function" then parent = gethui() end end)
    if parent then return parent end
    pcall(function() parent = game:GetService("CoreGui") end)
    if parent then return parent end
    return LocalPlayer:WaitForChild("PlayerGui")
end

-- ===== DISCORD GATE =====
local function showDiscordGate(onJoined)
    local uiParent = getUiParent()
    local DISCORD_URL = "https://discord.gg/kXqyD9NNP"
    local old = uiParent:FindFirstChild("CRK_DiscordGate")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "CRK_DiscordGate"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999
    gui.Parent = uiParent

    local bg = Instance.new("Frame")
    bg.Size = UDim2.fromScale(1, 1)
    bg.BackgroundColor3 = Color3.fromRGB(10, 11, 14)
    bg.BackgroundTransparency = 0.15
    bg.Active = true
    bg.Parent = gui

    local panel = Instance.new("Frame")
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.Size = UDim2.fromOffset(310, 185)
    panel.BackgroundColor3 = Color3.fromRGB(18, 20, 25)
    panel.BorderSizePixel = 0
    panel.Parent = bg
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", panel)
    stroke.Color = Color3.fromRGB(88, 101, 242)
    stroke.Thickness = 2
    stroke.Transparency = 0.15
    stroke.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 28)
    title.Position = UDim2.fromOffset(0, 12)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextColor3 = Color3.fromRGB(240, 242, 247)
    title.Text = "Join Discord to Use Script"
    title.Parent = panel

    local subtitle = Instance.new("TextLabel")
    subtitle.Size = UDim2.new(1, -24, 0, 26)
    subtitle.Position = UDim2.fromOffset(12, 42)
    subtitle.BackgroundTransparency = 1
    subtitle.Font = Enum.Font.Gotham
    subtitle.TextSize = 11
    subtitle.TextColor3 = Color3.fromRGB(170, 176, 188)
    subtitle.TextWrapped = true
    subtitle.Text = "You must join our server first. Click below to copy & join:"
    subtitle.Parent = panel

    local urlBox = Instance.new("TextBox")
    urlBox.Size = UDim2.new(1, -24, 0, 28)
    urlBox.Position = UDim2.fromOffset(12, 74)
    urlBox.BackgroundColor3 = Color3.fromRGB(28, 30, 36)
    urlBox.BorderSizePixel = 0
    urlBox.Font = Enum.Font.Gotham
    urlBox.TextSize = 12
    urlBox.TextColor3 = Color3.fromRGB(170, 176, 188)
    urlBox.Text = DISCORD_URL
    urlBox.TextEditable = false
    urlBox.TextXAlignment = Enum.TextXAlignment.Left
    urlBox.Parent = panel
    Instance.new("UICorner", urlBox).CornerRadius = UDim.new(0, 6)

    local joinBtn = Instance.new("TextButton")
    joinBtn.AnchorPoint = Vector2.new(0.5, 0.5)
    joinBtn.Position = UDim2.new(0.5, 0, 1, -42)
    joinBtn.Size = UDim2.fromOffset(220, 34)
    joinBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    joinBtn.BorderSizePixel = 0
    joinBtn.Font = Enum.Font.GothamSemibold
    joinBtn.TextSize = 13
    joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    joinBtn.Text = "Join Server & Continue"
    joinBtn.Parent = panel
    Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 8)

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -24, 0, 16)
    status.Position = UDim2.new(0, 12, 1, -18)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.Gotham
    status.TextSize = 10
    status.TextColor3 = Color3.fromRGB(140, 148, 162)
    status.Text = "Waiting for you to join..."
    status.Parent = panel

    local joined = false
    joinBtn.Activated:Connect(function()
        if joined then return end
        joined = true
        joinBtn.Text = "Verifying Join..."
        joinBtn.BackgroundColor3 = Color3.fromRGB(42, 105, 78)
        status.Text = "Opening link & closing..."
        status.TextColor3 = Color3.fromRGB(115, 210, 155)

        pcall(function()
            if setclipboard then setclipboard(DISCORD_URL)
            elseif toclipboard then toclipboard(DISCORD_URL) end
        end)
        pcall(function()
            if openurl then openurl(DISCORD_URL) end
        end)

        task.delay(0.8, function()
            if gui and gui.Parent then gui:Destroy() end
            if type(onJoined) == "function" then onJoined() end
        end)
    end)
end

-- ===== MAIN =====
local function runMain()
    local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
    local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
    loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
    loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

    Library.ForceCheckbox = false
    Library.ShowCustomCursor = true

    local Window = Library:CreateWindow({
        Title = "Sky Fighter | CRK",
        Footer = "by CRK",
        Icon = 95816097006870,
        NotifySide = "Right",
        ShowCustomCursor = true,
    })

    local Tabs = {
        Combat = Window:AddTab("Combat", "sword"),
        Movement = Window:AddTab("Movement", "activity"),
        Misc = Window:AddTab("Misc", "settings"),
    }

    -- ===== REMOTES =====
    local Remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
    local Gameplay = Remotes and Remotes:WaitForChild("Gameplay", 10)
    local Combat = Gameplay and Gameplay:WaitForChild("Combat", 10)
    local Movement = Gameplay and Gameplay:WaitForChild("Movement", 10)
    local CharacterState = Gameplay and Gameplay:FindFirstChild("CharacterState")

    local Ragdoll = Combat and Combat:FindFirstChild("Ragdoll")
    local Dash = Movement and Movement:FindFirstChild("Dash")
    local StateChanged = CharacterState and CharacterState:FindFirstChild("StateChanged")

    local function findRemote(name)
        for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
            if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and d.Name == name then return d end
        end
    end
    local ActivateRemote = findRemote("Activate")
    local ActionRemote = findRemote("Action")
    local HitboxRemote = findRemote("Hitbox")
    local CancelSlam = findRemote("CancelSlam")

    -- ===== STATE =====
    local autoHitbox, hitboxRate = false, 0.5
    local autoAttack, attackRate = false, 0.6
    local autoSlam, slamRate = false, 0.8
    local autoDash, dashRate = false, 1.5
    local autoRecover = true
    local unlockMovement = false
    local walkSpeed = 16
    local targetName = ""
    local attackBtn, dashBtn, slamBtn = nil, nil, nil
    local btnCache = 0

    -- ==== TAP ZONE POSITION (far corner, safe from UI) ====
    local tapX = 0.95  -- 95% across screen (far right)
    local tapY = 0.90  -- 90% down screen (bottom edge)

    -- ===== BUTTON FINDER =====
    local function refreshButtonCache()
        if os.clock() - btnCache < 0.5 then return end
        btnCache = os.clock()
        attackBtn, dashBtn, slamBtn = nil, nil, nil
        local gui = LocalPlayer:FindFirstChild("PlayerGui")
        if not gui then return end
        for _, d in pairs(gui:GetDescendants()) do
            if d:IsA("GuiButton") and d.Visible and d.AbsoluteSize.X > 20 then
                local n = string.lower(d.Name)
                if not attackBtn and (n:find("attack") or n:find("punch") or n:find("strike") or n:find("light")) then attackBtn = d end
                if not dashBtn and (n:find("dash") or n:find("sprint") or n:find("evade")) then dashBtn = d end
                if not slamBtn and (n:find("slam") or n:find("heavy") or n:find("power")) then slamBtn = d end
            end
        end
    end

    local function tapButton(btn)
        if not btn or not btn.Parent then return false end
        return pcall(function()
            local pos = btn.AbsolutePosition
            local size = btn.AbsoluteSize
            if size.X <= 0 or size.Y <= 0 then return end
            local x = math.floor(pos.X + size.X / 2)
            local y = math.floor(pos.Y + size.Y / 2)
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
            task.wait(0.015)
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
        end)
    end

    local function tapAtRatio(rx, ry)
        local vp = Camera.ViewportSize
        local x = math.floor(vp.X * rx)
        local y = math.floor(vp.Y * ry)
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
            task.wait(0.015)
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
        end)
    end

    -- ===== HELPERS =====
    local function getTarget()
        if targetName ~= "" then
            local p = Players:FindFirstChild(targetName)
            if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                return p
            end
        end
        local myChar = LocalPlayer.Character
        if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end
        local myPos = myChar.HumanoidRootPart.Position
        local closest, shortest = nil, math.huge
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                local hum = p.Character:FindFirstChild("Humanoid")
                if hrp and hum and hum.Health > 0 then
                    local d = (hrp.Position - myPos).Magnitude
                    if d < shortest then shortest = d; closest = p end
                end
            end
        end
        return closest
    end

    local function getTargetId(target)
        if not target then return nil end
        local hrp = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return nil end
        local ok, id = pcall(function() return hrp:GetDebugId() end)
        if ok and id then return tostring(target.UserId) .. ":" .. tostring(id) end
        return tostring(target.UserId)
    end

    -- ===== MOVEMENT LOCK BYPASS =====
    if StateChanged then
        StateChanged.OnClientEvent:Connect(function(char, state, value)
            if state == "MovementInputDisabled" or state == "SprintDisabled" then
                if unlockMovement and value then
                    task.spawn(function()
                        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.WalkSpeed = walkSpeed
                            hum.JumpPower = 50
                        end
                    end)
                end
            end
        end)
    end

    -- ===== AUTO HITBOX =====
    task.spawn(function()
        while task.wait(hitboxRate) do
            if autoHitbox then
                local target = getTarget()
                local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                if target and tHrp and HitboxRemote then
                    local id = getTargetId(target)
                    pcall(function()
                        HitboxRemote:FireServer(id, tHrp.CFrame, Vector3.new(8, 6, 8))
                    end)
                end
            end
        end
    end)

    -- ===== AUTO PUNCH =====
    task.spawn(function()
        while task.wait(attackRate) do
            if autoAttack then
                local target = getTarget()
                local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                refreshButtonCache()

                -- Tap actual button or far-right corner (never blocks UI)
                if not tapButton(attackBtn) then
                    tapAtRatio(tapX, tapY)
                end

                -- Direct remotes
                if ActivateRemote then pcall(function() ActivateRemote:FireServer() end) end
                if ActionRemote and tHrp then
                    pcall(function() ActionRemote:FireServer("Hit", 1, 1, tHrp.CFrame) end)
                    pcall(function() ActionRemote:FireServer("Start", 1, 1, 1) end)
                end
                if HitboxRemote and target then
                    local id = getTargetId(target)
                    if tHrp then pcall(function() HitboxRemote:FireServer(id, tHrp.CFrame, Vector3.new(8, 6, 8)) end) end
                end
            end
        end
    end)

    -- ===== AUTO SLAM =====
    task.spawn(function()
        while task.wait(slamRate) do
            if autoSlam then
                local target = getTarget()
                local tHrp = target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                refreshButtonCache()
                if not tapButton(slamBtn) then
                    tapAtRatio(tapX - 0.06, tapY)
                end
                if ActionRemote and tHrp then
                    pcall(function() ActionRemote:FireServer("Slam", 1, 1, tHrp.CFrame) end)
                    pcall(function() ActionRemote:FireServer("Hit", 1, 1, tHrp.CFrame) end)
                end
                if ActivateRemote then pcall(function() ActivateRemote:FireServer() end) end
            end
        end
    end)

    -- ===== AUTO DASH =====
    local function fireDash()
        refreshButtonCache()
        if not tapButton(dashBtn) then
            tapAtRatio(0.05, 0.85)  -- left bottom, away from attack
        end
        if Dash then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            pcall(function()
                if hrp then Dash:FireServer(hrp) else Dash:FireServer() end
            end)
        end
    end

    task.spawn(function()
        while task.wait(dashRate) do
            if autoDash then fireDash() end
        end
    end)

    -- ===== RAGDOLL RECOVER =====
    task.spawn(function()
        while task.wait(0.2) do
            if autoRecover and Ragdoll then
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum and hum.PlatformStand then pcall(function() Ragdoll:FireServer(false) end) end
            end
        end
    end)

    -- ===== WALK SPEED =====
    RunService.RenderStepped:Connect(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = walkSpeed
            if unlockMovement then hum.JumpPower = 50 end
        end
    end)

    -- ===== UI =====
    local combatBox = Tabs.Combat:AddGroupbox({ Side = "Left", Name = "Auto Combat", IconName = "sword" })
    combatBox:AddToggle("AutoAttack", { Text = "Auto Punch", Default = false, Callback = function(v) autoAttack = v end })
    combatBox:AddSlider("AttackRate", { Text = "Punch Rate", Default = 0.6, Min = 0.3, Max = 2.0, Rounding = 2, Suffix = "s", Callback = function(v) attackRate = v end })
    combatBox:AddToggle("AutoSlam", { Text = "Auto Slam", Default = false, Callback = function(v) autoSlam = v end })
    combatBox:AddSlider("SlamRate", { Text = "Slam Rate", Default = 0.8, Min = 0.3, Max = 2.0, Rounding = 2, Suffix = "s", Callback = function(v) slamRate = v end })
    combatBox:AddToggle("AutoHitbox", { Text = "Auto Hitbox", Default = false, Callback = function(v) autoHitbox = v end })
    combatBox:AddSlider("HitboxRate", { Text = "Hitbox Rate", Default = 0.5, Min = 0.2, Max = 1.5, Rounding = 2, Suffix = "s", Callback = function(v) hitboxRate = v end })
    combatBox:AddInput("TargetName", { Text = "Target Name (Blank = Closest)", Default = "", Placeholder = "Username...", Callback = function(v) targetName = v end })

    -- ==== Tap Position sliders (far edge) ====
    combatBox:AddSlider("TapX", { Text = "Tap Zone X (0=left, 1=right)", Default = 0.95, Min = 0.5, Max = 1.0, Rounding = 2, Callback = function(v) tapX = v end })
    combatBox:AddSlider("TapY", { Text = "Tap Zone Y (0=top, 1=bottom)", Default = 0.90, Min = 0.5, Max = 1.0, Rounding = 2, Callback = function(v) tapY = v end })

    local movBox = Tabs.Movement:AddGroupbox({ Side = "Left", Name = "Movement", IconName = "activity" })
    movBox:AddToggle("AutoDash", { Text = "Auto Dash", Default = false, Callback = function(v) autoDash = v end })
    movBox:AddSlider("DashRate", { Text = "Dash Rate", Default = 1.5, Min = 0.3, Max = 3.0, Rounding = 2, Suffix = "s", Callback = function(v) dashRate = v end })
    movBox:AddButton({ Text = "Dash Once", Func = fireDash })
    movBox:AddSlider("WalkSpeed", { Text = "Walk Speed", Default = 16, Min = 16, Max = 200, Rounding = 0, Callback = function(v) walkSpeed = v end })
    movBox:AddToggle("UnlockMovement", { Text = "Unlock Movement", Default = false, Callback = function(v) unlockMovement = v end })
    movBox:AddToggle("AutoRecover", { Text = "Auto Recover from Ragdoll", Default = true, Callback = function(v) autoRecover = v end })
    movBox:AddButton({ Text = "Force Ragdoll OFF", Func = function() if Ragdoll then pcall(function() Ragdoll:FireServer(false) end) end end })

    local miscBox = Tabs.Misc:AddGroupbox({ Side = "Left", Name = "Extra", IconName = "settings" })
    miscBox:AddButton({
        Text = "Cancel Slam",
        Func = function()
            if CancelSlam then pcall(function() CancelSlam:FireServer() end) end
        end,
    })
    miscBox:AddButton({ Text = "Unload", Func = function() Library:Unload() end })

    print("[CRK] Sky Fighter Master Suite v15 Loaded.")
end

showDiscordGate(runMain)
