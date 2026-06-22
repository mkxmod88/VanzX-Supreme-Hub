local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local LP = Players.LocalPlayer
local Players = game:GetService("Players")
local player = Players.LocalPlayer
-- Global Variables
local SelectedTarget = ""
local Spectating = false
local SpinEnabled = false
local KillAuraEnabled = false
local AntiRagdollEnabled = false
local AdidasActive = false
local AdidasTrack = nil
local AutoCarryEnabled = false
local AutoCarryPlayer = false
local AutoMeteorEnabled = false
local Flying = false
local FlySpeed = 50
local FastSpeedValue = 99
local AutoSellAllEnabled = false
local SilentAutoSell = false
local ScanResults = {}
local StarterGui = game:GetService("StarterGui")
local TextChatService = game:GetService("TextChatService")
local UserInputService = game:GetService("UserInputService")
local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local PlayerGui = Player:WaitForChild("PlayerGui")
local SelectedEmote = nil
local CurrentTrack = nil
local EmoteList = {}
local EmoteObjects = {}
local Humanoid = Character:WaitForChild("Humanoid")
local SelectedPlayer = nil
local SelectedItem = nil
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local AimbotEnabled = false
local TeamCheck = true
local AimPart = "Head"
local Sensitivity = 0.5
local DashPower = 50
local AutoClickEnabled = false
local ClickSpeed = 0.05
local InvisibilityEnabled = false
local OriginalMaterials = {}
local WeaponEvent = nil
local AutoKillEnabled = false
local PathfindingService = game:GetService("PathfindingService")
local AntiPurchaseEnabled = false
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local mouse = player:GetMouse()
local LocalPlayer = Players.LocalPlayer
local NOVA_RADIUS = 35
local BIND_KEY = Enum.KeyCode.P
local Lighting = game:GetService("Lighting")
local autoClickEnabled = false
local clickRadius = 100
local isHealAllActive = false
local isCamouflaged = false
local currentProp = nil
local originalTransparency = {}
getgenv().IsCrouching = false
getgenv().OriginalWalkSpeed = 16
getgenv().CrouchSpeed = 7
MarketplaceService.PromptPurchaseFinished:Connect(function(player, assetId, isPurchased)
end)
GuiService.MenuOpened:Connect(function()
end)
_G.AutoLuckyRoll = false
_G.AutoGodRoll = false
_G.SkipCommon = true
local bendingEnabled = false
local bendAmount = 1.2 -- Seberapa bungkuk
local armSpread = 1.5  -- Seberapa lebar tangan
local player = game.Players.LocalPlayer
game:GetService("RunService").Stepped:Connect(function()
    local char = player.Character
    if bendingEnabled and char and char:FindFirstChild("Torso") then
        -- R6 menggunakan Join di dalam Torso
        local neck = char.Torso:FindFirstChild("Neck")
        local leftShoulder = char.Torso:FindFirstChild("Left Shoulder")
        local rightShoulder = char.Torso:FindFirstChild("Right Shoulder")

        -- 1. Membungkuk (Kita manipulasi C1 Neck agar kepala tetap lurus tapi badan miring)
        -- Pada R6, membungkuk paling stabil dilakukan dengan memutar Neck dan Shoulder
        if neck then
            neck.C0 = neck.C0:Lerp(
            CFrame.new(0, 1, 0) * CFrame.Angles(math.rad(-90 + (bendAmount * 20)), 0, math.rad(180)), 0.1)
        end

        -- 2. Melebarkan Tangan Kanan
        if rightShoulder then
            rightShoulder.C0 = rightShoulder.C0:Lerp(
            CFrame.new(1, 0.5, 0) * CFrame.Angles(0, math.rad(90), math.rad(90 + (armSpread * 30))), 0.1)
        end

        -- 3. Melebarkan Tangan Kiri
        if leftShoulder then
            leftShoulder.C0 = leftShoulder.C0:Lerp(
            CFrame.new(-1, 0.5, 0) * CFrame.Angles(0, math.rad(-90), math.rad(-90 - (armSpread * 30))), 0.1)
        end
    end
end)
local GodTierItems = {
    "Ilahi", "Prismatik", "Rahasia",
    "Kosmik", "Puncak", "Primordial"
}
local Window = Rayfield:CreateWindow({
    Name = "VANZ HUB PRO",
    LoadingTitle = "Vanz Hub",
    LoadingSubtitle = "by Vanz",
    ConfigurationSaving = {
        Enabled = true, -- Ubah jadi true agar menyimpan
        FolderName = "VanzHubData", -- Nama folder di dalam 'workspace'
        FileName = "ConfigUtama" -- Nama file simpanannya
    },
    KeySystem = false,
})

Window.OnClose = function()
    _G.AutoFarm = false
    _G.AntiRagdoll = false
    _G.AdidasActive = false
    print("Script Shutdown Successfully.")
    Rayfield:Destroy()
end



local rawFriendsData = {}
local AnimData = {
    -- Premium Packs
    ["Old School"] = "rbxassetid://616087083",
    ["Mage"] = "rbxassetid://707879943",
    ["Toy"] = "rbxassetid://782843345",
    ["Ninja"] = "rbxassetid://78572428095899",
    ["Stylish"] = "rbxassetid://616111733",
    ["Knight"] = "rbxassetid://657373151",
    ["Pirate"] = "rbxassetid://657373151",
    ["Astronaut"] = "rbxassetid://891621366",
    ["Zombie"] = "rbxassetid://78079205994617",
    ["Werewolf"] = "rbxassetid://1083473930",
    ["Kepala Terbang"] = "rbxassetid://89463618231199",

    -- Movement Styles
    ["Superhero"] = "rbxassetid://782352703",
    ["Robot"] = "rbxassetid://616088211",
    ["Vampire"] = "rbxassetid://1083445830",
    ["Cartoony"] = "rbxassetid://960760424",
    ["Levitation"] = "rbxassetid://616091330", -- Gaya melayang
    ["Ghost"] = "rbxassetid://616115947",

    -- Special/Rare
    ["Bubbly"] = "rbxassetid://616115947",
    ["Cowboy"] = "rbxassetid://1010190563",
    ["Patrol"] = "rbxassetid://1010202353"
}


local AnimNames = { "Default" }
for name, _ in pairs(AnimData) do
    table.insert(AnimNames, name)
end
table.sort(AnimNames)
local function toggleCrouch(Value)
    local lp = game:GetService("Players").LocalPlayer
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    isCrouching = Value
    if char and hum then
        if isCrouching then
            hum.HipHeight = -0.8
            hum.WalkSpeed = crouchSpeed
        else
            -- Aksi saat Berdiri Kembali
            hum.HipHeight = normalHipHeight
            hum.WalkSpeed = normalSpeed
            Rayfield:Notify({
                Title = "Crouch Off",
                Content = "Kembali Berdiri",
                Duration = 2
            })
        end
    end
end
local function remoteClicker()
    while autoClickEnabled do
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")

        if hrp then
            for _, v in pairs(workspace:GetDescendants()) do
                if v.Name:find("Generator") then
                    local cd = v:FindFirstChildOfClass("ClickDetector")
                    if cd then
                        local targetPos = v:IsA("Model") and v:GetModelCFrame().Position or v.Position
                        local distance = (hrp.Position - targetPos).Magnitude

                        if distance <= clickRadius then
                            fireclickdetector(cd)
                        end
                    end
                end
            end
        end
        task.wait(0.5)
    end
end
local function toggleCamouflage(Value)
    local lp = game:GetService("Players").LocalPlayer
    local char = lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    isCamouflaged = Value

    if char and hrp then
        if isCamouflaged then
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") or v:IsA("Decal") then
                    originalTransparency[v] = v.Transparency
                    v.Transparency = 1 -- Buat tidak terlihat
                end
            end
            local availableProps = {}
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Transparency == 0 and obj.Size.Magnitude > 2 and obj.Size.Magnitude < 15 then
                    if not obj:IsDescendantOf(char) and obj.Name ~= "Terrain" then
                        table.insert(availableProps, obj)
                    end
                end
            end
            if #availableProps > 0 then
                local sourceProp = availableProps[math.random(1, #availableProps)]
                currentProp = sourceProp:Clone()
                currentProp.Name = "CamoProp"
                currentProp.Anchored = false
                currentProp.CanCollide = false
                currentProp.CFrame = hrp.CFrame
                currentProp.Parent = char
                local weld = Instance.new("WeldConstraint")
                weld.Name = "CamoWeld"
                weld.Part0 = currentProp
                weld.Part1 = hrp
                weld.Parent = currentProp
                Rayfield:Notify({
                    Title = "Camouflage Active",
                    Content = "Kamu sekarang menyamar sebagai: " .. sourceProp.Name,
                    Duration = 3
                })
            else
                Rayfield:Notify({ Title = "Error", Content = "Tidak menemukan objek yang cocok untuk kamuflase.", Duration = 3 })
                toggleCamouflage(false)
            end
        else
            for part, transparency in pairs(originalTransparency) do
                if part and part.Parent then
                    part.Transparency = transparency
                end
            end
            originalTransparency = {}
            if currentProp then
                currentProp:Destroy()
                currentProp = nil
            end

            Rayfield:Notify({ Title = "Camouflage Off", Content = "Kembali ke wujud asli.", Duration = 2 })
        end
    end
end
local NamesESP = {}
local ShowNames = false

-- Fungsi membuat teks Drawing
local function CreateNameTag(player)
    local text = Drawing.new("Text")
    text.Visible = false
    text.Center = true
    text.Outline = true
    text.Font = 2 -- Modern font
    text.Size = 14
    text.Color = Color3.fromRGB(255, 255, 255)

    NamesESP[player] = text
end

-- Loop Render
RunService.RenderStepped:Connect(function()
    if not ShowNames then return end

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer then
            local text = NamesESP[player]
            if not text then
                CreateNameTag(player)
                text = NamesESP[player]
            end

            if player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") then
                local head = player.Character.Head
                local pos, onScreen = camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1.5, 0))

                if onScreen then
                    -- Hitung jarak untuk scaling & transparansi
                    local dist = (camera.CFrame.Position - head.Position).Magnitude
                    local opacity = math.clamp(1 - (dist / 1000), 0.3, 1) -- Semakin jauh semakin pudar

                    text.Position = Vector2.new(pos.X, pos.Y)
                    text.Text = player.DisplayName .. " (@" .. player.Name .. ")"
                    text.Color = Color3.fromRGB(255, 255, 255)
                    text.Transparency = opacity
                    text.Visible = true
                else
                    text.Visible = false
                end
            else
                text.Visible = false
            end
        end
    end
end)
Players.PlayerRemoving:Connect(function(player)
    if NamesESP[player] then
        NamesESP[player]:Remove()
        NamesESP[player] = nil
    end
end)
local function healAllPlayers()
    local allPlayers = game:GetService("Players"):GetPlayers()
    local localChar = game:GetService("Players").LocalPlayer.Character
    local localHRP = localChar and localChar:FindFirstChild("HumanoidRootPart")

    if not localHRP then return end

    for _, v in pairs(allPlayers) do
        if v ~= game:GetService("Players").LocalPlayer and v.Character then
            local targetHum = v.Character:FindFirstChildOfClass("Humanoid")
            local targetHRP = v.Character:FindFirstChild("HumanoidRootPart")

            if targetHum and targetHRP then
                pcall(function()
                    targetHum.Health = targetHum.MaxHealth
                end)

                for _, item in pairs(workspace:GetDescendants()) do
                    if item.Name:find("Medkit") or item.Name:find("Heal") then
                        local touch = item:FindFirstChildOfClass("TouchTransmitter")
                        if touch and firetouchinterest then
                            firetouchinterest(targetHRP, item, 0)
                            task.wait(0.05)
                            firetouchinterest(targetHRP, item, 1)
                        end
                    end
                end
            end
        end
    end

    Rayfield:Notify({
        Title = "Heal All Executed",
        Content = "Mencoba memulihkan darah seluruh pemain di server.",
        Duration = 3
    })
end
local function teleportToRandomPlayer()
    local allPlayers = Players:GetPlayers()
    local targetList = {}
    for _, p in pairs(allPlayers) do
        if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                table.insert(targetList, p)
            end
        end
    end

    if #targetList > 0 then
        local randomTarget = targetList[math.random(1, #targetList)]
        local targetHRP = randomTarget.Character.HumanoidRootPart
        local myChar = lp.Character
        if myChar and myChar:FindFirstChild("HumanoidRootPart") then
            myChar.HumanoidRootPart.CFrame = targetHRP.CFrame * CFrame.new(0, 3, 0)

            Rayfield:Notify({
                Title = "Random TP Success",
                Content = "Teleport ke: " .. randomTarget.DisplayName,
                Duration = 2
            })
        end
    else
        Rayfield:Notify({
            Title = "Error",
            Content = "Tidak ada target valid di server ini!",
            Duration = 3
        })
    end
end

local function SetupClonePhysics(model)
    for _, part in pairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Anchored = false
            part.CanCollide = true
        end
    end

    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = 22
        hum.JumpPower = 50
    end
end
local function CreateNovaEffect(position)
    local ring = Instance.new("Part", workspace)
    ring.Shape = Enum.PartType.Ball
    ring.Anchored = true
    ring.CanCollide = false
    ring.Material = Enum.Material.Neon
    ring.Color = Color3.fromRGB(255, 215, 0)
    ring.Size = Vector3.new(1, 1, 1)
    ring.Position = position
    ring.Transparency = 0.5

    task.spawn(function()
        for i = 1, 20 do
            ring.Size = ring.Size + Vector3.new(NOVA_RADIUS / 8, NOVA_RADIUS / 8, NOVA_RADIUS / 8)
            ring.Transparency = ring.Transparency + 0.03
            task.wait(0.01)
        end
        ring:Destroy()
    end)
end
local function StopEmote()
    if CurrentTrack then
        CurrentTrack:Stop()
        CurrentTrack = nil
    end
end
local function SpawnPlayerClone()
    LocalPlayer.Character.Archivable = true
    local Clone = LocalPlayer.Character:Clone()
    LocalPlayer.Character.Archivable = false
    Clone.Name = "Elite_VanzX_Clone"
    for _, part in pairs(Clone:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
            part.Anchored = true
        end
    end

    Clone:SetPrimaryPartCFrame(LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5))
    Clone.Parent = workspace

    return Clone
end
local function killCharacter(target)
    if target and target:FindFirstChild("Humanoid") then
        target.Humanoid.Health = 0
        print("Target Eliminated: " .. target.Name)
    end
end
mouse.Button1Down:Connect(function()
    local target = mouse.Target
    if target and target.Parent:FindFirstChild("Humanoid") then
        local targetChar = target.Parent
        if targetChar.Name ~= player.Name then
            killCharacter(targetChar)
        end
    elseif target and target.Parent.Parent:FindFirstChild("Humanoid") then
        local targetChar = target.Parent.Parent
        if targetChar.Name ~= player.Name then
            killCharacter(targetChar)
        end
    end
end)
local function walkToTarget(targetPosition)
    local path = PathfindingService:CreatePath({
        AgentRadius = 2,
        AgentHeight = 5,
        AgentCanJump = true,
        AgentJumpHeight = 10,
        AgentMaxSlope = 45,
    })
    local success, errorMessage = pcall(function()
        path:ComputeAsync(rootPart.Position, targetPosition)
    end)

    if success and path.Status == Enum.PathStatus.Success then
        local waypoints = path:GetWaypoints()

        for i, waypoint in ipairs(waypoints) do
            if waypoint.Action == Enum.PathAction.Jump then
                humanoid.Jump = true
            end
            humanoid:MoveTo(waypoint.Position)
            local reached = humanoid.MoveToFinished:Wait()
            if not reached then
                warn("Jalur terhambat, menghitung ulang...")
                break
            end
        end
    else
        warn("Gagal menghitung jalur: " .. tostring(errorMessage))
    end
end
local function GetWeaponRemote()
    local Character = LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")
    if Tool then
        for _, v in pairs(Tool:GetDescendants()) do
            if v:IsA("RemoteEvent") then
                return v
            end
        end
    end
    return nil
end
local function Dash()
    local Character = game.Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        -- Memberikan dorongan instan ke arah hadap karakter
        HumanoidRootPart.Velocity = HumanoidRootPart.CFrame.LookVector * (DashPower * 5)
        Rayfield:Notify({ Title = "Movement", Content = "Dashing!", Duration = 1 })
    end
end
local function GetClosestPlayer()
    local MaximumDistance = math.huge
    local Target = nil

    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            if TeamCheck and v.Team == game.Players.LocalPlayer.Team then end
            local ScreenPoint = game.Workspace.CurrentCamera:WorldToScreenPoint(v.Character.HumanoidRootPart.Position)
            local VectorDistance = (Vector2.new(game.Players.LocalPlayer:GetMouse().X, game.Players.LocalPlayer:GetMouse().Y) - Vector2.new(ScreenPoint.X, ScreenPoint.Y))
                .Magnitude

            if VectorDistance < MaximumDistance then
                Target = v
                MaximumDistance = VectorDistance
            end
        end
    end
    return Target
end
local function ScanEmotes()
    EmoteList = {}
    EmoteObjects = {}
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("Animation") and obj.Name ~= "Animation" then
            if obj.Name:lower():find("dance") or obj.Name:lower():find("emote") or obj.Parent.Name:lower():find("emote") then
                if not table.find(EmoteList, obj.Name) then
                    table.insert(EmoteList, obj.Name)
                    EmoteObjects[obj.Name] = obj
                end
            end
        end
    end
    return EmoteList
end

local function PlayEmote(name)
    if CurrentTrack then CurrentTrack:Stop() end
    local animObj = EmoteObjects[name]
    if animObj then
        CurrentTrack = Humanoid:LoadAnimation(animObj)
        CurrentTrack.Looped = true
        CurrentTrack:Play()
    end
end

local function StopEmote()
    if CurrentTrack then
        CurrentTrack:Stop()
        CurrentTrack = nil
    end
end

ScanEmotes()
local function HideSocialPrompts()
    for _, gui in ipairs(PlayerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and (gui.Name:find("Social") or gui.Name:find("Group") or gui.Name:find("Community")) then
            gui.Enabled = false
        end
    end
end

HideSocialPrompts()

PlayerGui.ChildAdded:Connect(function(child)
    task.wait(0.1)
    if child:IsA("ScreenGui") and (child.Name:find("Social") or child.Name:find("Group")) then
        child.Enabled = false
    end
end)
local function ApplyGodMode()
    local Hum = Character:FindFirstChildOfClass("Humanoid")
    if Hum then
        local HealthScript = Character:FindFirstChild("Health")
        if HealthScript then HealthScript:Destroy() end
        Hum.MaxHealth = math.huge
        Hum.Health = math.huge
    end
end
Player.CharacterAdded:Connect(function(NewCharacter)
    Character = NewCharacter
    if GodModeEnabled then
        task.wait(0.5)
        ApplyGodMode()
    end
end)
local function SetChatVisible(visible)
    task.spawn(function()
        local success = false
        while not success do
            success = pcall(function()
                StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, visible)
            end)
            task.wait(0.1)
        end
    end)

    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local chatWindow = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        if chatWindow then
            chatWindow.Enabled = visible
        end
    end
end

SetChatVisible(false)
local function GetOnlineFriends()
    local onlineFriends = {}
    rawFriendsData = {}

    local success, friends = pcall(function()
        return LP:GetFriendsOnline(25)
    end)

    if success and friends then
        for _, friend in pairs(friends) do
            rawFriendsData[friend.UserName] = {
                PlaceId = friend.PlaceId,
                JobId = friend.GameId
            }
            local status = "👤 " .. friend.UserName .. "  ➢  🎮 " .. (friend.LastLocation or "Unknown")
            table.insert(onlineFriends, status)
        end
    end

    if #onlineFriends == 0 then return { "Tidak ada teman online" } end
    return onlineFriends
end
local function ManageAura(state, color)
    local char = LP.Character or LP.CharacterAdded:Wait()
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if root:FindFirstChild("VanzAura") then root.VanzAura:Destroy() end
    if state then
        local attachment = Instance.new("Attachment")
        attachment.Name = "VanzAura"
        attachment.Parent = root
        local particles = Instance.new("ParticleEmitter")
        particles.Parent = attachment
        particles.Color = ColorSequence.new(color or Color3.fromRGB(255, 255, 255))
        particles.LightEmission = 1
        particles.LightInfluence = 0
        particles.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2), NumberSequenceKeypoint.new(1, 0) })
        particles.Texture = "rbxassetid://2442214486"
        particles.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
        particles.Lifetime = NumberRange.new(1, 2)
        particles.Rate = 50
        particles.Speed = NumberRange.new(1, 3)
        particles.SpreadAngle = Vector2.new(360, 360)
    end
end
local function ClearInventory()
    local char = LP.Character
    local backpack = LP:FindFirstChild("Backpack")
    if backpack then
        for _, item in pairs(backpack:GetChildren()) do
            if item:IsA("Tool") or item:IsA("HopperBin") then
                item:Destroy()
            end
        end
    end
    if char then
        for _, item in pairs(char:GetChildren()) do
            if item:IsA("Tool") or item:IsA("HopperBin") then
                item:Destroy()
            end
        end
    end
end
local function CopyPlayerAppearance(TargetPlayer)
    if not TargetPlayer or not TargetPlayer.Character then return end
    local MyChar = LP.Character
    if not MyChar then return end
    for _, obj in pairs(MyChar:GetChildren()) do
        if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("BodyColors") or obj:IsA("ShirtGraphic") then
            obj:Destroy()
        end
    end
    for _, obj in pairs(TargetPlayer.Character:GetChildren()) do
        if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("BodyColors") or obj:IsA("ShirtGraphic") then
            obj:Clone().Parent = MyChar
        end
    end
    local TargetHead = TargetPlayer.Character:FindFirstChild("Head")
    local MyHead = MyChar:FindFirstChild("Head")
    if TargetHead and MyHead then
        local TargetFace = TargetHead:FindFirstChild("face")
        if TargetFace then
            if MyHead:FindFirstChild("face") then MyHead.face:Destroy() end
            TargetFace:Clone().Parent = MyHead
        end
    end
end
local function FullRandomClone()
    local allPlayers = Players:GetPlayers()
    local potentialTargets = {}
    for _, p in pairs(allPlayers) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("Humanoid") then
            table.insert(potentialTargets, p)
        end
    end
    if #potentialTargets > 0 then
        local target = potentialTargets[math.random(1, #potentialTargets)]

        local success, description = pcall(function()
            return Players:GetHumanoidDescriptionFromUserId(target.UserId)
        end)

        if success and description then
            local char = LP.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid:ApplyDescription(description)
                Rayfield:Notify({ Title = "Berhasil Meniru " .. target.name, Duration = 3, Image = 4483362458 })
            end
        end
    else
        Rayfield:Notify({ Title = "Gagal Meniru", Duration = 3, Image = 4483362458 })
    end
end

local LP = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

_G.SpeedActive = false
local CustomSpeed = 16

local function SetWalkSpeed(state)
    _G.SpeedActive = state
    local character = LP.Character or LP.CharacterAdded:Wait()
    local humanoid = character:FindFirstChild("Humanoid")

    if humanoid then
        if _G.SpeedActive then
            humanoid.WalkSpeed = CustomSpeed
            Rayfield:Notify({
                Title = "Vanz Supreme",
                Content = "WalkSpeed: " .. CustomSpeed,
                Duration = 2,
                Image = "zap"
            })
        else
            humanoid.WalkSpeed = 16
            Rayfield:Notify({
                Title = "Vanz Supreme",
                Content = "WalkSpeed: Reset (100)",
                Duration = 2,
                Image = "rewind"
            })
        end
    end
end

local PlayerTab = Window:CreateTab("Player", 4483362458)
PlayerTab:CreateSection("Identity")
PlayerTab:CreateInput({
    Name = "Set Custom Name",
    PlaceholderText = "Ketik nama di sini...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        CustomName = Text
        if CurrentTag and CurrentTag:FindFirstChild("TextLabel") then
            CurrentTag.TextLabel.Text = CustomName
        end
    end,
})
PlayerTab:CreateToggle({
    Name = "Show Name Tag Over Head",
    CurrentValue = false,
    Callback = function(Value)
        ShowNameTag = Value
        local Character = game.Players.LocalPlayer.Character
        if not Character or not Character:FindFirstChild("Head") then return end

        if ShowNameTag then
            local Billboard = Instance.new("BillboardGui")
            local Label = Instance.new("TextLabel")
            Billboard.Name = "CustomNameTag"
            Billboard.Parent = Character.Head
            Billboard.Adornee = Character.Head
            Billboard.Size = UDim2.new(0, 200, 0, 50)
            Billboard.StudsOffset = Vector3.new(0, 3, 0)
            Billboard.AlwaysOnTop = true
            Label.Parent = Billboard
            Label.BackgroundTransparency = 1
            Label.Size = UDim2.new(1, 0, 1, 0)
            Label.Text = CustomName
            Label.TextScaled = true
            Label.Font = Enum.Font.LuckiestGuy
            Label.TextStrokeTransparency = 0
            CurrentTag = Billboard
            task.spawn(function()
                local hue = 0
                while ShowNameTag and CurrentTag == Billboard do
                    hue = hue + 0.005
                    if hue > 1 then hue = 0 end

                    Label.TextColor3 = Color3.fromHSV(hue, 1, 1)
                    task.wait(0.03)
                end
            end)
        else
            if Character.Head:FindFirstChild("CustomNameTag") then
                Character.Head.CustomNameTag:Destroy()
                CurrentTag = nil
            end
        end
    end,
})
local function applyMorphEffect(character)
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    local particleEmitter = Instance.new("ParticleEmitter")
    particleEmitter.Texture = "rbxassetid://243098098"
    particleEmitter.Rate = 50
    particleEmitter.Speed = NumberRange.new(5, 10)
    particleEmitter.Lifetime = NumberRange.new(0.5, 1)
    particleEmitter.SpreadAngle = Vector2.new(360, 360)
    particleEmitter.Color = ColorSequence.new(Color3.fromRGB(200, 50, 50))
    particleEmitter.Parent = rootPart

    local explosion = Instance.new("Explosion")
    explosion.BlastRadius = 5
    explosion.BlastPressure = 0
    explosion.Position = rootPart.Position
    explosion.Visible = true
    explosion.Parent = workspace
    explosion.ExplosionType = Enum.ExplosionType.NoCraters

    task.spawn(function()
        task.wait(2)
        particleEmitter.Enabled = false
        task.wait(1)
        particleEmitter:Destroy()
        explosion:Destroy()
    end)
end

local function morphToPlayer(username)
    if username == "" then
        Rayfield:Notify({ Title = "Error", Content = "Please enter a username!", Duration = 3 })
        return
    end

    local success, targetId = pcall(function()
        return Players:GetUserIdFromNameAsync(username)
    end)

    if not success or not targetId then
        Rayfield:Notify({ Title = "Error", Content = "Player not found!", Duration = 3 })
        return
    end

    if targetId == player.UserId then
        Rayfield:Notify({ Title = "Error", Content = "Cannot morph to yourself!", Duration = 3 })
        return
    end

    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")

    local descSuccess, desc = pcall(function()
        return Players:GetHumanoidDescriptionFromUserId(targetId)
    end)

    if descSuccess and desc then
        for _, obj in ipairs(character:GetChildren()) do
            if obj:IsA("Accessory") or obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("BodyColors") then
                obj:Destroy()
            end
        end

        local applySuccess = pcall(function()
            humanoid:ApplyDescription(desc)
        end)

        if applySuccess then
            applyMorphEffect(character)
            Rayfield:Notify({
                Title = "Success!",
                Content = "Clone to " .. username,
                Duration = 5,
                Image = 4483362458
            })
        end
    else
        Rayfield:Notify({ Title = "Error", Content = "Failed to load avatar data!", Duration = 3 })
    end
end
local function applySpeedLock(speed)
    local char = player.Character or player.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")

    hum.WalkSpeed = speed

    local mt = getrawmetatable(game)
    local oldNewIndex = mt.__newindex
    setreadonly(mt, false)

    mt.__newindex = newcclosure(function(t, k, v)
        if t == hum and k == "WalkSpeed" then
            return oldNewIndex(t, k, speed)
        end
        return oldNewIndex(t, k, v)
    end)
    setreadonly(mt, true)
end
local LeftWing = {}
local RightWing = {}

local function CreateWings()
    local char = LP.Character
    local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if not torso then return end

    local numFeathers = 8

    local function MakeFeather(side, index)
        local feather = Instance.new("Part")
        feather.Name = side .. "WingVanzX_" .. index
        feather.Size = Vector3.new(0.4, 4 - (index * 0.35), 0.2)
        feather.Material = Enum.Material.Glass
        feather.Transparency = 0.5
        feather.CanCollide = false
        feather.Massless = true
        feather.Parent = char

        local weld = Instance.new("Weld")
        weld.Part0 = torso
        weld.Part1 = feather

        local xOffset = (side == "Left" and -0.7 or 0.7)
        local startRotation = (side == "Left" and math.rad(15 + (index * 12)) or math.rad(-15 - (index * 12)))

        weld.C0 = CFrame.new(xOffset, 0.6, 0.65) * CFrame.Angles(0, 0, startRotation)
        weld.Parent = feather

        -- Efek Partikel Bulu Berguguran (Sesuai Gambar)
        local attachment = Instance.new("Attachment", feather)
        local particles = Instance.new("ParticleEmitter")
        particles.Texture = "rbxassetid://11400262145"
        particles.Size = NumberSequence.new(0.4, 0)
        particles.Lifetime = NumberRange.new(1, 2.5)
        particles.Rate = 5
        particles.Speed = NumberRange.new(1, 2)
        particles.VelocitySpread = 30
        particles.Acceleration = Vector3.new(0, -2, 0)
        particles.Transparency = NumberSequence.new(0.5, 1)
        particles.Parent = attachment

        return { Part = feather, Weld = weld, InitialC0 = weld.C0, Side = side, Particles = particles }
    end

    for i = 1, numFeathers do
        table.insert(LeftWing, MakeFeather("Left", i))
        table.insert(RightWing, MakeFeather("Right", i))
    end

    task.spawn(function()
        local speed = 5
        local intensity = 0.2

        while Flying and char and char.Parent do
            local step = tick()
            local flap = math.sin(step * speed) * intensity
            local rgb = Color3.fromHSV(step * 0.5 % 1, 0.8, 1) -- Logika RGB Halus

            for _, data in pairs(LeftWing) do
                if data.Weld then
                    data.Weld.C0 = data.InitialC0 * CFrame.Angles(0, flap, 0)
                    data.Part.Color = rgb
                    data.Particles.Color = ColorSequence.new(rgb)
                end
            end

            for _, data in pairs(RightWing) do
                if data.Weld then
                    data.Weld.C0 = data.InitialC0 * CFrame.Angles(0, -flap, 0)
                    data.Part.Color = rgb
                    data.Particles.Color = ColorSequence.new(rgb)
                end
            end
            task.wait()
        end
    end)
end

local function RemoveWings()
    for _, data in pairs(LeftWing) do if data.Part then data.Part:Destroy() end end
    for _, data in pairs(RightWing) do if data.Part then data.Part:Destroy() end end
    LeftWing = {}
    RightWing = {}
end
local function startFlying()
    local char = LP.Character or LP.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")

    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = root

    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    bg.P = 15000
    bg.D = 500
    bg.Parent = root

    hum.PlatformStand = true
    CreateWings()

    task.spawn(function()
        while Flying and char and char.Parent do
            local camera = workspace.CurrentCamera
            local moveDir = Vector3.new(0, 0, 0)

            if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camera.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camera.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camera.CFrame.RightVector end

            if moveDir.Magnitude > 0 then
                bv.Velocity = moveDir.Unit * FlySpeed

                -- Logika Tilting: Memiringkan badan ke depan/samping saat bergerak
                local targetCFrame = camera.CFrame * CFrame.Angles(math.rad(-20), 0, 0) -- Miring ke depan
                if UIS:IsKeyDown(Enum.KeyCode.A) then
                    targetCFrame = targetCFrame * CFrame.Angles(0, 0, math.rad(15))     -- Miring kiri
                elseif UIS:IsKeyDown(Enum.KeyCode.D) then
                    targetCFrame = targetCFrame * CFrame.Angles(0, 0, math.rad(-15))    -- Miring kanan
                end
                bg.CFrame = targetCFrame
            else
                bv.Velocity = Vector3.new(0, 0, 0)
                -- Posisi tegak estetik saat diam (Hovering)
                bg.CFrame = CFrame.new(camera.CFrame.Position, camera.CFrame.Position + camera.CFrame.LookVector)
            end

            task.wait()
        end

        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        if hum then
            hum.PlatformStand = false
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        RemoveWings()
    end)
end

PlayerTab:CreateSection("Avatar Settings")
local Input = PlayerTab:CreateInput({
    Name = "Target Username",
    PlaceholderText = "Enter name here...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
    end,
})

PlayerTab:CreateButton({
    Name = "Apply Morph",
    Callback = function()
        morphToPlayer(Input.CurrentValue)
    end,
})
PlayerTab:CreateSection("Player Setting")
PlayerTab:CreateSlider({
    Name = "WalkSpeed",
    Range = { 16, 500 },
    Increment = 1,
    CurrentValue = 16,
    Callback = function(Value)
        CustomSpeed = Value
        if _G.SpeedActive then
            local humanoid = LP.Character and LP.Character:FindFirstChild("Humanoid")
            if humanoid then humanoid.WalkSpeed = Value end
        end
    end,
})

PlayerTab:CreateSlider({
    Name = "Fly Speed",
    Range = { 10, 500 },
    Increment = 10,
    Suffix = " Speed",
    CurrentValue = 50,
    Flag = "FlySpeedSlider",
    Callback = function(Value)
        FlySpeed = Value
    end,
})
local FlyToggle = PlayerTab:CreateToggle({
    Name = "Enable Fly (Q)",
    CurrentValue = false,
    Flag = "FlyToggle",
    Callback = function(Value)
        Flying = Value
        if Flying then
            startFlying()
        else
            Rayfield:Notify({ Title = "Flight", Content = "Fly Mode: OFF", Duration = 3, Image = 4483362458 })
        end
    end,
})
UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.Q then
        Flying = not Flying
        FlyToggle:Set(Flying)
    end
end)
local SpeedToggle = PlayerTab:CreateToggle({
    Name = "Enable Speed (V)",
    CurrentValue = false,
    Flag = "SpeedOnlyToggle",
    Callback = function(Value)
        SetWalkSpeed(Value)
    end,
})

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.V then
        local newState = not _G.SpeedActive
        SpeedToggle:Set(newState)
    end
end)
LP.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid")
    if _G.SpeedActive then
        humanoid.WalkSpeed = CustomSpeed
    end
end)
local CrownActive = false
local CrownPart

PlayerTab:CreateToggle({
    Name = "Crown of Genesis Aura",
    CurrentValue = false,
    Flag = "GenesisCrown",
    Callback = function(Value)
        CrownActive = Value
        local char = LP.Character
        local head = char:WaitForChild("Head")
        if CrownActive then
            CrownPart = Instance.new("Part")
            CrownPart.Size = Vector3.new(1, 0.5, 1)
            CrownPart.Material = Enum.Material.Glass
            CrownPart.Transparency = 0.2
            CrownPart.CanCollide = false
            CrownPart.Massless = true
            CrownPart.Parent = char
            local mesh = Instance.new("SpecialMesh")
            mesh.MeshId = "rbxassetid://10461525042"
            mesh.Scale = Vector3.new(1.2, 1.2, 1.2)
            mesh.Parent = CrownPart
            local weld = Instance.new("Weld")
            weld.Part0 = head
            weld.Part1 = CrownPart
            weld.C0 = CFrame.new(0, 1.3, 0)
            weld.Parent = CrownPart
            task.spawn(function()
                while CrownActive and CrownPart and CrownPart.Parent do
                    local step = tick()
                    local rgb = Color3.fromHSV(step * 0.5 % 1, 0.8, 1)
                    weld.C0 = CFrame.new(0, 1.3 + (math.sin(step * 3) * 0.1), 0) * CFrame.Angles(0, step * 2, 0)
                    CrownPart.Color = rgb
                    task.wait()
                end
            end)
        else
            if CrownPart then CrownPart:Destroy() end
        end
    end,
})
PlayerTab:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Callback = function(Value)
        _G.Noclip = Value
        RunService.Stepped:Connect(function()
            if _G.Noclip and LP.Character then
                for _, v in pairs(LP.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end,
})
PlayerTab:CreateToggle({
    Name = "God Mode",
    CurrentValue = false,
    Flag = "GodModeToggle",
    Image = 10734950309,
    Callback = function(Value)
        GodModeEnabled = Value

        if GodModeEnabled then
            ApplyGodMode()
            Rayfield:Notify({
                Title = "God Mode Active",
                Content = "Karakter Anda sekarang kebal terhadap damage.",
                Duration = 2,
                Image = 10734950309
            })
        else
            local Hum = Character:FindFirstChildOfClass("Humanoid")
            if Hum then
                Hum.MaxHealth = 100
                Hum.Health = 100
                Rayfield:Notify({
                    Title = "God Mode No Active",
                    Content = "Karakter Anda sekarang tidak kebal terhadap damage.",
                    Duration = 2,
                    Image = 10734950309
                })
            end
        end
    end,
})
PlayerTab:CreateToggle({
    Name = "Enable Anti-Ragdoll",
    CurrentValue = false,
    Callback = function(Value)
        AntiRagdollEnabled = Value

        local lp = game.Players.LocalPlayer
        local char = lp.Character or lp.CharacterAdded:Wait()
        local humanoid = char:WaitForChild("Humanoid")

        if Value then
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

            Rayfield:Notify({
                Title = "Anti-Ragdoll Active",
                Content = "Karaktermu sekarang anti-jatuh!",
                Duration = 3
            })
        else
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        end
    end,
})
game:GetService("RunService").Stepped:Connect(function()
    if AntiRagdollEnabled then
        local lp = game.Players.LocalPlayer
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            local hum = lp.Character.Humanoid
            if hum:GetState() == Enum.HumanoidStateType.Physics or hum:GetState() == Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
    end
end)
PlayerTab:CreateToggle({
    Name = "Enable Adidas Animation",
    CurrentValue = false,
    Callback = function(Value)
        AdidasActive = Value
        local lp = game.Players.LocalPlayer
        local char = lp.Character or lp.CharacterAdded:Wait()
        local hum = char:WaitForChild("Humanoid")

        if Value then
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://180435571"
            AdidasTrack = hum:LoadAnimation(anim)
            AdidasTrack.Looped = true
            AdidasTrack:Play()

            Rayfield:Notify({
                Title = "Adidas Style",
                Content = "Animasi Adidas diaktifkan!",
                Duration = 3
            })
        else
            if AdidasTrack then
                AdidasTrack:Stop()
                AdidasTrack:Destroy()
            end
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(newChar)
    if AdidasActive then
        task.wait(1)
        local hum = newChar:WaitForChild("Humanoid")
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://180435571"
        AdidasTrack = hum:LoadAnimation(anim)
        AdidasTrack.Looped = true
        AdidasTrack:Play()
    end
end)
PlayerTab:CreateToggle({
    Name = "Invisible Mode",
    CurrentValue = false,
    Callback = function(Value)
        InvisibilityEnabled = Value
        local Character = game.Players.LocalPlayer.Character
        if not Character then return end
        if InvisibilityEnabled then
            for _, part in pairs(Character:GetDescendants()) do
                if part:IsA("BasePart") or part:IsA("Decal") then
                    OriginalMaterials[part] = part.Transparency
                    part.Transparency = 1
                end
            end
            if Character:FindFirstChild("Head") and Character.Head:FindFirstChild("Nametag") then
                Character.Head.Nametag.Enabled = false
            end

            Rayfield:Notify({ Title = "Invisible", Content = "Karakter kamu sekarang transparan!", Duration = 3 })
        else
            for part, transparency in pairs(OriginalMaterials) do
                if part and part.Parent then
                    part.Transparency = transparency
                end
            end

            Rayfield:Notify({ Title = "Invisible", Content = "Karakter kembali terlihat.", Duration = 3 })
        end
    end,
})
local PhantomActive = false
PlayerTab:CreateToggle({
    Name = "Phantom Step Trail",
    CurrentValue = false,
    Flag = "PhantomTrail",
    Callback = function(Value)
        PhantomActive = Value
        if PhantomActive then
            task.spawn(function()
                local char = LP.Character
                local root = char:WaitForChild("HumanoidRootPart")
                while PhantomActive and char and char.Parent do
                    if root.Velocity.Magnitude > 5 then
                        char.Archivable = true
                        local ghost = char:Clone()
                        char.Archivable = false
                        
                        for _, obj in pairs(ghost:GetDescendants()) do
                            if obj:IsA("BasePart") then
                                obj.Anchored = true
                                obj.CanCollide = false
                                obj.Material = Enum.Material.Glass
                                obj.Transparency = 0.6
                                obj.Color = Color3.fromHSV(tick() * 0.5 % 1, 0.8, 1) -- Sinkronisasi warna RGB
                            elseif obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("Humanoid") then
                                obj:Destroy()
                            end
                        end
                        
                        ghost.Parent = workspace
                        
                        task.spawn(function()
                            for i = 0.6, 1, 0.05 do
                                for _, p in pairs(ghost:GetChildren()) do
                                    if p:IsA("BasePart") then p.Transparency = i end
                                end
                                task.wait(0.04)
                            end
                            ghost:Destroy()
                        end)
                    end
                    task.wait(0.2)
                end
            end)
        end
    end,
})
local ClickKillEnabled = false
PlayerTab:CreateToggle({
    Name = "One Click Kill",
    CurrentValue = false,
    Callback = function(Value)
        ClickKillEnabled = Value
    end,
})
spawn(function()
    while task.wait(1) do
        if _G.AlwaysDay then Lighting.ClockTime = 12 end
    end
end)
PlayerTab:CreateToggle({
    Name = "God Flight (Gravity Control)",
    CurrentValue = false,
    Flag = "GodFlight",
    Callback = function(Value)
        if Value then
            game.Workspace.Gravity = 0
            Rayfield:Notify({ Title = "God Mode", Content = "Gravitasi dinonaktifkan.", Duration = 2 })
        else
            game.Workspace.Gravity = 196.2
            Rayfield:Notify({ Title = "God Mode", Content = "Gravitasi normal.", Duration = 2 })
        end
    end,
})
PlayerTab:CreateButton({
    Name = "Fly Jump (Infinite Jump)",
    Callback = function()
        game:GetService("UserInputService").JumpRequest:Connect(function()
            LP.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
        end)
    end,
})
PlayerTab:CreateButton({
    Name = "Disable Speed Lock)",
    Callback = function()
        applySpeedLock(30)
        Rayfield:Notify({ Title = "Applied", Content = "Server speed lock disabled!", Duration = 2 })
    end,
})
local function GiveTool(toolName, callbackFunction)
    local player = game.Players.LocalPlayer
    local function create()
        local tool = Instance.new("Tool")
        tool.Name = toolName
        tool.RequiresHandle = false
        tool.CanBeDropped = false
        tool.Activated:Connect(function()
            callbackFunction(tool)
        end)
        tool.Parent = player:WaitForChild("Backpack")
        local sg = player:FindFirstChild("StarterGear")
        if sg then
            local toolClone = tool:Clone()
            toolClone.Parent = sg
        end
    end
    create()
    Rayfield:Notify({
        Title = "Tool System",
        Content = toolName .. " telah siap di tas!",
        Image = 4483362458,
        Duration = 2
    })
end
PlayerTab:CreateSection("Special Tools")
PlayerTab:CreateButton({
    Name = "Speed Item",
    Callback = function()
        local tool = Instance.new("Tool")
        tool.Name = "Speed Boost"
        tool.RequiresHandle = true

        local handle = Instance.new("Part")
        handle.Name = "Handle"
        handle.Size = Vector3.new(1, 1, 1)
        handle.Color = Color3.fromRGB(255, 255, 0)
        handle.Material = Enum.Material.Neon
        handle.Parent = tool

        -- Fungsi otomatis saat item dipakai
        tool.Equipped:Connect(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                LP.Character.Humanoid.WalkSpeed = FastSpeedValue
            end
        end)

        tool.Unequipped:Connect(function()
            if LP.Character and LP.Character:FindFirstChild("Humanoid") then
                -- Kamu bisa ganti 16 dengan variabel WalkSpeed utama jika mau
                LP.Character.Humanoid.WalkSpeed = 16
            end
        end)

        tool.Parent = LP.Backpack
    end,
})
PlayerTab:CreateButton({
    Name = "TP Tool",
    Callback = function()
        GiveTool("TP Tool", function()
            local player = game.Players.LocalPlayer
            local mouse = player:GetMouse()
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local s = Instance.new("Sound", char.HumanoidRootPart)
                s.SoundId = "rbxassetid://154433391"
                s:Play()
                char.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
                game:GetService("Debris"):AddItem(s, 1)
            end
        end)
    end,
})

PlayerTab:CreateButton({
    Name = "Kill Tool",
    Callback = function()
        GiveTool("Click Kill", function()
            local player = game.Players.LocalPlayer
            local mouse = player:GetMouse()
            local target = mouse.Target
            if target and target.Parent then
                local char = target.Parent
                local hum = char:FindFirstChildOfClass("Humanoid") or
                    (char.Parent and char.Parent:FindFirstChildOfClass("Humanoid"))

                if hum and char.Name ~= player.Name then
                    hum.Health = 0
                    if char:FindFirstChild("Head") and char.Head:FindFirstChild("Neck") then
                        char.Head.Neck:Destroy()
                    end
                end
            end
        end)
    end,
})
PlayerTab:CreateButton({
    Name = "Heal Stick",
    Callback = function()
        local player = game.Players.LocalPlayer
        local backpack = player:FindFirstChild("Backpack")
        if not backpack then return end
        local tool = Instance.new("Tool")
        tool.Name = "Emerald Heal Stick"
        tool.RequiresHandle = true
        tool.CanBeDropped = false
        local handle = Instance.new("Part")
        handle.Name = "Handle"
        handle.Size = Vector3.new(0.2, 3.5, 0.2)
        handle.Color = Color3.fromRGB(46, 204, 113)
        handle.Material = Enum.Material.Neon
        handle.Parent = tool
        local idleParticles = Instance.new("ParticleEmitter", handle)
        idleParticles.Texture = "rbxassetid://241381387"
        idleParticles.Color = ColorSequence.new(Color3.fromRGB(0, 255, 127))
        idleParticles.Rate = 5
        idleParticles.Speed = NumberRange.new(1)
        idleParticles.Size = NumberSequence.new(0.2)
        idleParticles.Transparency = NumberSequence.new(0.5, 1)
        tool.Activated:Connect(function()
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if hum and root then
                local s = Instance.new("Sound", handle)
                s.SoundId = "rbxassetid://459523035"
                s.Volume = 0.7
                s:Play()
                game:GetService("Debris"):AddItem(s, 1)
                local burst = idleParticles:Clone()
                burst.Parent = root
                burst.Rate = 0
                burst.Speed = NumberRange.new(5, 12)
                burst.Lifetime = NumberRange.new(0.5, 1)
                burst.Parent = root
                burst:Emit(50)
                game:GetService("Debris"):AddItem(burst, 1.5)
                hum.Health = hum.MaxHealth
                Rayfield:Notify({
                    Title = "Vanz Hub | Healing",
                    Content = "Kesehatan pulih sepenuhnya!",
                    Duration = 2,
                    Image = 4483362458
                })
            end
        end)
        tool.Parent = backpack
        Rayfield:Notify({
            Title = "Item Received",
            Content = "Emerald Heal Stick telah ditambahkan ke Backpack.",
            Duration = 3
        })
    end,
})
PlayerTab:CreateButton({
    Name = "God Wand",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        if not Character or not Character:FindFirstChild("RightHand") then return end
        local Wand = Instance.new("Part")
        Wand.Name = "GodWand"
        Wand.Size = Vector3.new(0.2, 5, 0.2)
        Wand.Transparency = 0.3
        Wand.Material = Enum.Material.Neon
        Wand.Color = Color3.fromRGB(255, 215, 0)
        Wand.Parent = Character
        local Attachment = Instance.new("Attachment", Wand)
        local Particles = Instance.new("ParticleEmitter", Attachment)
        Particles.Texture = "rbxassetid://243132757"
        Particles.Size = NumberSequence.new(0.2, 0)
        Particles.Rate = 50
        Particles.Speed = NumberRange.new(2)
        Particles.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 215, 0))
        local Weld = Instance.new("Weld")
        Weld.Part0 = Character.RightHand
        Weld.Part1 = Wand
        Weld.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(math.rad(90), 0, 0)
        Weld.Parent = Wand
        local UIS = game:GetService("UserInputService")
        local Connection
        Connection = UIS.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if not Wand.Parent then
                Connection:Disconnect()
                return
            end

            if input.KeyCode == Enum.KeyCode.Delete then
                local Explosion = Instance.new("Explosion")
                Explosion.Position = Character.HumanoidRootPart.Position +
                    (Character.HumanoidRootPart.CFrame.LookVector * 10)
                Explosion.BlastRadius = 20
                Explosion.BlastPressure = 500000
                Explosion.Parent = game.Workspace
                Rayfield:Notify({
                    Title = "God Power",
                    Content = "Divine Strike Released!",
                    Duration = 2,
                    Image = 4483362458,
                })
            end
        end)

        Rayfield:Notify({
            Title = "Item Created",
            Content = "Tongkat Dewa terpasang. Tekan 'E' untuk menghancurkan!",
            Duration = 5,
            Image = 4483362458,
        })
    end,
})
PlayerTab:CreateButton({
    Name = "Clear Backpack",
    Interact = "Clean",
    Callback = function()
        ClearInventory()
        Rayfield:Notify({
            Title = "Inventory System",
            Content = "Semua item di backpack telah dibersihkan!",
            Duration = 3,
            Image = "trash-2"
        })
    end,
})
PlayerTab:CreateSection("Character Appearance")
local AuraColor = Color3.fromRGB(255, 255, 255)
local AuraEnabled = false

PlayerTab:CreateToggle({
    Name = "Supreme Aura",
    CurrentValue = false,
    Callback = function(Value)
        AuraEnabled = Value
        ManageAura(AuraEnabled, AuraColor)
    end,
})

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.R then
        FullRandomClone()
    end
end)
local TrailActive = false
PlayerTab:CreateToggle({
    Name = "Kinetic Luxury Trail",
    CurrentValue = false,
    Flag = "LuxuryTrail",
    Callback = function(Value)
        TrailActive = Value
        if TrailActive then
            task.spawn(function()
                local char = LP.Character
                local root = char:WaitForChild("HumanoidRootPart")
                while TrailActive and char and char.Parent do
                    if root.Velocity.Magnitude > 1 then
                        local p = Instance.new("Part")
                        p.Size = Vector3.new(3, 0.1, 3)
                        p.Material = Enum.Material.Glass
                        p.Transparency = 0.5
                        p.CanCollide = false
                        p.Massless = true
                        p.Anchored = true
                        p.CFrame = root.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, tick() * 3, 0)
                        p.Parent = workspace
                        
                        local m = Instance.new("SpecialMesh")
                        m.MeshId = "rbxassetid://11215414322"
                        m.Parent = p
                        
                        local rgb = Color3.fromHSV(tick() * 0.5 % 1, 0.8, 1)
                        p.Color = rgb
                        
                        task.spawn(function()
                            for i = 0.5, 1, 0.05 do
                                p.Transparency = i
                                task.wait(0.05)
                            end
                            p:Destroy()
                        end)
                    end
                    task.wait(0.1)
                end
            end)
        end
    end,
})
PlayerTab:CreateColorPicker({
    Name = "Aura Color",
    Color = Color3.fromRGB(255, 255, 255),
    Callback = function(Value)
        AuraColor = Value
        if AuraEnabled then
            ManageAura(true, AuraColor)
        end
    end
})

UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.E then
        local newState = not _G.Noclip
        NoclipToggle:Set(newState)
    end
end)
PlayerTab:CreateSection(" ")

local MusicTab = Window:CreateTab("Music", 4483362458)
local Sound = Instance.new("Sound", game.Workspace)
Sound.Name = "YTMusic_Global_Core"
Sound.Volume = 0.5
Sound.PlaybackSpeed = 1
Sound.Looped = false
local Reverb = Instance.new("ReverbSoundEffect", Sound)
Reverb.Enabled = false
local Distort = Instance.new("DistortionSoundEffect", Sound)
Distort.Enabled = false
Distort.Level = 0.5
local Echo = Instance.new("EchoSoundEffect", Sound)
Echo.Enabled = false
Echo.Delay = 0.3
Echo.Feedback = 0.5
MusicTab:CreateSection("Playlist Cepat")
MusicTab:CreateDropdown({
    Name = "Pilih Lagu",
    Options = { "DJ PLAY A CHRISTMAS SONG", "DJ TEMAN GHIBAH", "Selalu Di Sisi", "Janji Kami", "Dekat Selalu", "Jangan Pergi", "Senyap Dalam Cinta", "Tak Ada Cinta" },
    CurrentOption = { "DJ PLAY A CHRISTMAS SONG" },
    MultipleOptions = false,
    Callback = function(Option)
        local ids = {
            ["DJ PLAY A CHRISTMAS SONG"] = "139527393347681",
            ["DJ TEMAN GHIBAH"] = "137657207613132",
            ["Selalu Di Sisi"] = "140521260325790",
            ["Janji Kami"] = "140273252771261",
            ["Dekat Selalu"] = "139246144993743",
            ["Jangan Pergi"] = "135718271696932",
            ["Senyap Dalam Cinta"] = "134080487231612",
            ["Tak Ada Cinta"] = "132994203895318"
        }
        Sound.SoundId = "rbxassetid://" .. ids[Option[1]]
        Sound:Play()
    end,
})
MusicTab:CreateSection("Kontrol Pemutaran")
MusicTab:CreateButton({
    Name = "Start / Resume",
    Info = "Melanjutkan musik yang sedang dihentikan",
    Callback = function()
        if Sound.SoundId ~= "" then
            Sound:Resume()
            Rayfield:Notify({
                Title = "Music Started",
                Content = "Memutar kembali musik...",
                Duration = 2,
                Image = 4483362458,
            })
        else
            Rayfield:Notify({
                Title = "Peringatan",
                Content = "Pilih lagu terlebih dahulu dari playlist!",
                Duration = 3,
            })
        end
    end,
})
MusicTab:CreateButton({
    Name = "Pause",
    Info = "Menghentikan musik sementara",
    Callback = function()
        if Sound.IsPlaying then
            Sound:Pause()
            Rayfield:Notify({
                Title = "Music Paused",
                Content = "Musik dihentikan sementara.",
                Duration = 2,
                Image = 4483362458,
            })
        end
    end,
})
MusicTab:CreateButton({
    Name = "Stop",
    Info = "Menghentikan musik sepenuhnya",
    Callback = function()
        Sound:Stop()
        Rayfield:Notify({
            Title = "Music Stopped",
            Content = "Musik dimatikan.",
            Duration = 2,
            Image = 4483362458,
        })
    end,
})
MusicTab:CreateSection("Pengaturan Volume & Pitch")
MusicTab:CreateSlider({
    Name = "Volume Utama",
    Range = { 0, 10 },
    Increment = 1,
    Suffix = "Level",
    CurrentValue = 5,
    Callback = function(Value)
        Sound.Volume = Value / 10
    end,
})
MusicTab:CreateSlider({
    Name = "Playback Speed (Pitch)",
    Range = { 5, 20 },
    Increment = 1,
    Suffix = "x Speed",
    CurrentValue = 10,
    Callback = function(Value)
        Sound.PlaybackSpeed = Value / 10
    end,
})

MusicTab:CreateSection("Efek Suara Tambahan")
MusicTab:CreateToggle({
    Name = "Efek Gema (Reverb)",
    CurrentValue = false,
    Callback = function(Value)
        Reverb.Enabled = Value
    end,
})

MusicTab:CreateToggle({
    Name = "Efek Distorsi (Bass Boosted)",
    CurrentValue = false,
    Callback = function(Value)
        Distort.Enabled = Value
    end,
})
MusicTab:CreateToggle({
    Name = "Efek Echo (Delay)",
    CurrentValue = false,
    Callback = function(Value)
        Echo.Enabled = Value
    end,
})
MusicTab:CreateSection(" ")
local PresetTab = Window:CreateTab("Presets", 4483362458)

-- Fungsi Helper untuk Ganti Animasi Jalan
local function ChangeAnim(animId)
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local animate = char:WaitForChild("Animate")

    -- Mengganti ID di folder Walk dan Run
    animate.walk.WalkAnim.AnimationId = "rbxassetid://" .. animId
    animate.run.RunAnim.AnimationId = "rbxassetid://" .. animId

    -- Memberi notifikasi sukses
    Rayfield:Notify({
        Title = "Animation Applied",
        Content = "Berhasil memuat animasi dari Marketplace!",
        Duration = 3,
        Image = 4483362458,
    })
end

local function PlayEmote(id)
    local char = game.Players.LocalPlayer.Character
    if char then
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        local anim = Instance.new("Animation")
        anim.AnimationId = "rbxassetid://" .. id
        local loadAnim = humanoid:LoadAnimation(anim)
        loadAnim:Play()
        Rayfield:Notify({ Title = "Emote", Content = "Memainkan Emote ID: " .. id, Duration = 2 })
    end
end
local function InjectZombieWalk()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Animate") then
        -- ID Zombie Walk yang paling kompatibel
        local walkId = "rbxassetid://616150771"
        local runId = "rbxassetid://616163682"
        local idleId = "rbxassetid://616153532"

        -- Mengganti ID di dalam script Animate
        char.Animate.walk.WalkAnim.AnimationId = walkId
        char.Animate.run.RunAnim.AnimationId = runId
        char.Animate.idle.Animation1.AnimationId = idleId
        char.Animate.idle.Animation2.AnimationId = idleId

        -- TRIK JJSPLOIT: Memaksa Humanoid refresh animasi
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            -- Mematikan sejenak state berjalan agar animasi ke-reset
            humanoid:ChangeState(Enum.HumanoidStateType.Landed)
            -- Memutar animasi sebentar agar engine sadar ID berubah
            local anim = Instance.new("Animation")
            anim.AnimationId = walkId
            local load = humanoid:LoadAnimation(anim)
            load:Play()
            load:Stop()
        end

        Rayfield:Notify({ Title = "Success", Content = "Zombie Walk Injected!", Duration = 3 })
    end
end
local UserInputService = game:GetService("UserInputService")

-- Fungsi pendeteksi Keybind
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.KeypadThree then
        InjectZombieWalk()
    end
end)
player.CharacterAdded:Connect(function()
    task.wait(1)
    Rayfield:Notify({ Title = "Character Reset", Content = "Tekan Numpad 3 untuk Re-Inject Zombie Walk", Duration = 3 })
end)
--- TAB PRESETS ---

PresetTab:CreateSection("Animation Package Presets (Walk/Run)")

PresetTab:CreateDropdown({
    Name = "Pilih Animasi Paket",
    Options = {
        "Ninja (Official)",
        "Zombie (Official)",
        "Levitation (Official)"
    },
    CurrentOption = "Pilih...",
    Callback = function(Option)
        local ids = {
            ["Ninja (Official)"] = "656121766",
            ["Zombie (Official)"] = "616150771",
            ["Levitation (Official)"] = "616156119"
        }

        local selectedId = ids[Option[1]]
        if selectedId then
            ChangeAnim(selectedId)
        end
    end,
})

PresetTab:CreateSection("Emote Presets")
PresetTab:CreateDropdown({
    Name = "Pilih Emote Populer",
    Options = { "Monkey", "Floss", "Hype", "Orange Justice", "The Robot", "Tidy" },
    CurrentOption = "Pilih...",
    MultipleOptions = false,
    Callback = function(Option)
        local ids = {
            ["Monkey"] = "12157222012",
            ["Floss"] = "5915773155",
            ["Hype"] = "3696756800",
            ["Orange Justice"] = "3696757124",
            ["The Robot"] = "3696756041",
            ["Tidy"] = "89463618231199"
        }
        PlayEmote(ids[Option[1]])
    end,
})
PresetTab:CreateSection("Character Presets")
PresetTab:CreateToggle({
    Name = "Aktifkan Pose R6",
    CurrentValue = false,
    Flag = "R6Toggle",
    Callback = function(Value)
        bendingEnabled = Value
        if not Value then
            -- Reset Otomatis saat dimatikan (Refresh Character)
            player.Character.Humanoid.Health = 0 -- Cara paling mudah reset joints R6
            Rayfield:Notify({ Title = "Reset", Content = "Karakter di-reset agar posisi normal.", Duration = 2 })
        end
    end,
})

PresetTab:CreateSlider({
    Name = "Bungkuk",
    Range = { 0, 5 },
    Increment = 0.1,
    Suffix = "Power",
    CurrentValue = 1,
    Flag = "BunkukSlider",
    Callback = function(Value) bendAmount = Value end,
})

PresetTab:CreateSlider({
    Name = "Lebar Tangan",
    Range = { 0, 5 },
    Increment = 0.1,
    Suffix = "Width",
    CurrentValue = 1,
    Flag = "TanganSlider",
    Callback = function(Value) armSpread = Value end,
})
PresetTab:CreateButton({
    Name = "Pakai Zombie Walk (Official)",
    Callback = function()
        InjectZombieWalk()
    end,
})
PresetTab:CreateSection(" ")

local TPTab = Window:CreateTab("Action", 4483362458)
TPTab:CreateSection("Player List")
local PlayerDrop = TPTab:CreateDropdown({
    Name = "Select Target Player",
    Options = { "Click Refresh..." },
    CurrentOption = { "" },
    MultipleOptions = false,
    Flag = "TargetDrop",
    Callback = function(Option)
        if Option and Option[1] ~= "" then
            SelectedTarget = Option[1]
            print("Target saat ini diset ke: " .. tostring(SelectedTarget))
        end
    end,
})
TPTab:CreateButton({
    Name = "Refresh Player List",
    Callback = function()   
        local pList = {}
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LP then table.insert(pList, v.Name) end
        end
        PlayerDrop:Refresh(pList)
    end,
})
TPTab:CreateSection("Action")
TPTab:CreateButton({
    Name = "Go To Player",
    Callback = function()
        local target = game.Players:FindFirstChild(SelectedTarget)

        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local myChar = game.Players.LocalPlayer.Character
            if myChar and myChar:FindFirstChild("HumanoidRootPart") then
                myChar.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
            end
        else
            Rayfield:Notify({
                Title = "Teleport Error",
                Content = "Target tidak ditemukan atau karakter belum spawn!",
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})
local LoopTP = false -- Variabel kontrol

TPTab:CreateToggle({
    Name = "Loop Teleport to Target",
    CurrentValue = false,
    Callback = function(Value)
        LoopTP = Value
        task.spawn(function()
            while LoopTP do
                local plrs = GetOtherPlayers()
                local target = plrs[CurrentIndex]

                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                        LP.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame *
                        CFrame.new(0, 1, 3)
                    end
                else
                    LoopTP = false
                    Rayfield:Notify({ Title = "Loop Stopped", Content = "Target hilang atau tidak ditemukan." })
                    break
                end
                task.wait(0.01)
            end
        end)
    end,
})
TPTab:CreateButton({
    Name = "Bring Player",
    Callback = function()
        local target = Players:FindFirstChild(SelectedTarget)
        if target then target.Character.HumanoidRootPart.CFrame = LP.Character.HumanoidRootPart.CFrame end
    end,
})
local CurrentIndex = 1
local Spectating = false
local function GetOtherPlayers()
    local plrs = {}
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LP then
            table.insert(plrs, v)
        end
    end
    return plrs
end
TPTab:CreateButton({
    Name = "Spectate",
    Callback = function()
        Spectating = not Spectating
        local plrs = GetOtherPlayers()

        if Spectating and #plrs > 0 then
            local target = plrs[CurrentIndex]
            if target and target.Character then
                workspace.CurrentCamera.CameraSubject = target.Character:FindFirstChild("Humanoid")
                Rayfield:Notify({
                    Title = "Spectating",
                    Content = "Spectating ke " .. target.Name,
                    Duration = 3,
                    Image = 10734946911
                })
            end
        else
            workspace.CurrentCamera.CameraSubject = LP.Character:FindFirstChild("Humanoid")
            Spectating = false
            Rayfield:Notify({
                Title = "Spectating Off",
                Duration = 3,
                Image = 10734946911
            })
        end
    end,
})
TPTab:CreateButton({
    Name = "Check Inventory",
    Callback = function()
        local plrs = GetOtherPlayers()
        local target = plrs[CurrentIndex]

        if target and target:FindFirstChild("Backpack") then
            local items = {}
            for _, item in pairs(target.Backpack:GetChildren()) do
                table.insert(items, item.Name)
            end

            local itemList = #items > 0 and table.concat(items, ", ") or "Kosong"
            Rayfield:Notify({
                Title = target.Name .. "'s Items",
                Content = itemList,
                Duration = 5
            })
        end
    end,
})
local HeadSit = false
TPTab:CreateToggle({
    Name = "Sit on Head (Behind)",
    CurrentValue = false,
    Callback = function(Value)
        HeadSit = Value
        if HeadSit then
            task.spawn(function()
                while HeadSit do
                    local targetPlayer = Players:FindFirstChild(SelectedTarget)
                    local character = LP.Character
                    if targetPlayer and targetPlayer.Character and character then
                        local targetHead = targetPlayer.Character:FindFirstChild("Head")
                        local hrp = character:FindFirstChild("HumanoidRootPart")
                        local hum = character:FindFirstChild("Humanoid")
                        if targetHead and hrp and hum then
                            hum.Sit = true
                            hrp.Velocity = Vector3.new(0, 0, 0)
                            hrp.CFrame = targetHead.CFrame * CFrame.new(0, 1.1, 1.2)
                            for _, part in pairs(character:GetDescendants()) do
                                if part:IsA("BasePart") and part.CanCollide then
                                    part.CanCollide = false
                                end
                            end
                        end
                    end
                    task.wait()
                end
                if LP.Character then
                    local hum = LP.Character:FindFirstChild("Humanoid")
                    if hum then hum.Sit = false end
                    for _, part in pairs(LP.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = true
                        end
                    end
                end
            end)
        end
    end,
})
local Confuse = false
TPTab:CreateToggle({
    Name = "Glitched Push",
    CurrentValue = false,
    Callback = function(Value)
        Confuse = Value
        while Confuse do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                -- Dorong sedikit ke arah acak
                targetPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(math.random(-1,1), 0, math.random(-1,1))
            end
            task.wait(0.5) -- Beri jeda agar terlihat seperti lag alami
        end
    end,
})
local ShadowMode = false

TPTab:CreateToggle({
    Name = "The Shadow (Always Behind)",
    CurrentValue = false,
    Callback = function(Value)
        ShadowMode = Value
        
        -- Mengatur transparansi karakter kamu
        for _, part in pairs(LP.Character:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                part.Transparency = Value and 0.5 or 0
            end
        end
        
        while ShadowMode do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                -- Posisi: 3 unit di belakang target
                LP.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
            end
            task.wait()
        end
    end,
})
local Trampoline = false
local TrampolinePad

TPTab:CreateToggle({
    Name = "Trampoline Target",
    CurrentValue = false,
    Callback = function(Value)
        Trampoline = Value
        if Trampoline then
            task.spawn(function()
                while Trampoline do
                    local targetPlayer = Players:FindFirstChild(SelectedTarget)
                    if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local targetRoot = targetPlayer.Character.HumanoidRootPart
                        local targetHum = targetPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if not TrampolinePad or not TrampolinePad.Parent then
                            TrampolinePad = Instance.new("Part")
                            TrampolinePad.Name = "VanzXTrampoline"
                            TrampolinePad.Size = Vector3.new(6, 0.4, 6)
                            TrampolinePad.Shape = Enum.PartType.Cylinder
                            TrampolinePad.Material = Enum.Material.Glass
                            TrampolinePad.Transparency = 0.4
                            TrampolinePad.Anchored = true
                            TrampolinePad.CanCollide = true 
                            TrampolinePad.Parent = workspace
                        end
                        local rgb = Color3.fromHSV(tick() * 0.4 % 1, 0.8, 1)
                        TrampolinePad.Color = rgb
                        TrampolinePad.CFrame = targetRoot.CFrame * CFrame.new(0, -3.2, 0) * CFrame.Angles(0, 0, math.rad(90))
                        local distance = (targetRoot.Position - TrampolinePad.Position).Magnitude
                        if distance < 3.8 and targetRoot.Velocity.Y <= 0 then
                            targetRoot.Velocity = Vector3.new(targetRoot.Velocity.X, 85, targetRoot.Velocity.Z)
                            task.spawn(function()
                                TrampolinePad.Material = Enum.Material.Neon
                                TrampolinePad.Transparency = 0.1
                                task.wait(0.1)
                                if TrampolinePad then
                                    TrampolinePad.Material = Enum.Material.Glass
                                    TrampolinePad.Transparency = 0.4
                                end
                            end)
                        end
                    else
                        if TrampolinePad then TrampolinePad:Destroy() end
                    end
                    task.wait()
                end
                if TrampolinePad then TrampolinePad:Destroy() end
            end)
        else
            if TrampolinePad then TrampolinePad:Destroy() end
        end
    end,
})
local Blinding = false
local BlindPart = Instance.new("Part")
BlindPart.Size = Vector3.new(10, 10, 0.5)
BlindPart.Color = Color3.new(0, 0, 0)
BlindPart.CanCollide = false
BlindPart.Anchored = true

TPTab:CreateToggle({
    Name = "Blind Target (Tutupi Layar)",
    CurrentValue = false,
    Callback = function(Value)
        Blinding = Value
        BlindPart.Parent = Blinding and game.Workspace or nil
        while Blinding do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Head") then
                BlindPart.CFrame = targetPlayer.Character.Head.CFrame * CFrame.new(0, 0, -1.5)
            end
            task.wait()
        end
    end,
})
local SeizureLoop = false

TPTab:CreateToggle({
    Name = "Camera Seizure Target",
    CurrentValue = false,
    Callback = function(Value)
        SeizureLoop = Value
        while SeizureLoop do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                targetPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(math.random(-50, 50), math.random(-50, 50), math.random(-50, 50))
            end
            task.wait(0.01)
        end
    end,
})
local AntiWeapon = false
TPTab:CreateToggle({
    Name = "Target Cant Use Weapon",
    CurrentValue = false,
    Callback = function(Value)
        AntiWeapon = Value
        while AntiWeapon do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character then
                local Tool = targetPlayer.Character:FindFirstChildOfClass("Tool")
                if Tool then
                    Tool.Parent = targetPlayer.Backpack
                end
            end
            task.wait(0.1)
        end
    end,
})
local LoopRagdoll = false

TPTab:CreateToggle({
    Name = "Permanent Trip (Mabuk)",
    CurrentValue = false,
    Callback = function(Value)
        LoopRagdoll = Value
        while LoopRagdoll do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Humanoid") then
                targetPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Ragdoll)
                targetPlayer.Character.Humanoid.Sit = true
            end
            task.wait(0.5)
        end
    end,
})
TPTab:CreateButton({
    Name = "Send Target to Gulag (Sky)",
    Callback = function()
        local targetPlayer = Players:FindFirstChild(SelectedTarget)
        if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
            targetPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 1000, 0)
        end
    end,
})
TPTab:CreateButton({
    Name = "Un-equip Target Tool",
    Callback = function()
        local targetPlayer = Players:FindFirstChild(SelectedTarget)
        if targetPlayer and targetPlayer.Character then
            local Hum = targetPlayer.Character:FindFirstChildOfClass("Humanoid")
            if Hum then
                Hum:UnequipTools() -- Memaksa semua item masuk kantong lagi
            end
        end
    end,
})
local Orbiting = false
local Angle = 0

TPTab:CreateToggle({
    Name = "Orbital Defense Mode",
    CurrentValue = false,
    Callback = function(Value)
        Orbiting = Value
        task.spawn(function()
            while Orbiting do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    Angle = Angle + 0.1 -- Kecepatan putar
                    local offset = Vector3.new(math.cos(Angle) * 10, 2, math.sin(Angle) * 10)
                    LP.Character.HumanoidRootPart.CFrame = CFrame.new(
                    target.Character.HumanoidRootPart.Position + offset, target.Character.HumanoidRootPart.Position)
                end
                task.wait()
            end
        end)
    end,
})
local HijackActive = false
TPTab:CreateToggle({
    Name = "POV Hijack (First Person)",
    CurrentValue = false,
    Callback = function(Value)
        HijackActive = Value
        if HijackActive then
            local target = GetOtherPlayers()[CurrentIndex]
            if target and target.Character then
                workspace.CurrentCamera.CameraSubject = target.Character:FindFirstChild("Head")
                workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                LP.CameraMaxZoomDistance = 0.5
            end
        else
            workspace.CurrentCamera.CameraSubject = LP.Character:FindFirstChild("Humanoid")
            LP.CameraMaxZoomDistance = 100
        end
    end,
})
local Spinning = false
TPTab:CreateToggle({
    Name = "Tornado Spin [ULTIMATE]",
    CurrentValue = false,
    Callback = function(Value)
        Spinning = Value
        task.spawn(function()
            local Spin = Instance.new("BodyAngularVelocity")
            Spin.MaxTorque = Vector3.new(0, math.huge, 0)
            Spin.P = 1000000

            while Spinning do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character and LP.Character then
                    Spin.Parent = LP.Character.HumanoidRootPart
                    Spin.AngularVelocity = Vector3.new(0, 100, 0)
                    LP.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 2, 5)
                else
                    Spin.Parent = nil
                end
                task.wait()
            end
            Spin:Destroy()
        end)
    end,
})
TPTab:CreateToggle({
    Name = "Target Action Listener",
    CurrentValue = false,
    Callback = function(Value)
        _G.ActionListener = Value
        task.spawn(function()
            while _G.ActionListener do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character and target.Character:FindFirstChild("Humanoid") then
                    local hum = target.Character.Humanoid
                    if hum:GetState() == Enum.HumanoidStateType.Jumping then
                        Rayfield:Notify({ Title = "Action", Content = target.Name .. " is JUMPING!", Duration = 1 })
                    end
                end
                task.wait(0.3)
            end
        end)
    end,
})
TPTab:CreateToggle({
    Name = "Ghost Spectate Mode",
    CurrentValue = false,
    Callback = function(Value)
        for _, part in pairs(LP.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = not Value
                part.Transparency = Value and 0.7 or 0
            end
        end
    end,
})
local DroneMode = false
DroneHeight = 15
TPTab:CreateToggle({
    Name = "Orbital Drone View",
    CurrentValue = false,
    Callback = function(Value)
        DroneMode = Value
        task.spawn(function()
            while DroneMode do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    LP.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame *
                    CFrame.new(0, DroneHeight, 10) * CFrame.Angles(math.rad(-90), 0, 0)
                end
                task.wait()
            end
        end)
    end,
})
local DroneMode = false
local DroneHeight = 15
local Smoothness = 0.12 
local RotationAngle = 0
local RotationSpeed = 0.5 
TPTab:CreateToggle({
    Name = "Pro Orbital Drone V3",
    CurrentValue = false,
    Callback = function(Value)
        DroneMode = Value
        
        local function TogglePhysics(state)
            if not LP.Character then return end
            for _, part in pairs(LP.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = not state
                    part.Transparency = state and 0.7 or 0 
                end
            end
        end
        
        TogglePhysics(Value)
        
        if DroneMode then
            task.spawn(function()
                local char = LP.Character
                if not char then return end
                local root = char:WaitForChild("HumanoidRootPart")
                local hum = char:WaitForChild("Humanoid")
                
                hum.PlatformStand = true
                
                local bp = Instance.new("BodyVelocity")
                bp.Velocity = Vector3.new(0, 0, 0)
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.Parent = root
                
                while DroneMode and char and char.Parent do
                    local target = GetOtherPlayers()[CurrentIndex]
                    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        RotationAngle = RotationAngle + RotationSpeed
                        local targetHRP = target.Character.HumanoidRootPart
                        
                        -- Menghitung posisi melingkar di atas target
                        local radiusOffset = CFrame.Angles(0, math.rad(RotationAngle), 0) * CFrame.new(0, DroneHeight, 4)
                        local targetPos = targetHRP.Position + radiusOffset.Position
                        
                        -- Logika LookAt: Memaksa karakter menghadap dan mengunci target di bawahnya
                        -- Ditambahkan kemiringan (tilt) 15 derajat ke arah depan pergerakan agar estetis
                        local goalCFrame = CFrame.new(targetPos, targetHRP.Position) * CFrame.Angles(math.rad(-15), 0, 0)
                        
                        root.CFrame = root.CFrame:Lerp(goalCFrame, Smoothness)
                        root.Velocity = Vector3.new(0, 0, 0)
                    end
                    task.wait()
                end
                
                if bp then bp:Destroy() end
                if hum then 
                    hum.PlatformStand = false
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
                TogglePhysics(false)
            end)
        end
    end,
})
local DrunkActive = false
TPTab:CreateToggle({
    Name = "Drunk Walk Target",
    CurrentValue = false,
    Flag = "DrunkWalk",
    Callback = function(Value)
        DrunkActive = Value
        if DrunkActive then
            task.spawn(function()
                while DrunkActive do
                    local target = GetOtherPlayers()[CurrentIndex]
                    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                        local hrp = target.Character.HumanoidRootPart
                        local randomForce = Vector3.new(math.random(-15, 15), 0, math.random(-15, 15))
                        hrp.Velocity = hrp.Velocity + randomForce
                    end
                    task.wait(0.3)
                end
            end)
        end
    end,
})
local DroneMode = false
local DroneHeight = 15
local Smoothness = 0.12 
local RotationAngle = 0
local RotationSpeed = 0.5 
local DroneTargetMode = "Target"

TPTab:CreateDropdown({
    Name = "Drone Mode Type",
    Options = {"Target", "Random"},
    CurrentOption = "Target",
    MultipleOptions = false,
    Callback = function(Option)
        DroneTargetMode = type(Option) == "table" and Option[1] or Option
    end,
})
TPTab:CreateToggle({
    Name = "Pro Orbital Drone V3",
    CurrentValue = false,
    Callback = function(Value)
        DroneMode = Value
        local function TogglePhysics(state)
            if not LP.Character then return end
            for _, part in pairs(LP.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = not state
                    part.Transparency = state and 0.7 or 0 
                end
            end
        end
        TogglePhysics(Value)
        if DroneMode then
            task.spawn(function()
                local bp = Instance.new("BodyVelocity")
                bp.Velocity = Vector3.new(0, 0, 0)
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.Parent = LP.Character.HumanoidRootPart
                
                local randomTarget = nil
                local lastTargetSwitch = 0
                local switchInterval = 5 -- Ganti target random setiap 5 detik
                
                while DroneMode do
                    local target = nil
                    local playersList = GetOtherPlayers()
                    
                    if DroneTargetMode == "Target" then
                        -- Mode Target Manual (Berdasarkan CurrentIndex)
                        target = playersList[CurrentIndex]
                    elseif DroneTargetMode == "Random" then
                        -- Validasi apakah target random masih ada dan hidup
                        local targetValid = randomTarget and randomTarget.Parent and randomTarget.Character and randomTarget.Character:FindFirstChild("HumanoidRootPart")
                        
                        -- Mode Random Player (Ganti berkala atau jika target hilang/mati)
                        if #playersList > 0 then
                            if not targetValid or (tick() - lastTargetSwitch > switchInterval) then
                                randomTarget = playersList[math.random(1, #playersList)]
                                lastTargetSwitch = tick()
                            end
                            target = randomTarget
                        else
                            target = nil
                        end
                    end -- DI SINI: Menutup pengecekan DroneTargetMode yang tadinya hilang
                    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                        RotationAngle = RotationAngle + RotationSpeed
                        local targetHRP = target.Character.HumanoidRootPart
                        
                        local goalCFrame = targetHRP.CFrame * 
                                           CFrame.Angles(0, math.rad(RotationAngle), 0) * 
                                           CFrame.new(0, DroneHeight, 0) * 
                                           CFrame.Angles(math.rad(-90), 0, 0)
                        
                        LP.Character.HumanoidRootPart.CFrame = LP.Character.HumanoidRootPart.CFrame:Lerp(goalCFrame, Smoothness)
                        LP.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                    end
                    task.wait()
                end
                
                if bp then bp:Destroy() end
                TogglePhysics(false)
            end)
        end
    end,
})
local IceActive = false
TPTab:CreateToggle({
    Name = "Extreme Friction (Ice)",
    CurrentValue = false,
    Flag = "IceWalk",
    Callback = function(Value)
        IceActive = Value
        task.spawn(function()
            while IceActive do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character then
                    for _, part in pairs(target.Character:GetChildren()) do
                        if part:IsA("BasePart") then
                            part.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    end,
})
TPTab:CreateToggle({
    Name = "Proximity Danger Alarm",
    CurrentValue = false,
    Callback = function(Value)
        _G.Alarm = Value
        task.spawn(function()
            while _G.Alarm do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character and LP.Character then
                    local dist = (target.Character.HumanoidRootPart.Position - LP.Character.HumanoidRootPart.Position)
                    .Magnitude
                    if dist < 50 then
                        local sound = Instance.new("Sound", game.Workspace)
                        sound.SoundId = "rbxassetid://138090596" 
                        sound:Play()
                        game:GetService("Debris"):AddItem(sound, 1)
                        task.wait(dist / 50) 
                    end
                end
                task.wait(0.5)
            end
        end)
    end,
})
TPTab:CreateButton({
    Name = "Fake Death (Ghost State)",
    Callback = function()
        if LP.Character and LP.Character:FindFirstChild("Humanoid") then
            LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Dead)
            for _, v in pairs(LP.Character:GetChildren()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
            Rayfield:Notify({ Title = "Ghost Mode", Content = "Kamu terlihat mati bagi pemain lain." })
        end
    end,
})
TPTab:CreateToggle({
    Name = "Monitor Target Ping/FPS",
    CurrentValue = false,
    Callback = function(Value)
        _G.PingWatch = Value
        task.spawn(function()
            while _G.PingWatch do
                local target = GetOtherPlayers()[CurrentIndex]
                if target then
                    local p = target:GetNetworkPing() * 1000 -- Convert ke ms
                    Rayfield:Notify({
                        Title = "Network: " .. target.Name,
                        Content = string.format("Latency: %.1f ms", p),
                        Duration = 1
                    })
                end
                task.wait(2)
            end
        end)
    end,
})
local SmoothActive = false
TPTab:CreateToggle({
    Name = "Cinematic Smooth Follow",
    CurrentValue = false,
    Callback = function(Value)
        SmoothActive = Value
        task.spawn(function()
            while SmoothActive do
                local target = GetOtherPlayers()[CurrentIndex]
                if target and target.Character then
                    local targetPos = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 2, 10)
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(targetPos, 0.1)
                end
                task.wait()
            end
        end)
    end,
})
local Jammer = false

TPTab:CreateToggle({
    Name = "Weapon Jammer (Macet)",
    CurrentValue = false,
    Callback = function(Value)
        Jammer = Value
        while Jammer do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character then
                local tool = targetPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then
                    -- Paksa unequip dan equip kembali dengan sangat cepat
                    tool.Parent = targetPlayer.Backpack
                    task.wait()
                    tool.Parent = targetPlayer.Character
                end
            end
            task.wait(0.5)
        end
    end,
})
local GhostSound = false

TPTab:CreateToggle({
    Name = "Ghost Sound Prank",
    CurrentValue = false,
    Callback = function(Value)
        GhostSound = Value
        local IDs = {"rbxassetid://142383342", "rbxassetid://156744602", "rbxassetid://130767405"} -- Suara langkah & tembakan
        while GhostSound do
            local targetPlayer = Players:FindFirstChild(SelectedTarget)
            if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Head") then
                local s = Instance.new("Sound", targetPlayer.Character.Head)
                s.SoundId = IDs[math.random(1, #IDs)]
                s.Volume = 2
                s:Play()
                game:GetService("Debris"):AddItem(s, 2)
            end
            task.wait(math.random(2, 5)) -- Jeda acak biar ga ketauan
        end
    end,
})
local ShadowClone = false

TPTab:CreateToggle({
    Name = "Shadow Clone Stalker",
    CurrentValue = false,
    Callback = function(Value)
        ShadowClone = Value
        if ShadowClone then
            task.spawn(function()
                while ShadowClone do
                    local targetPlayer = Players:FindFirstChild(SelectedTarget)
                    local myChar = LP.Character
                    if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") and myChar then
                        local targetRoot = targetPlayer.Character.HumanoidRootPart
                        targetPlayer.Character.Archivable = true
                        local clone = targetPlayer.Character:Clone()
                        targetPlayer.Character.Archivable = false
                        for _, obj in pairs(clone:GetDescendants()) do
                            if obj:IsA("Script") or obj:IsA("LocalScript") or obj:IsA("Animate") or obj:IsA("UIAspectRatioConstraint") then
                                obj:Destroy()
                            elseif obj:IsA("BasePart") then
                                obj.Anchored = true
                                obj.CanCollide = false
                                obj.Material = Enum.Material.Glass
                                obj.Transparency = 0.6
                                local rgb = Color3.fromHSV(tick() * 0.4 % 1, 0.8, 1)
                                obj.Color = rgb
                            elseif obj:IsA("Decal") or obj:IsA("Texture") then
                                obj:Destroy() 
                            end
                        end
                        local cloneRoot = clone:FindFirstChild("HumanoidRootPart")
                        local cloneHum = clone:FindFirstChildOfClass("Humanoid")
                        if cloneRoot then
                            if cloneHum then cloneHum:Destroy() end 
                            cloneRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 4)
                            local attach = Instance.new("Attachment", cloneRoot)
                            local emit = Instance.new("ParticleEmitter")
                            emit.Texture = "rbxassetid://11400262145" 
                            emit.Size = NumberSequence.new(0.5, 0)
                            emit.Lifetime = NumberRange.new(0.5, 1.5)
                            emit.Rate = 15
                            emit.Speed = NumberRange.new(1, 2)
                            emit.VelocitySpread = 45
                            emit.Acceleration = Vector3.new(0, -1, 0)
                            emit.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
                            emit.Parent = attach
                            clone.Parent = workspace
                            task.spawn(function()
                                task.wait(0.3)
                                for i = 0.6, 1, 0.08 do
                                    for _, part in pairs(clone:GetChildren()) do
                                        if part:IsA("BasePart") then
                                            part.Transparency = i
                                        end
                                    end
                                    task.wait(0.02)
                                end
                                clone:Destroy()
                            end)
                        else
                            clone:Destroy()
                        end
                    end
                    task.wait(0.4)
                end
            end)
        end
    end,
})
local GiveDoubleJump = false
TPTab:CreateToggle({
    Name = "Give Double Jump to Target",
    CurrentValue = false,
    Flag = "GiveDJFlag",
    Callback = function(Value)
        GiveDoubleJump = Value
    end,
})
task.spawn(function()
    while task.wait(0.1) do
        if GiveDoubleJump and SelectedTarget then
            local TargetPlayer = game.Players:FindFirstChild(SelectedTarget)
            if TargetPlayer and TargetPlayer.Character then
                local Root = TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local Hum = TargetPlayer.Character:FindFirstChildOfClass("Humanoid")

                if Hum and Hum:GetState() == Enum.HumanoidStateType.Freefall then
                    if Root then
                        Root.Velocity = Vector3.new(Root.Velocity.X, 50, Root.Velocity.Z)
                        task.wait(0.5)
                    end
                end
            end
        end
    end
end)
local SelectedItemName = nil

TPTab:CreateSection("Give Item via Teleport")

-- Dropdown untuk memilih Item di Backpack Anda
local ItemDrop = TPTab:CreateDropdown({
    Name = "Select Your Item",
    Options = { "Click Refresh..." },
    CurrentOption = { "" },
    MultipleOptions = false,
    Flag = "ItemDrop",
    Callback = function(Option)
        if Option and Option[1] ~= "" then
            SelectedItemName = Option[1]
        end
    end,
})

-- Button untuk Refresh Daftar Item (dan update Player List sekaligus)
TPTab:CreateButton({
    Name = "Refresh Item & Player List",
    Callback = function()
        -- Update Player List
        local pList = {}
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= game.Players.LocalPlayer then table.insert(pList, v.Name) end
        end
        PlayerDrop:Refresh(pList)

        -- Update Item List
        local iList = {}
        for _, v in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
            if v:IsA("Tool") then table.insert(iList, v.Name) end
        end
        ItemDrop:Refresh(iList)
    end,
})
TPTab:CreateButton({
    Name = "Give Selected Item",
    Interact = "Transfer",
    Image = 10734946911, -- Icon Gift/Box
    Callback = function()
        local LP = game.Players.LocalPlayer
        local targetPlayer = game.Players:FindFirstChild(SelectedTarget or "")
        local tool = LP.Backpack:FindFirstChild(SelectedItemName or "") or
            (LP.Character and LP.Character:FindFirstChild(SelectedItemName or ""))

        if targetPlayer and targetPlayer.Character and tool then
            local targetHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if targetHRP then
                tool.Parent = workspace

                local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart")
                if handle then
                    handle.CFrame = targetHRP.CFrame -- Teleport ke posisi target

                    Rayfield:Notify({
                        Title = "Item Given",
                        Content = "Berhasil mengirim " .. tool.Name .. " ke " .. targetPlayer.Name,
                        Duration = 3,
                        Image = 10734946911
                    })
                end
            end
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Pastikan Target dan Item sudah dipilih!",
                Duration = 3,
                Image = 10734950056
            })
        end
    end,
})
TPTab:CreateSection("Clone And Reset")
TPTab:CreateButton({
    Name = "Avatar TQuan",
    Callback = function()
        local Player = game.Players.LocalPlayer
        local Character = Player.Character
        if not Character then return end

        local function applyClothing(className, assetId)
            local item = Character:FindFirstChildOfClass(className)
            if not item then
                item = Instance.new(className, Character)
            end
            item[className == "Shirt" and "ShirtTemplate" or "PantsTemplate"] = "rbxassetid://" .. assetId
        end

        local function applyAccessory(accessoryType, assetId)
            for _, acc in pairs(Character:GetChildren()) do
                if acc:IsA("Accessory") then
                    local handle = acc:FindFirstChild("Handle")
                    if handle then
                        local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                    end
                end
            end
        end

        -- Eksekusi Pakaian
        applyClothing("Shirt", 115126802939194)
        applyClothing("Pants", 16298251844)

        -- 3. Cara "Local Hack" untuk Kepala & Aksesoris:
        -- Untuk Kepala (Face/Head)
        local head = Character:FindFirstChild("Head")
        if head then
            local face = head:FindFirstChildOfClass("Decal")
            if face then face.Texture = "rbxassetid://78877609932284" end -- Ganti muka
        end

        -- Notifikasi
        Rayfield:Notify({
            Title = "Outfit Applied",
            Content = "Baju & Celana berhasil diganti secara lokal.",
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
TPTab:CreateButton({
    Name = "Random Clone Avatar",
    Interact = "Clone",
    Image = 4483362458,
    Callback = function()
        local allPlayers = {}
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                table.insert(allPlayers, p)
            end
        end
        if #allPlayers > 0 then
            local randomPlayer = allPlayers[math.random(1, #allPlayers)]
            CopyPlayerAppearance(randomPlayer)
            Rayfield:Notify({
                Title = "Avatar Cloned!",
                Content = "Berhasil menyalin tampilan: " .. randomPlayer.Name,
                Duration = 3,
                Image = 4483362458
            })
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Tidak ada pemain lain untuk dikloning.",
                Duration = 3,
                Image = 10734950056
            })
        end
    end,
})
TPTab:CreateButton({
    Name = "Clone Npc Random",
    Callback = function()
        local player = game.Players.LocalPlayer
        local char = player.Character
        local closestNPC = nil
        local shortestDistance = math.huge
        for _, v in pairs(game.Workspace:GetDescendants()) do
            if v:IsA("Model") and v:FindFirstChild("Humanoid") and not game.Players:GetPlayerFromCharacter(v) then
                local distance = (char.HumanoidRootPart.Position - v.PrimaryPart.Position).Magnitude
                if distance < shortestDistance then
                    closestNPC = v
                    shortestDistance = distance
                end
            end
        end
        if closestNPC then
            closestNPC.Archivable = true
            local clone = closestNPC:Clone()
            clone.Parent = game.Workspace
            clone:MoveTo(char.HumanoidRootPart.Position + Vector3.new(5, 0, 0))

            Rayfield:Notify({
                Title = "Clone Success",
                Content = "Berhasil menduplikasi: " .. closestNPC.Name,
                Duration = 3,
                Image = 4483362458,
            })
        else
            Rayfield:Notify({ Title = "Error", Content = "Tidak ada NPC di sekitar!" })
        end
    end,
})
TPTab:CreateButton({
    Name = "Clone Player",
    Callback = function()
        local target = game.Players:FindFirstChild(SelectedTarget)
        local lp = game.Players.LocalPlayer

        if target and target.Character and lp.Character then
            local myChar = lp.Character
            local targetChar = target.Character
            local myHum = myChar:FindFirstChildOfClass("Humanoid")
            local targetHum = targetChar:FindFirstChildOfClass("Humanoid")

            -- 1. MEMBERSIHKAN ITEM LAMA
            for _, item in pairs(myChar:GetChildren()) do
                if item:IsA("Accessory") or item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then
                    item:Destroy()
                end
            end

            -- Hapus wajah lama di Head
            if myChar:FindFirstChild("Head") then
                local oldFace = myChar.Head:FindFirstChildOfClass("Decal")
                if oldFace then oldFace:Destroy() end
            end

            -- 2. MENYALIN WAJAH & WARNA TUBUH
            if targetChar:FindFirstChild("Head") and targetChar.Head:FindFirstChildOfClass("Decal") then
                targetChar.Head:FindFirstChildOfClass("Decal"):Clone().Parent = myChar.Head
            end

            local targetColors = targetChar:FindFirstChildOfClass("BodyColors")
            if targetColors then
                targetColors:Clone().Parent = myChar
            else
                -- Jika tidak ada BodyColors, salin warna Part secara manual
                for _, part in pairs(targetChar:GetChildren()) do
                    if part:IsA("BasePart") and myChar:FindFirstChild(part.Name) then
                        myChar[part.Name].Color = part.Color
                    end
                end
            end

            -- 3. MENYALIN PAKAIAN & AKSESORIS
            for _, item in pairs(targetChar:GetChildren()) do
                if item:IsA("Accessory") or item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") then
                    item:Clone().Parent = myChar
                end
            end

            -- 4. MENYALIN SKALA TUBUH (UKURAN/JENIS TUBUH)
            -- Ini akan membuat tubuhmu kurus/gemuk/tinggi sesuai target (khusus R15)
            if myHum and targetHum then
                for _, val in pairs(targetHum:GetChildren()) do
                    if val:IsA("NumberValue") then
                        local myVal = myHum:FindFirstChild(val.Name)
                        if myVal then
                            myVal.Value = val.Value
                        else
                            -- Jika value belum ada di karakter kita, buat baru agar proporsi berubah
                            val:Clone().Parent = myHum
                        end
                    end
                end
            end

            Rayfield:Notify({
                Title = "Full Clone Success",
                Content = "Karakter & Proporsi " .. target.Name .. " berhasil disalin!",
                Duration = 5
            })
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Target tidak ditemukan atau karakter belum load!",
                Duration = 5
            })
        end
    end,
})
TPTab:CreateButton({
    Name = "Reset Character (Normal)",
    Callback = function()
        local lp = game.Players.LocalPlayer
        if lp.Character and lp.Character:FindFirstChild("Humanoid") then
            lp.Character.Humanoid.Health = 0
            Rayfield:Notify({
                Title = "Resetting...",
                Content = "Karakter kamu sedang di-reset ke penampilan asli.",
                Duration = 3
            })
        else
            Rayfield:Notify({ Title = "Error", Content = "Karakter tidak ditemukan!", Duration = 5 })
        end
    end,
})
local ChaosActive = false
TPTab:CreateButton({
    Name = "Full Chaos Mode (Kacau Semua)",
    Callback = function()
        if not SelectedTarget or SelectedTarget == "" then
            print("Pilih target dulu, baru bikin kacau!")
            return
        end
        ChaosActive = not ChaosActive 
        if ChaosActive then
            print("MENGAKTIFKAN KEKACAUAN PADA: " .. SelectedTarget)
            task.spawn(function()
                while ChaosActive do
                    local targetPlayer = Players:FindFirstChild(SelectedTarget)
                    if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                        local Root = targetPlayer.Character.HumanoidRootPart
                        local Hum = targetPlayer.Character:FindFirstChildOfClass("Humanoid")
                        Root.Velocity = Vector3.new(math.random(-150, 150), 200, math.random(-150, 150))
                        Root.CFrame = Root.CFrame * CFrame.Angles(0, math.rad(math.random(0, 360)), 0)
                        if Hum then Hum.Sit = true end
                    end
                    task.wait(0.15) -- Kecepatan pergantian efek
                end
            end)

            -- Notifikasi visual sederhana (Bisa dihapus jika library tidak support)
            print("CHAOS MODE: ON")
        else
            print("CHAOS MODE: OFF - Target dilepaskan.")
        end
    end,
})
TPTab:CreateSection(" ")
local ToolsTab = Window:CreateTab("Tools", 4483362458)
ToolsTab:CreateSection("Server Rank Radar")
local RankLabel = ToolsTab:CreateLabel("Rank Info: No scan performed yet")
ToolsTab:CreateButton({
    Name = "Scan All Player Ranks",
    Callback = function()
        local adminList = ""
        local count = 0

        for _, v in pairs(Players:GetPlayers()) do
            -- Logika deteksi Owner atau Admin grup
            if v:GetRankInGroup(game.CreatorId) >= 254 or v.UserId == game.CreatorId then
                adminList = adminList .. "[OWNER] " .. v.Name .. "\n"
                count = count + 1
            elseif v:GetRankInGroup(game.CreatorId) > 100 then
                adminList = adminList .. "[ADMIN] " .. v.Name .. "\n"
                count = count + 1
            end
        end

        if count > 0 then
            RankLabel:Set("Detected Ranks:\n" .. adminList)
            Rayfield:Notify({
                Title = "⚠️ WARNING",
                Content = "Found " .. count .. " High Rank(s) in server!",
                Duration = 5
            })
        else
            RankLabel:Set("Rank Info: Server is safe (No Admins)")
            Rayfield:Notify({
                Title = "Safe",
                Content = "No High Ranks detected.",
                Duration = 3
            })
        end
    end,
})
ToolsTab:CreateSection("Chaos & Fun Features")
ToolsTab:CreateToggle({
    Name = "Auto Carry Nearest Player",
    CurrentValue = false,
    Flag = "ToggleAutoCarryPlayer",
    Callback = function(Value)
        AutoCarryPlayer = Value

        if AutoCarryPlayer then
            Rayfield:Notify({
                Title = "Auto Carry Player",
                Content = "Mencari pemain terdekat untuk digendong...",
                Duration = 3
            })
        end

        task.spawn(function()
            while AutoCarryPlayer do
                local player = game.Players.LocalPlayer
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    -- Mencari pemain lain
                    for _, target in pairs(game.Players:GetPlayers()) do
                        if target ~= player and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local dist = (target.Character.HumanoidRootPart.Position - char.HumanoidRootPart.Position)
                                .Magnitude
                            if dist < 15 then
                                for _, prompt in pairs(target.Character:GetDescendants()) do
                                    if prompt:IsA("ProximityPrompt") and (prompt.ObjectText:lower():find("carry") or prompt.ActionText:lower():find("gendong")) then
                                        fireproximityprompt(prompt)
                                    end
                                end
                            end
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    end,
})
ToolsTab:CreateToggle({
    Name = "Auto Meteor Rain",
    CurrentValue = false,
    Flag = "ToggleMeteor",
    Callback = function(Value)
        AutoMeteorEnabled = Value
        if AutoMeteorEnabled then
            Rayfield:Notify({
                Title = "Meteor Rain",
                Content = "Hujan meteor dimulai!",
                Duration = 3
            })
        end
        task.spawn(function()
            while AutoMeteorEnabled do
                local player = game.Players.LocalPlayer
                local char = player.Character

                if char and char:FindFirstChild("HumanoidRootPart") then
                    local meteor = Instance.new("Part")
                    meteor.Shape = Enum.PartType.Ball
                    meteor.Size = Vector3.new(10, 10, 10)
                    meteor.BrickColor = BrickColor.new("Bright orange")
                    meteor.Material = Enum.Material.Neon
                    meteor.Parent = game.Workspace
                    local offset = Vector3.new(math.random(-100, 100), 250, math.random(-100, 100))
                    meteor.Position = char.HumanoidRootPart.Position + offset
                    meteor.Velocity = Vector3.new(0, -300, 0)
                    local fire = Instance.new("Fire")
                    fire.Parent = meteor
                    meteor.Touched:Connect(function()
                        local exp = Instance.new("Explosion")
                        exp.Position = meteor.Position
                        exp.Parent = game.Workspace
                        meteor:Destroy()
                    end)

                    game:GetService("Debris"):AddItem(meteor, 5)
                end
                task.wait(0.5)
            end
        end)
    end,
})
ToolsTab:CreateToggle({
    Name = "Auto Carry / Magnet Items",
    CurrentValue = false,
    Flag = "ToggleCarry",
    Callback = function(Value)
        AutoCarryEnabled = Value

        if AutoCarryEnabled then
            Rayfield:Notify({
                Title = "Auto Carry Active",
                Content = "Menarik semua item di sekitar ke karaktermu.",
                Duration = 3
            })
        end

        task.spawn(function()
            while AutoCarryEnabled do
                local player = game.Players.LocalPlayer
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    for _, v in pairs(game.Workspace:GetDescendants()) do
                        if v:IsA("BasePart") and v.Name ~= "Baseplate" and not v:IsDescendantOf(char) then
                            -- Logika: Jika item memiliki ProximityPrompt atau TouchInterest (tanda bisa diambil)
                            if v:FindFirstChildOfClass("TouchTransmitter") or v:FindFirstChildOfClass("ProximityPrompt") then
                                -- Cek jarak (misal dalam radius 100 unit)
                                local dist = (v.Position - char.HumanoidRootPart.Position).Magnitude
                                if dist < 150 then
                                    -- Teleport item ke karakter
                                    v.CFrame = char.HumanoidRootPart.CFrame
                                end
                            end
                        end
                    end
                end
                task.wait(0.3)
            end
        end)
    end,
})
-- [[ SETTINGS & VARIABLES ]] --
local LP = game:GetService("Players").LocalPlayer
local Mouse = LP:GetMouse()

local CarryingObject = nil
local CarryDistance = 10 -- Radius putaran perisai
local ShieldActive = false
local RotationAngle = 0
local RotationSpeed = 0.05 -- Kecepatan putaran (semakin tinggi semakin cepat)

-- [[ UI ELEMENTS ]] --
ToolsTab:CreateSection("Shield Mechanics")

ToolsTab:CreateToggle({
    Name = "Orbital Shield Mode",
    CurrentValue = false,
    Callback = function(Value)
        ShieldActive = Value
    end,
})

ToolsTab:CreateSlider({
    Name = "Shield Radius",
    Range = {5, 30},
    Increment = 1,
    Suffix = "Studs",
    CurrentValue = 10,
    Callback = function(Value)
        CarryDistance = Value
    end,
})

-- [[ CORE LOGIC ]] --

task.spawn(function()
    while true do
        if CarryingObject and CarryingObject.Parent then
            if ShieldActive then
                -- Logika matematika untuk putaran melingkar (Orbit)
                RotationAngle = RotationAngle + RotationSpeed
                
                local offsetX = math.cos(RotationAngle) * CarryDistance
                local offsetZ = math.sin(RotationAngle) * CarryDistance
                
                -- Karakter posisi + Offset putaran
                local targetPos = LP.Character.HumanoidRootPart.Position + Vector3.new(offsetX, 1.5, offsetZ)
                
                -- CFrame.new(posisi, target_look) membuat objek selalu menghadap ke karakter saat berputar
                CarryingObject.CFrame = CarryingObject.CFrame:Lerp(CFrame.new(targetPos, LP.Character.HumanoidRootPart.Position), 0.2)
            else
                -- Mode Normal: Mengikuti arah Mouse
                local targetPos = LP.Character.HumanoidRootPart.Position + (Mouse.UnitRay.Direction * CarryDistance)
                CarryingObject.CFrame = CarryingObject.CFrame:Lerp(CFrame.new(targetPos), 0.2)
            end
            
            -- Menjaga agar objek tetap solid secara fisik tapi tidak mental
            CarryingObject.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            CarryingObject.AssemblyAngularVelocity = Vector3.new(0, 10, 0) 
        else
            CarryingObject = nil
        end
        task.wait()
    end
end)

-- Logika Grab (Klik Kiri)
Mouse.Button1Down:Connect(function()
    if CarryingObject then
        CarryingObject.CanCollide = true
        CarryingObject = nil
    else
        local target = Mouse.Target
        if target and not target:IsA("Terrain") and not target:IsDescendantOf(LP.Character) then
            if not target.Anchored then
                local dist = (LP.Character.HumanoidRootPart.Position - target.Position).Magnitude
                if dist <= 25 then
                    CarryingObject = target
                    CarryingObject.CanCollide = false -- Mencegah tabrakan dengan diri sendiri saat berputar
                end
            end
        end
    end
end)
ToolsTab:CreateSection(" ")
local VisualTab = Window:CreateTab("Visual", 4483362458)
local SelectedTarget = ""
local ESPEnabled = false
local TracerEnabled = false
local AllTracersVisible = false
local CustomName = "User"
local ShowNameTag = false
local CurrentTag = nil
local Tracers = {}
local HookEnabled = false
local HookSpeed = 100
local function GetPlayerNames()
    local PlayerNames = {}
    for _, player in pairs(game:GetService("Players"):GetPlayers()) do
        table.insert(PlayerNames, player.Name)
    end
    return PlayerNames
end

local function CreateLine()
    local line = Drawing.new("Line")
    line.Visible = false
    line.Color = Color3.fromRGB(255, 255, 255)
    line.Thickness = 1
    line.Transparency = 1
    return line
end

-- 1. Dropdown Target
VisualTab:CreateSection("Select Target")
local TargetDropdown = VisualTab:CreateDropdown({
    Name = "Pilih Target Character",
    Options = GetPlayerNames(),
    CurrentOption = "Pilih Pemain...",
    MultipleOptions = false,
    Callback = function(Option)
        SelectedTarget = type(Option) == "table" and Option[1] or Option
        Rayfield:Notify({
            Title = "Target Terpilih",
            Content = "Target: " .. tostring(SelectedTarget),
            Duration = 3
        })
    end,
})
game:GetService("Players").PlayerAdded:Connect(function()
    PlayerDropdown:Set(GetPlayerList())
end)

game:GetService("Players").PlayerRemoving:Connect(function()
    PlayerDropdown:Set(GetPlayerList())
end)

-- 2. Tombol Refresh Manual
VisualTab:CreateButton({
    Name = "Refresh Player List",
    Callback = function()
        local freshList = GetPlayerNames()
        local success, err = pcall(function()
            TargetDropdown:Refresh(freshList, true)
        end)

        if success then
            Rayfield:Notify({
                Title = "List Updated",
                Content = "Daftar pemain telah diperbarui!",
                Duration = 2
            })
        else
            warn("Gagal Refresh: " .. tostring(err))
        end
    end,
})
VisualTab:CreateSection("Tracker")


VisualTab:CreateToggle({
    Name = "Enable Player ESP",
    CurrentValue = false,
    Callback = function(Value)
        ESPEnabled = Value
        if not Value then
            for _, p in pairs(game.Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("LuxuryESP") then
                    p.Character.LuxuryESP:Destroy()
                end
            end
        end
    end,
})

VisualTab:CreateToggle({
    Name = "Enable Tracer Line (To Target)",
    CurrentValue = false,
    Callback = function(Value)
        TracerEnabled = Value
    end,
})

VisualTab:CreateToggle({
    Name = "Enable All Players Tracer",
    CurrentValue = false,
    Callback = function(Value)
        AllTracersVisible = Value
        if not Value then
            for _, line in pairs(Tracers) do
                line.Visible = false
            end
        end
    end,
})

game:GetService("RunService").RenderStepped:Connect(function()
    local lp = game.Players.LocalPlayer
    local camera = workspace.CurrentCamera
    if ESPEnabled then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= lp and p.Character then
                if not p.Character:FindFirstChild("LuxuryESP") then
                    local h = Instance.new("Highlight")
                    h.Name = "LuxuryESP"
                    h.FillColor = Color3.fromRGB(170, 0, 255)
                    h.OutlineColor = Color3.fromRGB(255, 255, 255)
                    h.Parent = p.Character
                end
            end
        end
    end

    -- Logika Tracer ke Semua Player (Drawing API)
    if AllTracersVisible then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = p.Character.HumanoidRootPart
                local vector, onScreen = camera:WorldToViewportPoint(hrp.Position)

                if not Tracers[p.Name] then
                    Tracers[p.Name] = CreateLine()
                end

                local line = Tracers[p.Name]
                if onScreen then
                    line.From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                    line.To = Vector2.new(vector.X, vector.Y)
                    line.Visible = true
                else
                    line.Visible = false
                end
            elseif Tracers[p.Name] then
                Tracers[p.Name].Visible = false
            end
        end
    end

    -- Logika Tracer ke Target Tunggal (Beam Method)
    local targetPlr = game.Players:FindFirstChild(SelectedTarget)
    if TracerEnabled and targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart") and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
        local myHRP = lp.Character.HumanoidRootPart
        local targetHRP = targetPlr.Character.HumanoidRootPart

        local beam = myHRP:FindFirstChild("TracerBeam")
        if not beam then
            local att0 = Instance.new("Attachment", myHRP)
            att0.Name = "TracerAtt0"
            local att1 = Instance.new("Attachment", targetHRP)
            att1.Name = "TracerAtt1"

            beam = Instance.new("Beam", myHRP)
            beam.Name = "TracerBeam"
            beam.Color = ColorSequence.new(Color3.fromRGB(0, 255, 255))
            beam.Width0 = 0.15
            beam.Width1 = 0.15
            beam.FaceCamera = true
            beam.Attachment0 = att0
            beam.Attachment1 = att1
        else
            if not targetHRP:FindFirstChild("TracerAtt1") then
                Instance.new("Attachment", targetHRP).Name = "TracerAtt1"
            end
            beam.Attachment1 = targetHRP.TracerAtt1
        end
    else
        if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            local oldBeam = lp.Character.HumanoidRootPart:FindFirstChild("TracerBeam")
            if oldBeam then oldBeam:Destroy() end
        end
    end
end)

-- Cleanup saat player keluar
game.Players.PlayerRemoving:Connect(function(p)
    if Tracers[p.Name] then
        Tracers[p.Name]:Remove()
        Tracers[p.Name] = nil
    end
end)
VisualTab:CreateButton({
    Name = "Inspect Target",
    Callback = function()
        local target = game.Players:FindFirstChild(SelectedTarget)

        if target and target.Character then
            local char = target.Character
            local hum = char:FindFirstChildOfClass("Humanoid")

            -- 1. Identifikasi Aksesori
            local accCount = 0
            local accList = ""
            for _, item in pairs(char:GetChildren()) do
                if item:IsA("Accessory") then
                    accCount = accCount + 1
                    accList = accList .. item.Name .. ", "
                end
            end

            -- 2. Identifikasi Pakaian
            local shirt = char:FindFirstChildOfClass("Shirt")
            local pants = char:FindFirstChildOfClass("Pants")
            local shirtID = shirt and shirt.ShirtTemplate:match("%d+") or "None"
            local pantsID = pants and pants.PantsTemplate:match("%d+") or "None"

            -- 3. Identifikasi Animasi
            local animName = "Standard/Unknown"
            local animScript = char:FindFirstChild("Animate")
            if animScript then
                -- Mencoba mendeteksi paket animasi populer dari ID Idle
                local idle = animScript:FindFirstChild("idle") and animScript.idle:FindFirstChildOfClass("Animation")
                if idle then
                    local id = idle.AnimationId
                    if id:find("616087089") then
                        animName = "Old School"
                    elseif id:find("616110961") then
                        animName = "Mage"
                    elseif id:find("616122287") then
                        animName = "Toy"
                    elseif id:find("616095339") then
                        animName = "Knight"
                    elseif id:find("754227804") then
                        animName = "Cartoony"
                    elseif id:find("657370550") then
                        animName = "Zombie"
                    elseif id:find("616115336") then
                        animName = "Ninja"
                    else
                        animName = "Custom/ID: " .. id:match("%d+")
                    end
                end
            end

            -- 4. Membuat Output Teks
            local report = string.format(
                "User: %s\n" ..
                "Shirt ID: %s\n" ..
                "Pants ID: %s\n" ..
                "Anim Pack: %s\n" ..
                "Accessories: %d item\n" ..
                "List: %s",
                target.Name, shirtID, pantsID, animName, accCount,
                (accList ~= "" and accList:sub(1, #accList - 2) or "None")
            )

            -- 5. Tampilkan di UI via Notifikasi Besar
            Rayfield:Notify({
                Title = "CHARACTER INSPECTION REPORT",
                Content = report,
                Duration = 10, -- Lebih lama agar sempat terbaca
                Image = 4483362458,
            })

            -- 6. Otomatis salin ke Clipboard (HP/PC)
            if setclipboard then
                setclipboard(report)
                Rayfield:Notify({
                    Title = "Copied!",
                    Content = "Data karakter telah disalin ke clipboard.",
                    Duration = 2
                })
            end
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Pilih target terlebih dahulu!",
                Duration = 3
            })
        end
    end,
})
VisualTab:CreateSection("Npc Attack")
VisualTab:CreateButton({
    Name = "Spawn & Fix Movement",
    Callback = function()
        -- ... (logika target sama seperti sebelumnya) ...

        local myClone = SpawnPlayerClone()
        if not myClone then return end

        -- PERBAIKAN DI SINI
        SetupClonePhysics(myClone)

        local cloneHRP = myClone:FindFirstChild("HumanoidRootPart")
        local cloneHum = myClone:FindFirstChild("Humanoid")

        task.spawn(function()
            while myClone and myClone.Parent and targetHum.Health > 0 do
                local targetPos = targetHRP.Position
                local distance = (cloneHRP.Position - targetPos).Magnitude

                -- Logika Mengejar
                if distance > 10 then
                    cloneHum:MoveTo(targetPos)
                else
                    -- Berhenti jika sudah dekat agar tidak tabrakan
                    cloneHum:MoveTo(cloneHRP.Position)
                end

                -- Paksa Rotasi agar selalu menghadap target
                cloneHRP.CFrame = CFrame.new(cloneHRP.Position,
                    Vector3.new(targetPos.X, cloneHRP.Position.Y, targetPos.Z))

                task.wait(0.2) -- Jeda yang pas agar MoveTo tidak "stutter"
            end
        end)
    end
})
VisualTab:CreateSection("Stealth Utilities")
local CamoToggle = VisualTab:CreateToggle({
    Name = "Camouflage (Prop Hunt)",
    CurrentValue = false,
    Flag = "CamoFlag",
    Callback = function(Value)
        toggleCamouflage(Value)
    end,
})

VisualTab:CreateKeybind({
    Name = "Keybind: Camouflage",
    CurrentKeybind = "L", -- Kamu bisa ganti ke tombol lain
    HoldToInteract = false,
    Flag = "KeybindCamo",
    Callback = function()
        CamoToggle:Set(not CamoToggle.CurrentValue)
    end,
})

VisualTab:CreateButton({
    Name = "Randomize Prop",
    Callback = function()
        if isCamouflaged then
            toggleCamouflage(false) -- Matikan dulu
            task.wait(0.1)
            toggleCamouflage(true)  -- Nyalakan lagi untuk dapat prop baru
        else
            Rayfield:Notify({ Title = "Info", Content = "Aktifkan Kamuflase terlebih dahulu.", Duration = 2 })
        end
    end,
})
VisualTab:CreateSection(" ")
local CombatTab = Window:CreateTab("Combat", 4483362458)
_G.HitboxSize = 10
_G.HitboxToggle = false
CombatTab:CreateSection("Aimbot")
local AimbotToggle = CombatTab:CreateToggle({
    Name = "Master Aimbot",
    CurrentValue = false,
    Callback = function(Value)
        AimbotEnabled = Value
        if Value then
            Rayfield:Notify({ Title = "Aimbot", Content = "Sistem Aktif", Duration = 2, Image = 4483362458 })
        else
            Rayfield:Notify({ Title = "Aimbot", Content = "Sistem Mati", Duration = 2, Image = 4483362458 })
        end
    end,
})

-- Fitur Keybind
CombatTab:CreateKeybind({
    Name = "Aimbot Hotkey",
    CurrentKeybind = "G",
    HoldToInteract = false,
    Flag = "AimbotKey",
    Callback = function(Keybind)
        AimbotToggle:Set(not AimbotEnabled)
    end,
})
local CurrentTarget = nil -- Variabel global untuk mengunci satu target
RunService.RenderStepped:Connect(function()
    -- Pastikan fitur aktif
    if AimbotEnabled or AutoKillEnabled then
        -- 1. LOGIKA LOCK TARGET (Agar tidak cepat ganti-ganti)
        -- Kita cek apakah target sebelumnya masih ada dan masih hidup
        local isTargetValid = CurrentTarget and
            CurrentTarget.Character and
            CurrentTarget.Character:FindFirstChild(AimPart) and
            CurrentTarget.Character:FindFirstChild("Humanoid") and
            CurrentTarget.Character.Humanoid.Health > 0

        -- Jika target sudah mati atau tidak ada, baru cari yang paling dekat
        if not isTargetValid then
            CurrentTarget = GetClosestPlayer()
        end

        -- 2. EKSEKUSI JIKA TARGET DITEMUKAN
        if CurrentTarget and CurrentTarget.Character and CurrentTarget.Character:FindFirstChild(AimPart) then
            local TargetPart = CurrentTarget.Character[AimPart]
            local TargetPos = TargetPart.Position

            -- A. FUNGSI AIMBOT (Kunci Kamera Halus)
            if AimbotEnabled then
                -- Lerp membuat pergerakan kamera tidak kaku (Smooth)
                local TargetLook = CFrame.new(Camera.CFrame.Position, TargetPos)
                Camera.CFrame = Camera.CFrame:Lerp(TargetLook, Sensitivity)
            end

            -- B. FUNGSI AUTO KILL / WALLBANG (Tembus Tembok)
            if AutoKillEnabled then
                local Remote = GetWeaponRemote()
                if Remote then
                    -- Tembus tembok bekerja dengan mengirimkan TargetPos langsung ke server.
                    -- Ini melewati (bypass) deteksi rintangan di skrip senjata lokal.
                    Remote:FireServer(TargetPos)
                end
            end
        end
    else
        -- Reset target jika fitur dimatikan agar tidak nge-bug
        CurrentTarget = nil
    end
end)
CombatTab:CreateSection("Target")

CombatTab:CreateDropdown({
    Name = "Target Body Part",
    Options = { "Head", "HumanoidRootPart", "UpperTorso" },
    CurrentOption = { "Head" },
    MultipleOptions = false,
    Callback = function(Option)
        AimPart = Option[1]
    end,
})

CombatTab:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Callback = function(Value)
        TeamCheck = Value
    end,
})
CombatTab:CreateToggle({
    Name = "Auto Kill (Auto Fire)",
    CurrentValue = false,
    Callback = function(Value)
        AutoKillEnabled = Value
        if Value then
            Rayfield:Notify({ Title = "Auto Kill", Content = "Mencari Target & Menembak Otomatis", Duration = 2 })
        end
    end,
})
game:GetService("RunService").RenderStepped:Connect(function()
    if AimbotEnabled then
        local Target = GetClosestPlayer()
        if Target and Target.Character and Target.Character:FindFirstChild(AimPart) then
            local Camera = game.Workspace.CurrentCamera
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, Target.Character[AimPart].Position)
        end
    end
end)
CombatTab:CreateSection("Hit Target")
CombatTab:CreateToggle({
    Name = "Hitbox Expander (Big Head)",
    CurrentValue = false,
    Flag = "HitboxToggle",
    Callback = function(Value)
        _G.HitboxToggle = Value
        spawn(function()
            while _G.HitboxToggle do
                for _, v in pairs(game.Players:GetPlayers()) do
                    if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                        v.Character.HumanoidRootPart.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                        v.Character.HumanoidRootPart.Transparency = 0.7
                        v.Character.HumanoidRootPart.CanCollide = false
                    end
                end
                task.wait(1)
            end
        end)
    end,
})
local AntiKnockback = false
CombatTab:CreateToggle({
    Name = "Velocity Anchor (Anti-Knockback)",
    CurrentValue = false,
    Flag = "AntiKB",
    Callback = function(Value)
        AntiKnockback = Value
        if AntiKnockback then
            task.spawn(function()
                local char = LP.Character
                while AntiKnockback and char and char.Parent do
                    local root = char:FindFirstChild("HumanoidRootPart")
                    if root then
                        local currentVel = root.Velocity
                        if currentVel.Magnitude > 0.1 then
                            root.Velocity = Vector3.new(0, 0, 0)
                            root.RotVelocity = Vector3.new(0, 0, 0)
                        end
                    end
                    task.wait()
                end
            end)
        end
    end,
})
CombatTab:CreateToggle({
    Name = "Auto Stomp / Finish",
    CurrentValue = false,
    Flag = "StompToggle",
    Callback = function(Value)
        _G.AutoStomp = Value
        spawn(function()
            while _G.AutoStomp do
                local p = game.Players.LocalPlayer
                for _, v in pairs(game.Players:GetPlayers()) do
                    if v ~= p and v.Character and v.Character:FindFirstChild("Humanoid") then
                        -- Cek jika darah lawan tipis atau status 'Knocked'
                        if v.Character.Humanoid.Health <= 15 then
                            local dist = (p.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position)
                                .Magnitude
                            if dist < 10 then
                                -- Menjalankan perintah Stomp (Biasanya tekan E)
                                -- Gunakan RemoteEvent 'Stomp' jika ditemukan di DEX
                                local remote = game:GetService("ReplicatedStorage"):FindFirstChild("Stomp") or
                                    game:GetService("ReplicatedStorage"):FindFirstChild("Finish")
                                if remote then remote:FireServer(v.Character) end
                            end
                        end
                    end
                end
                task.wait(0.5)
            end
        end)
    end,
})
CombatTab:CreateSlider({
    Name = "Melee Reach Distance",
    Range = { 1, 50 },
    Increment = 1,
    Suffix = "Studs",
    CurrentValue = 10,
    Flag = "ReachSlider",
    Callback = function(Value)
        _G.ReachSize = Value
    end,
})
_G.AutoStomp = false
CombatTab:CreateSection("Dash System")
local function Dash()
    local Character = game.Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        -- 1. Berikan Kecepatan Dash
        HumanoidRootPart.Velocity = HumanoidRootPart.CFrame.LookVector * (DashPower * 5)

        -- 2. Buat Efek Asap NINJA (ParticleEmitter)
        local NinjaSmoke = Instance.new("ParticleEmitter")
        NinjaSmoke.Name = "NinjaVanished"
        NinjaSmoke.Parent = HumanoidRootPart

        -- KONSFIGURASI UNTUK EFEK "MELEDAK" NINJA
        NinjaSmoke.Texture = "rbxassetid://243098098" -- Tekstur asap bulat
        -- Warna abu-abu gelap ala ninja
        NinjaSmoke.Color = ColorSequence.new(Color3.fromRGB(50, 50, 50))

        -- Ukuran: Mulai besar (5) lalu mengecil (2) dengan sangat cepat
        NinjaSmoke.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 5), NumberSequenceKeypoint.new(1, 2) })

        -- Transparansi: Sedikit tebal di awal, lalu pudar total
        NinjaSmoke.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1,
            1) })
        NinjaSmoke.Lifetime = NumberRange.new(0.3, 0.5)  -- Cepat hilang
        NinjaSmoke.Speed = NumberRange.new(20, 40)       -- Meledak keluar
        NinjaSmoke.SpreadAngle = Vector2.new(360, 360)   -- Menyebar seperti bola
        NinjaSmoke.RotSpeed = NumberRange.new(-100, 100) -- Berputar agar acak
        NinjaSmoke.Acceleration = Vector3.new(0, 10, 0)  -- Asapnya sedikit naik ke atas

        NinjaSmoke.Rate = 0
        NinjaSmoke.Enabled = false -- Matikan emisi standar

        NinjaSmoke:Emit(50)

        local s = Instance.new("Sound", HumanoidRootPart)
        s.SoundId = "rbxassetid://134012322" -- Suara 'puff' / meledak pelan
        s.Volume = 1
        s:Play()
        game:GetService("Debris"):AddItem(s, 1)

        -- Notifikasi Rayfield
        Rayfield:Notify({
            Title = "NINJA VANISH!",
            Content = "Meluncur dengan cepat!",
            Duration = 1.5,
            Image = "shuriken", -- Ikon shuriken (jika ada di Lucide) atau "wind"
        })

        -- 3. Hapus objek asap dengan cepat karena sudah selesai :Emit
        game:GetService("Debris"):AddItem(NinjaSmoke, 3)
    end
end
CombatTab:CreateSlider({
    Name = "Dash Power",
    Range = { 10, 200 },
    Increment = 10,
    Suffix = "Power",
    CurrentValue = 50,
    Flag = "DashPower",
    Callback = function(Value)
        DashPower = Value
    end,
})
CombatTab:CreateKeybind({
    Name = "Dash Keybind",
    CurrentKeybind = "E",
    HoldToInteract = false,
    Callback = function()
        Dash()
    end,
})
-- [[ SETTINGS ]] --
local LP = game:GetService("Players").LocalPlayer
local Mouse = LP:GetMouse()
local UIS = game:GetService("UserInputService")

local CarryingObject = nil
local CarryDistance = 10
local ThrowPower = 200
local MaxReach = 25

-- [[ UI SLIDERS & TOGGLES ]] --
CombatTab:CreateSection("Combat Grab Extras")

CombatTab:CreateSlider({
    Name = "Throw Power",
    Range = {50, 1000},
    Increment = 50,
    Suffix = "Force",
    CurrentValue = 200,
    Callback = function(Value) ThrowPower = Value end,
})

CombatTab:CreateSlider({
    Name = "Manipulation Distance",
    Range = {5, 50},
    Increment = 1,
    Suffix = "Studs",
    CurrentValue = 10,
    Callback = function(Value) CarryDistance = Value end,
})

-- [[ CORE LOGIC ]] --

task.spawn(function()
    while true do
        if CarryingObject and CarryingObject.Parent then
            -- Objek mengikuti kursor secara halus
            local targetPos = LP.Character.HumanoidRootPart.Position + (Mouse.UnitRay.Direction * CarryDistance)
            CarryingObject.CFrame = CarryingObject.CFrame:Lerp(CFrame.new(targetPos), 0.2)
            
            -- Menjaga stabilitas fisik
            CarryingObject.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            CarryingObject.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        else
            CarryingObject = nil
        end
        task.wait()
    end
end)

-- Klik Kiri: Ambil / Lepas Pelan
Mouse.Button1Down:Connect(function()
    if CarryingObject then
        CarryingObject.CanCollide = true
        CarryingObject = nil
    else
        local target = Mouse.Target
        if target and not target:IsA("Terrain") and not target:IsDescendantOf(LP.Character) then
            if not target.Anchored then
                local dist = (LP.Character.HumanoidRootPart.Position - target.Position).Magnitude
                if dist <= MaxReach then
                    CarryingObject = target
                    CarryingObject.CanCollide = false
                end
            end
        end
    end
end)

-- Klik Kanan: Melempar (YEET!)
Mouse.Button2Down:Connect(function()
    if CarryingObject then
        local targetObj = CarryingObject
        CarryingObject = nil
        targetObj.CanCollide = true
        -- Memberikan daya dorong ke depan sesuai arah kursor
        targetObj.AssemblyLinearVelocity = Mouse.UnitRay.Direction * ThrowPower
    end
end)

-- Tombol R: Bekukan Objek di Udara (Freeze)
UIS.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.Y then
        if CarryingObject then
            local targetObj = CarryingObject
            CarryingObject = nil
            targetObj.CanCollide = true
            targetObj.Anchored = true -- Membuatnya melayang kaku
            
            -- Beri warna sedikit biru sebagai tanda sudah beku (opsional)
            local oldColor = targetObj.Color
            targetObj.Color = Color3.fromRGB(0, 255, 255)
            task.wait(0.5)
            targetObj.Color = oldColor
        end
    end
end)
-- CombatTab:CreateSection("Auto Clicker")
-- local ClickToggle = CombatTab:CreateToggle({
--     Name = "Auto Clicker",
--     CurrentValue = false,
--     Callback = function(Value)
--         AutoClickEnabled = Value
--         if Value then
--             Rayfield:Notify({ Title = "Combat", Content = "Auto Clicker ON", Duration = 2 })
--         else
--             Rayfield:Notify({ Title = "Combat", Content = "Auto Clicker OFF", Duration = 2 })
--         end
--     end,
-- })

-- CombatTab:CreateKeybind({
--     Name = "Auto Click Keybind",
--     CurrentKeybind = "Y",
--     HoldToInteract = false,
--     Callback = function()
--         ClickToggle:Set(not AutoClickEnabled)
--     end,
-- })

-- CombatTab:CreateSlider({
--     Name = "Click Speed (CPS)",
--     Range = { 0.01, 1 },
--     Increment = 0.05,
--     Suffix = "s Delay",
--     CurrentValue = 0.05,
--     Callback = function(Value)
--         ClickSpeed = Value
--     end,
-- })

-- task.spawn(function()
--     while true do
--         if AutoClickEnabled then
--             local VirtualInputManager = game:GetService("VirtualInputManager")
--             VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
--             VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
--         end
--         task.wait(ClickSpeed)
--     end
-- end)
CombatTab:CreateSection("Kill Self")
CombatTab:CreateKeybind({
    Name = "Elite Nova Blast Bind",
    CurrentKeybind = "P",
    HoldToInteract = false,
    Flag = "NovaKeybind",
    Callback = function(Keybind)
        local Players = game:GetService("Players")
        local lp = Players.LocalPlayer
        local char = lp.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local root = char.HumanoidRootPart
        local pos = root.Position
        CreateNovaEffect(pos)
        local killCount = 0
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= lp and player.Character then
                local tChar = player.Character
                local tHum = tChar:FindFirstChild("Humanoid")
                local tRoot = tChar:FindFirstChild("HumanoidRootPart")
                if tHum and tRoot and tHum.Health > 0 then
                    local dist = (pos - tRoot.Position).Magnitude
                    if dist <= NOVA_RADIUS then
                        tHum.Health = 0
                        tChar:BreakJoints()
                        local bv = Instance.new("BodyVelocity")
                        bv.Velocity = (tRoot.Position - pos).Unit * 60
                        bv.MaxForce = Vector3.new(100000, 100000, 100000)
                        bv.Parent = tRoot
                        game:GetService("Debris"):AddItem(bv, 0.2)
                        killCount = killCount + 1
                    end
                end
            end
        end
    end,
})
local EliteToggle = CombatTab:CreateToggle({
    Name = "Unlimited Stamina & Health",
    CurrentValue = false,
    Flag = "EliteUnlimited",
    Callback = function(Value)
        _G.VanzEliteActive = Value
        local lp = game:GetService("Players").LocalPlayer
        if Value then
            task.spawn(function()
                while _G.VanzEliteActive do
                    local char = lp.Character
                    if char then
                        -- 1. Full Health
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then
                            hum.Health = hum.MaxHealth
                        end

                        local staminaValue = lp:FindFirstChild("Stamina")
                            or char:FindFirstChild("Stamina")
                            or (lp:FindFirstChild("Data") and lp.Data:FindFirstChild("Stamina"))

                        if staminaValue then
                            staminaValue.Value = 100
                        end
                        -- 3. Visual GUI Fix (Memaksa angka di layar tetap 100)
                        local gui = lp.PlayerGui:FindFirstChild("HealthStatusGui")
                        if gui then
                            pcall(function() -- Gunakan pcall agar tidak error jika struktur GUI berubah
                                local content = gui.HealthStaminaStatsContainer.ContentContainer
                                if content:FindFirstChild("HealthTextLabel") then
                                    content.HealthTextLabel.Text = "100"
                                end
                                if content:FindFirstChild("StaminaHealthTextLabel") then
                                    content.StaminaHealthTextLabel.Text = "100"
                                end
                            end)
                        end
                    end
                    task.wait(0.1)
                end
            end)

            Rayfield:Notify({
                Title = "Elite Active",
                Content = "Unlimited Health & Stamina diaktifkan!",
                Duration = 2
            })
        end
    end,
})

CombatTab:CreateKeybind({
    Name = "Keybind: Unlimited Mode",
    CurrentKeybind = "U",
    HoldToInteract = false,
    Flag = "KeybindElite",
    Callback = function()
        EliteToggle:Set(not EliteToggle.CurrentValue)
    end,
})
CombatTab:CreateSection("Support Utilities")
CombatTab:CreateButton({
    Name = "Heal All Players",
    Callback = function()
        healAllPlayers()
    end,
})

CombatTab:CreateToggle({
    Name = "Loop Heal All (Team Support)",
    CurrentValue = false,
    Flag = "LoopHealAll",
    Callback = function(Value)
        isHealAllActive = Value
        task.spawn(function()
            while isHealAllActive do
                healAllPlayers()
                task.wait(5) -- Jeda 5 detik agar tidak terdeteksi spamming/lag
            end
        end)
    end,
})
CombatTab:CreateSection("Generator")
CombatTab:CreateToggle({
    Name = "Auto-Repair & Interaction (Vanz Elite)",
    CurrentValue = false,
    Flag = "AutoRepairVanz",
    Callback = function(Value)
        _G.AutoInteract = Value

        task.spawn(function()
            local VIM = game:GetService("VirtualInputManager")
            local LP = game:GetService("Players").LocalPlayer

            while _G.AutoInteract do
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        fireproximityprompt(v)
                    end
                end
                local gui = LP:FindFirstChild("PlayerGui")
                if gui then
                    VIM:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                    task.wait(0.01)
                    VIM:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                end
                task.wait(0.05)
            end
        end)
    end,
})
CombatTab:CreateToggle({
    Name = "Instant Generator Mastery (Auto Skill Check)",
    CurrentValue = false,
    Flag = "AutoGenMaster",
    Callback = function(Value)
        _G.AutoGenMaster = Value
        task.spawn(function()
            local plr = game.Players.LocalPlayer
            local pGui = plr:WaitForChild("PlayerGui")
            while _G.AutoGenMaster do
                task.wait(0.1) -- Jeda singkat pemantauan (agar tidak lag)
                local minigameUI = pGui:FindFirstChild("SkillCheckGui") or pGui:FindFirstChild("InteractionUI")
                if minigameUI and minigameUI.Enabled then
                    local validateRemote = game:FindFirstChild("SkillCheckSuccess") or game:FindFirstChild("InputRemote")
                    if validateRemote then
                        print("[VanzX] Auto Skill Check SUCCESS executed.")

                        repeat task.wait() until minigameUI.Enabled == false
                    end
                end
            end
        end)
    end,
})
CombatTab:CreateButton({
    Name = "No-Fail Generator Repair",
    Callback = function()
        local noFailRemote = game:FindFirstChild("SetNoFailRepair") or game:FindFirstChild("GeneratorImmunize")
        if noFailRemote then
            noFailRemote:FireServer(true)
            Rayfield:Notify({ Title = "Success", Content = "Generator repair cannot fail now.", Duration = 3 })
        end
    end,
})
CombatTab:CreateButton({
    Name = "Instant Repair Progress",
    Callback = function()
        local LP = game:GetService("Players").LocalPlayer
        for _, v in pairs(LP.PlayerGui:GetDescendants()) do
            if v:IsA("Frame") and (v.Name:lower():find("progress") or v.Name:lower():find("bar")) then
                if v:FindFirstChild("Bar") or v:IsA("ImageLabel") then
                    v.Size = UDim2.new(1, 0, 1, 0)
                end
            end
        end
        Rayfield:Notify({
            Title = "VanzX Elite",
            Content = "Mencoba memaksa progres perbaikan selesai!",
            Duration = 3
        })
    end,
})
local clones = {}
local isAttacking = false
local cloneCount = 5
local attackAnimId = "rbxassetid://3337994105" -- Ganti dengan ID animasi pukul game tersebut
local puffSoundId = "rbxassetid://130970632"

-- [[ HELPER: FIND NEAREST PLAYER ]]
local function getNearestPlayer(clonePos)
    local target = nil
    local dist = math.huge
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local d = (clonePos - p.Character.HumanoidRootPart.Position).Magnitude
            if d < dist and d < 100 then -- Radius deteksi 100 studs
                dist = d
                target = p.Character
            end
        end
    end
    return target
end
local function summonAssaultClones()
    local char = game.Players.LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    isAttacking = true
    Rayfield:Notify({ Title = "VanzX Jutsu", Content = "Assault Clones Summoned!", Duration = 3 })
    for i = 1, cloneCount do
        char.Archivable = true
        local clone = char:Clone()
        char.Archivable = false
        clone.Parent = workspace
        for _, v in pairs(clone:GetDescendants()) do
            if v:IsA("Script") or v:IsA("LocalScript") then v:Destroy() end
        end
        local cRoot = clone:FindFirstChild("HumanoidRootPart")
        local cHum = clone:FindFirstChildOfClass("Humanoid")
        if cRoot and cHum then
            cRoot.CFrame = root.CFrame * CFrame.new(math.random(-10, 10), 0, math.random(-10, 10))
            table.insert(clones, clone)
            task.spawn(function()
                while isAttacking and clone and clone.Parent do
                    local target = getNearestPlayer(cRoot.Position)
                    if target and target:FindFirstChild("HumanoidRootPart") then
                        -- Kejar Target
                        cHum:MoveTo(target.HumanoidRootPart.Position)

                        -- Jika sudah dekat, lakukan animasi serang
                        if (cRoot.Position - target.HumanoidRootPart.Position).Magnitude < 7 then
                            local anim = Instance.new("Animation")
                            anim.AnimationId = attackAnimId
                            local load = cHum:LoadAnimation(anim)
                            load:Play()

                            -- Memicu Remote Damage jika tersedia (Contoh: "Hit")
                            local hitRemote = game:FindFirstChild("HitRemote", true) or
                                game:FindFirstChild("Attack", true)
                            if hitRemote then
                                hitRemote:FireServer(target.Humanoid)
                            end
                            task.wait(0.8)
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
end

local function dispelClones()
    isAttacking = false
    for _, c in pairs(clones) do
        if c then c:Destroy() end
    end
    clones = {}
    Rayfield:Notify({ Title = "VanzX Jutsu", Content = "Clones Dispersed.", Duration = 2 })
end

-- [[ UI ELEMENTS ]]
CombatTab:CreateSection("Assault Management")

CombatTab:CreateKeybind({
    Name = "Summon Attack Clones",
    CurrentKeybind = "H", -- Tekan V untuk menyerang
    HoldToInteract = false,
    Flag = "AttackBind",
    Callback = function()
        if not isAttacking then
            summonAssaultClones()
        else
            dispelClones()
        end
    end,
})
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = game.Players.LocalPlayer

-- Variables Global

local isSleeping = false
local flySpeed = 60
local altitude = 50
local bodyVel = nil
local bodyGyro = nil


local function toggleSleep()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    isSleeping = not isSleeping
    if isSleeping then
        -- 1. Setup Fisika
        hum.PlatformStand = true
        root.CFrame = root.CFrame * CFrame.new(0, altitude, 0) * CFrame.Angles(math.rad(-90), 0, 0)

        if root:FindFirstChild("SleepMover") then root.SleepMover:Destroy() end
        bodyVel = Instance.new("BodyVelocity")
        bodyVel.Name = "SleepMover"
        bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVel.Velocity = Vector3.new(0, 0, 0)
        bodyVel.Parent = root

        if root:FindFirstChild("SleepGyro") then root.SleepGyro:Destroy() end
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "SleepGyro"
        bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        bodyGyro.CFrame = root.CFrame
        bodyGyro.Parent = root
        task.spawn(function()
            while isSleeping and root and bodyVel do
                local cam = workspace.CurrentCamera
                local moveDir = Vector3.new(0, 0, 0)

                -- Deteksi Input
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end

                -- Hitung Kecepatan
                if moveDir.Magnitude > 0 then
                    bodyVel.Velocity = moveDir.Unit * flySpeed
                else
                    bodyVel.Velocity = Vector3.new(0, 0, 0)
                end
                bodyGyro.CFrame = CFrame.new(root.Position, root.Position + cam.CFrame.LookVector) *
                CFrame.Angles(math.rad(-90), 0, 0)
                RunService.RenderStepped:Wait()
            end
        end)
    else
        -- Reset Karakter
        isSleeping = false
        hum.PlatformStand = false
        if bodyVel then
            bodyVel:Destroy()
            bodyVel = nil
        end
        if bodyGyro then
            bodyGyro:Destroy()
            bodyGyro = nil
        end

        root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, 0, 0)
        hum:ChangeState(Enum.HumanoidStateType.GettingUp)

        if Rayfield then
            Rayfield:Notify({ Title = "Sky Sleep: OFF", Content = "Kembali ke posisi normal.", Duration = 3 })
        end
    end
end

-- INTEGRASI KE RAYFIELD
CombatTab:CreateKeybind({
    Name = "Tiduran / Sleep (Toggle)",
    CurrentKeybind = "Z",
    HoldToInteract = false,
    Flag = "SleepKey",
    Callback = function(Keybind)
        toggleSleep()
    end,
})
CombatTab:CreateSection(" ")
local Graphic = Window:CreateTab("Graphics", 4483362458)
Graphic:CreateSection("HD Lighting Settings")
Graphic:CreateButton({
    Name = "Enable Ultra HD + No Fog",
    Callback = function()
        local Lighting = game:GetService("Lighting")

        Lighting.FogEnd = 999999
        Lighting.FogStart = 999999
        Lighting.Atmosphere:Destroy()

        Lighting.Brightness = 2.5
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = true
        Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)

        local Bloom = Lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect", Lighting)
        Bloom.Intensity = 0.8
        Bloom.Size = 20
        Bloom.Threshold = 1.5

        local SunRays = Lighting:FindFirstChildOfClass("SunRaysEffect") or Instance.new("SunRaysEffect", Lighting)
        SunRays.Intensity = 0.15
        SunRays.Spread = 0.2

        local ColorCorrection = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or
            Instance.new("ColorCorrectionEffect", Lighting)
        ColorCorrection.Brightness = 0.05
        ColorCorrection.Contrast = 0.2
        ColorCorrection.Saturation = 0.2

        Rayfield:Notify({
            Title = "Visuals Optimized",
            Content = "Fog Removed & HD Graphics Enabled!",
            Duration = 5,
            Image = 4483362458,
        })
    end,
})

Graphic:CreateToggle({
    Name = "Anti-Fog (Always Clear)",
    CurrentValue = true,
    Flag = "FogToggle",
    Callback = function(Value)
        if Value then
            game:GetService("Lighting").FogEnd = 999999
        else
            game:GetService("Lighting").FogEnd = 1000 -- Reset ke standar
        end
    end,
})
Graphic:CreateToggle({
    Name = "Always Day / Bright",
    CurrentValue = false,
    Flag = "AlwaysDay",
    Callback = function(Value)
        _G.AlwaysDay = Value
        if Value then
            Lighting.ClockTime = 12
            Lighting.Brightness = 2
            Lighting.GlobalShadows = false
        else
            Lighting.GlobalShadows = true
            Lighting.Brightness = 1
        end
    end,
})
Graphic:CreateSection("Camera Customization")
Graphic:CreateSlider({
    Name = "Field of View",
    Range = { 70, 120 },
    Increment = 1,
    Suffix = "°",
    CurrentValue = 70,
    Flag = "FOV_Slider",
    Callback = function(Value)
        workspace.CurrentCamera.FieldOfView = Value
    end,
})
Graphic:CreateSlider({
    Name = "Camera Height Offset",
    Range = { -5, 15 },
    Increment = 1,
    Suffix = " Studs",
    CurrentValue = 0,
    Callback = function(Value)
        local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.CameraOffset = Vector3.new(0, Value, 0)
        end
    end,
})

Graphic:CreateSection("Atmosphere Manipulator")
Graphic:CreateToggle({
    Name = "Full Bright / No Shadows",
    CurrentValue = false,
    Flag = "FullBright",
    Callback = function(Value)
        if Value then
            game:GetService("Lighting").Brightness = 2
            game:GetService("Lighting").ClockTime = 14
            game:GetService("Lighting").FogEnd = 100000
            game:GetService("Lighting").GlobalShadows = false
        else
            game:GetService("Lighting").Brightness = 1
            game:GetService("Lighting").GlobalShadows = true
        end
    end,
})

Graphic:CreateSlider({
    Name = "Time of Day",
    Range = { 0, 24 },
    Increment = 0.1,
    Suffix = " Hours",
    CurrentValue = 12,
    Flag = "Time",
    Callback = function(Value)
        game:GetService("Lighting").ClockTime = Value
    end,
})

Graphic:CreateButton({
    Name = "Neon World Effect",
    Callback = function()
        local Bloom = Instance.new("BloomEffect", game:GetService("Lighting"))
        Bloom.Intensity = 1
        Bloom.Size = 24
        Bloom.Threshold = 0.5
        Rayfield:Notify({ Title = "VanzX Hub", Content = "Neon World Activated!", Duration = 3 })
    end,
})
Graphic:CreateSection(" ")
local LogTab = Window:CreateTab("Log Monitor", 4483362458)
LogTab:CreateToggle({
    Name = "Monitor All Chat",
    CurrentValue = false,
    Flag = "ChatLog",
    Callback = function(Value)
        _G.Logging = Value
        game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.OnMessageDoneFiltering.OnClientEvent:Connect(function(
            data)
            if _G.Logging then
                print("[CHAT LOG] " .. data.FromSpeaker .. ": " .. data.Message)
            end
        end)
    end,
})
local ServerTab = Window:CreateTab("Server", 4483362458)
local function SmoothLeave()
    local player = game.Players.LocalPlayer
    local gui = Instance.new("ScreenGui")
    gui.Name = "LeaveEffect"
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999999
    gui.Parent = player:WaitForChild("PlayerGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, 0)
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "Disconnecting..."
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 30
    label.Parent = frame

    -- Animasi Smooth menggunakan TweenService
    local TS = game:GetService("TweenService")
    local info = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    local fadeTween = TS:Create(frame, info, { BackgroundTransparency = 0 })
    local textTween = TS:Create(label, info, { TextTransparency = 0 })

    -- Jalankan Animasi
    fadeTween:Play()
    textTween:Play()

    fadeTween.Completed:Connect(function()
        task.wait(0.5)
        game:Shutdown()
    end)
end
ServerTab:CreateSection("Friend List")
local FriendsDropdown = ServerTab:CreateDropdown({
    Name = "Online Friends List",
    Options = GetOnlineFriends(),
    CurrentOption = { "Check Friends" },
    MultipleOptions = false,
    Callback = function(Option)
        local selectedString = Option[1]
        local username = selectedString:match("👤%s*(%w+)") -- Mengambil kata pertama setelah icon user

        local data = rawFriendsData[username]

        if data and data.PlaceId then
            Rayfield:Notify({
                Title = "Teleporting...",
                Content = "Mencoba join ke server " .. username,
                Duration = 3,
                Image = "send"
            })
            local tpSuccess, tpError = pcall(function()
                if data.JobId and data.JobId ~= "" then
                    TeleportService:TeleportToPlaceInstance(data.PlaceId, data.JobId, LP)
                else
                    TeleportService:Teleport(data.PlaceId, LP)
                end
            end)

            if not tpSuccess then
                warn("Teleport Gagal: " .. tostring(tpError))
            end
        else
            Rayfield:Notify({
                Title = "Error",
                Content = "Data server teman tidak ditemukan atau private.",
                Duration = 3,
                Image = "x-circle"
            })
        end
    end,
})

-- Tombol Refresh (Sama seperti sebelumnya)
ServerTab:CreateButton({
    Name = "Refresh Friends Status",
    Callback = function()
        FriendsDropdown:Set(GetOnlineFriends())
    end,
})
local TeleportService = game:GetService("TeleportService")
local LP = game:GetService("Players").LocalPlayer
local ViolenceDistrictID = 93978595733734 -- Pastikan ini Place ID yang benar untuk Violence District

-- [[ UI ELEMENT ]] --
ServerTab:CreateSection("Server Shortcuts")

ServerTab:CreateButton({
   Name = "Join Violence District",
   Callback = function()
       -- Memberikan notifikasi sebelum pindah server
       Rayfield:Notify({
          Title = "Teleporting...",
          Content = "Menghubungkan ke server Violence District, mohon tunggu.",
          Duration = 5,
          Image = 4483362458,
       })
       
       -- Eksekusi Teleport
       task.wait(1)
       TeleportService:Teleport(ViolenceDistrictID, LP)
   end,
})

ServerTab:CreateButton({
   Name = "Rejoin Current Server",
   Callback = function()
       TeleportService:Teleport(game.PlaceId, LP)
   end,
})

ServerTab:CreateButton({
   Name = "Server Hop (Cari Server Baru)",
   Callback = function()
       local HttpService = game:GetService("HttpService")
       local Servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
       for _, s in pairs(Servers.data) do
           if s.playing < s.maxPlayers and s.id ~= game.JobId then
               TeleportService:TeleportToPlaceInstance(game.PlaceId, s.id, LP)
               break
           end
       end
   end,
})
ServerTab:CreateSection("Map Scanner")
ServerTab:CreateButton({
    Name = "Scan Map",
    Callback = function()
        -- Reset hasil scan sebelumnya
        ScanResults = {}
        print("--- Starting Map Scan ---")

        for _, v in ipairs(workspace:GetDescendants()) do
            pcall(function()
                -- 1. Mencari Item Gratis (ClickDetector)
                if v:IsA("ClickDetector") then
                    table.insert(ScanResults, "Found Clickable: " .. v.Parent.Name)
                end

                -- 2. Mencari Pintu/Dinding Tembus (CanCollide False tapi Visible)
                if v:IsA("BasePart") and v.Transparency < 0.5 and v.CanCollide == false then
                    if v.Size.X > 2 and v.Size.Y > 2 then -- Hanya dinding besar
                        table.insert(ScanResults, "Possible Secret Path: " .. v.Name)
                    end
                end

                -- 3. Mencari Objek Tersembunyi (Sangat Kecil tapi punya Script)
                if v:IsA("Script") or v:IsA("LocalScript") then
                    if v.Parent:IsA("BasePart") and v.Parent.Transparency == 1 then
                        table.insert(ScanResults, "Hidden Scripted Part: " .. v.Parent.Name)
                    end
                end

                -- 4. Mencari ProximityPrompt tanpa proteksi
                if v:IsA("ProximityPrompt") and v.HoldDuration == 0 then
                    table.insert(ScanResults, "Instant Prompt: " .. v.ObjectText .. " - " .. v.ActionText)
                end
            end)
        end

        -- Menampilkan hasil ke Console (F9) agar rapi
        if #ScanResults > 0 then
            for _, result in ipairs(ScanResults) do
                print("[SCAN]: " .. result)
            end
            sendNotif("Scan Complete", "Found " .. #ScanResults .. " potential flaws. Check Console (F9).", "")
        else
            sendNotif("Scan Complete", "No obvious flaws found.", "")
        end
    end,
})

ServerTab:CreateSection("Server Management")
ServerTab:CreateButton({
    Name = "Anti-AFK",
    Callback = function()
        local VirtualUser = game:GetService("VirtualUser")
        game.Players.LocalPlayer.Idled:Connect(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
        Rayfield:Notify({ Title = "VanzX Hub", Content = "Anti-AFK is now Active!", Duration = 5 })
    end,
})
ServerTab:CreateButton({
    Name = "Leave Server",
    Callback = function()
        Rayfield:Notify({
            Title = "Leaving...",
            Content = "Waiting....",
            Duration = 2
        })
        SmoothLeave()
    end,
})
ServerTab:CreateButton({
    Name = "Rejoin Server",
    Callback = function() TeleportService:Teleport(game.PlaceId, LP) end,
})
ServerTab:CreateButton({
    Name = "Copy Server ID (JobId)",
    Callback = function()
        local jobId = game.JobId
        local placeId = game.PlaceId

        Rayfield:Notify({
            Title = "Server Information",
            Content = "JobId: " .. tostring(jobId),
            Duration = 10
        })

        if setclipboard then
            setclipboard(jobId)
            Rayfield:Notify({
                Title = "Success!",
                Content = "JobId telah disalin ke clipboard.",
                Duration = 2
            })
        end

        print("--- SERVER INFO ---")
        print("Place ID: " .. placeId)
        print("Job ID: " .. jobId)
        print("-------------------")
    end,
})
ServerTab:CreateButton({
    Name = "Detect Admin",
    Callback = function()
        for _, v in pairs(Players:GetPlayers()) do
            if v:GetRankInGroup(1) > 200 then
                Rayfield:Notify({ Title = "Warning", Content = "Admin Detected: " .. v.Name, Duration = 10 })
            end
        end
        Rayfield:Notify({ Title = "System", Content = "Scan Complete.", Duration = 3 })
    end,
})
ServerTab:CreateSection("Security & Kick")
ServerTab:CreateButton({
    Name = "Hide Chat",
    Default = false,
    Icon = "message-square-off",
    Callback = function(Value)
        SetChatVisible(not Value)
    end
})
ServerTab:CreateButton({
    Name = "Instant Self-Kick",
    Callback = function()
        game.Players.LocalPlayer:Kick(
            "\n[VANZ EXECUTOR PRO]\n\nKamu telah keluar dari server secara manual.\nSesi diakhiri untuk keamanan.")
    end,
})
ServerTab:CreateToggle({
    Name = "Hide Group Prompt",
    CurrentValue = false,
    Flag = "AntiPopUp",
    Image = 10734950056,
    Callback = function(Value)
        _G.AntiSocial = Value

        if _G.AntiSocial then
            for _, gui in ipairs(PlayerGui:GetChildren()) do
                if gui:IsA("ScreenGui") and (gui.Name:find("Social") or gui.Name:find("Group")) then
                    gui.Enabled = false
                end
            end
        end
    end,
})

task.spawn(function()
    while task.wait(1) do
        if _G.AntiSocial then
            for _, gui in ipairs(PlayerGui:GetChildren()) do
                if gui:IsA("ScreenGui") and (gui.Name:find("Social") or gui.Name:find("Group")) then
                    gui.Enabled = false
                end
            end
        end
    end
end)
ServerTab:CreateToggle({
    Name = "Anti Purchase Prompt",
    CurrentValue = false,
    Flag = "AntiPurchase",
    Image = 10734950056,
    Callback = function(Value)
        AntiPurchaseEnabled = Value
    end,
})
local AutoKickAdmin = false
ServerTab:CreateToggle({
    Name = "Auto-Kick if Admin Joins",
    CurrentValue = false,
    Flag = "AutoKickAdmin",
    Callback = function(Value)
        AutoKickAdmin = Value

        if AutoKickAdmin then
            Rayfield:Notify({
                Title = "Security Active",
                Content = "Kamu akan otomatis keluar jika Admin terdeteksi masuk.",
                Duration = 3
            })
        end
    end,
})
game.Players.PlayerAdded:Connect(function(newPlayer)
    if AutoKickAdmin then
        local rank = newPlayer:GetRankInGroup(game.CreatorId)
        if rank >= 100 or newPlayer.UserId == game.CreatorId then
            game.Players.LocalPlayer:Kick("\n[SECURITY ALERT]\n\nAdmin Terdeteksi: " ..
                newPlayer.Name .. "\nKoneksi diputus otomatis demi keamanan akun.")
        end
    end
end)
ServerTab:CreateDropdown({
    Name = "Themes",
    Options = { "Default", "Ocean", "Amber", "Green", "Blood" },
    CurrentOption = { "Default" },
    Callback = function(Value)
    end,
})
ServerTab:CreateSection(" ")
