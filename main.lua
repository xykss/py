-- =================================================================
-- PJESA A: Struktura Kryesore, Combat & Player (100% si HTML)
-- =================================================================

-- 1. NGARKIMI I LIBRARISË SË UI-T
-- Supozojmë përdorimin e Rayfield UI. Ky është standardi që do ndjekim.
local Rayfield = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source' ))()

-- 2. KRIJIMI I DRITARES KRYESORE
-- Konfigurimi i dritares për të përputhur pamjen dhe ndjesinë e dizajnit.
local Window = Rayfield:CreateWindow({
   Name = "BRONX.IO",
   LoadingTitle = "BRONX.IO Menu",
   LoadingSubtitle = "by Manus for South Bronx 2",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BronxIO_Config", 
      FileName = "FullConfig"
   },
   KeySystem = false 
})

-- 3. KRIJIMI I TAB-EVE (Sipas renditjes në HTML)
local CombatTab = Window:CreateTab("Combat", "rbxassetid://6034529409") 
local PlayerTab = Window:CreateTab("Player", "rbxassetid://6034529965") 
local VisualsTab = Window:CreateTab("Visuals", "rbxassetid://6034529697") 
local AutomationTab = Window:CreateTab("Automation", "rbxassetid://6034529089")
local MiscTab = Window:CreateTab("Misc", "rbxassetid://6034530125")

-- =================================================================
-- TAB 1: COMBAT (Saktësisht si në HTML)
-- =================================================================

-- Seksioni i parë: Aimbot
local AimbotSection = CombatTab:CreateSection("Aimbot")

AimbotSection:CreateToggle({
   Name = "Enable Aimbot",
   CurrentValue = true, -- 'checked' në HTML
   Flag = "AimbotEnabled",
   Callback = function(Value) print("Aimbot:", Value) end,
})

AimbotSection:CreateToggle({
   Name = "Silent Aim",
   CurrentValue = false,
   Flag = "SilentAim",
   Callback = function(Value) print("Silent Aim:", Value) end,
})

AimbotSection:CreateToggle({
   Name = "Trigger Bot",
   CurrentValue = false,
   Flag = "TriggerBot",
   Callback = function(Value) print("Trigger Bot:", Value) end,
})

AimbotSection:CreateSlider({
   Name = "Aim FOV",
   Range = {10, 360},
   Increment = 1,
   Suffix = "°",
   CurrentValue = 120,
   Flag = "AimbotFOV",
   Callback = function(Value) print("Aim FOV:", Value) end,
})

-- Seksioni i dytë: Weapon Mods
local WeaponModsSection = CombatTab:CreateSection("Weapon Mods")

WeaponModsSection:CreateToggle({
   Name = "Infinite Ammo",
   CurrentValue = true, -- 'checked'
   Flag = "InfiniteAmmo",
   Callback = function(Value) print("Infinite Ammo:", Value) end,
})

WeaponModsSection:CreateToggle({
   Name = "No Recoil",
   CurrentValue = true, -- 'checked'
   Flag = "NoRecoil",
   Callback = function(Value) print("No Recoil:", Value) end,
})

WeaponModsSection:CreateToggle({
   Name = "No Spread",
   CurrentValue = false,
   Flag = "NoSpread",
   Callback = function(Value) print("No Spread:", Value) end,
})

WeaponModsSection:CreateToggle({
   Name = "Rapid Fire",
   CurrentValue = false,
   Flag = "RapidFire",
   Callback = function(Value) print("Rapid Fire:", Value) end,
})

-- =================================================================
-- TAB 2: PLAYER (Saktësisht si në HTML)
-- =================================================================

-- Seksioni i parë: Movement
local MovementSection = PlayerTab:CreateSection("Movement")

MovementSection:CreateToggle({
   Name = "God Mode",
   CurrentValue = false,
   Flag = "GodMode",
   Callback = function(Value) print("God Mode:", Value) end,
})

MovementSection:CreateToggle({
   Name = "Infinite Stamina",
   CurrentValue = true, -- 'checked'
   Flag = "InfiniteStamina",
   Callback = function(Value) print("Infinite Stamina:", Value) end,
})

MovementSection:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 200},
   Increment = 1,
   Suffix = " studs/s",
   CurrentValue = 16,
   Flag = "WalkSpeedValue",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

MovementSection:CreateSlider({
   Name = "Jump Power",
   Range = {50, 300},
   Increment = 1,
   Suffix = " power",
   CurrentValue = 50,
   Flag = "JumpPowerValue",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
   end,
})

-- Seksioni i dytë: Actions
local ActionsSection = PlayerTab:CreateSection("Actions")

ActionsSection:CreateToggle({
   Name = "Auto Rob Store",
   CurrentValue = false,
   Flag = "AutoRob",
   Callback = function(Value) print("Auto Rob Store:", Value) end,
})

ActionsSection:CreateButton({
   Name = "Remove Wanted Lvl",
   Callback = function()
      print("Executed: Remove Wanted Level")
      -- Kodi përkatës i lojës do të vendosej këtu
   end,
})

-- Seksioni i parë: Player ESP
local PlayerESPSection = VisualsTab:CreateSection("Player ESP")

PlayerESPSection:CreateToggle({
   Name = "Enable ESP",
   CurrentValue = true, -- 'checked'
   Flag = "ESPEnabled",
   Callback = function(Value) 
      print("Main ESP Toggle:", Value) 
      -- Kodi kryesor për të aktivizuar/çaktivizuar të gjitha funksionet e ESP
   end,
})

PlayerESPSection:CreateToggle({
   Name = "Boxes",
   CurrentValue = true, -- 'checked'
   Flag = "ESPBoxes",
   Callback = function(Value) print("ESP Boxes:", Value) end,
})

PlayerESPSection:CreateToggle({
   Name = "Names",
   CurrentValue = true, -- 'checked'
   Flag = "ESPNames",
   Callback = function(Value) print("ESP Names:", Value) end,
})

PlayerESPSection:CreateToggle({
   Name = "Health",
   CurrentValue = false,
   Flag = "ESPHealth",
   Callback = function(Value) print("ESP Health:", Value) end,
})

PlayerESPSection:CreateToggle({
   Name = "Tracers",
   CurrentValue = false,
   Flag = "ESPTracers",
   Callback = function(Value) print("ESP Tracers:", Value) end,
})

-- Seksioni i dytë: World ESP
local WorldESPSection = VisualsTab:CreateSection("World ESP")

WorldESPSection:CreateToggle({
   Name = "Show Items",
   CurrentValue = false,
   Flag = "ESPItems",
   Callback = function(Value) print("ESP Show Items:", Value) end,
})

WorldESPSection:CreateToggle({
   Name = "Show Cash",
   CurrentValue = true, -- 'checked'
   Flag = "ESPCash",
   Callback = function(Value) print("ESP Show Cash:", Value) end,
})

WorldESPSection:CreateToggle({
   Name = "Full Bright",
   CurrentValue = false,
   Flag = "FullBright",
   Callback = function(Value)
      if Value then
         game:GetService("Lighting").Ambient = Color3.new(1, 1, 1)
         game:GetService("Lighting").Brightness = 2
      else
         -- Këto vlera duhet të jenë vlerat default të lojës
         game:GetService("Lighting").Ambient = Color3.fromRGB(128, 128, 128) 
         game:GetService("Lighting").Brightness = 1
      end
   end,
})

-- =================================================================
-- TAB 4: AUTOMATION (Saktësisht si në HTML)
-- =================================================================

local FarmSection = AutomationTab:CreateSection("Package Delivery Farm")

-- Variablat globale për këtë tab
local pickupPoint = nil
local dropoffPoint = nil
local isFarming = false
local farmDelay = 2
local farmLoopThread = nil

FarmSection:CreateLabel("1. Set Pickup Location (A)")
local PickupStatusLabel = FarmSection:CreateLabel("Status: Not Set")
PickupStatusLabel:SetColor(Color3.fromRGB(231, 76, 60)) -- Ngjyra e kuqe (error)

FarmSection:CreateButton({
   Name = "Set Pickup Point",
   Callback = function()
      local char = game.Players.LocalPlayer.Character
      if char and char:FindFirstChild("HumanoidRootPart") then
         pickupPoint = char.HumanoidRootPart.CFrame
         PickupStatusLabel:Set("Status: Set")
         PickupStatusLabel:SetColor(Color3.fromRGB(46, 204, 113)) -- Ngjyra jeshile (success)
         print("Pickup point set to:", pickupPoint)
      else
         print("Could not find player character to set point.")
      end
   end,
})

FarmSection:CreateLabel("2. Set Drop-off Location (B)")
local DropoffStatusLabel = FarmSection:CreateLabel("Status: Not Set")
DropoffStatusLabel:SetColor(Color3.fromRGB(231, 76, 60))

FarmSection:CreateButton({
   Name = "Set Drop-off Point",
   Callback = function()
      local char = game.Players.LocalPlayer.Character
      if char and char:FindFirstChild("HumanoidRootPart") then
         dropoffPoint = char.HumanoidRootPart.CFrame
         DropoffStatusLabel:Set("Status: Set")
         DropoffStatusLabel:SetColor(Color3.fromRGB(46, 204, 113))
         print("Drop-off point set to:", dropoffPoint)
      else
         print("Could not find player character to set point.")
      end
   end,
})

FarmSection:CreateSlider({
   Name = "Farm Delay",
   Range = {1, 10},
   Increment = 1,
   Suffix = " Seconds",
   CurrentValue = 2,
   Flag = "FarmDelay",
   Callback = function(Value)
      farmDelay = Value
   end,
})

local FarmStatusLabel = FarmSection:CreateLabel("Farm Status: Inactive")
FarmStatusLabel:SetColor(Color3.fromRGB(231, 76, 60))

local function FarmLoop()
    local currentTarget = "pickup"
    while isFarming do
        local char = game.Players.LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then
            print("Character not found, stopping farm.")
            isFarming = false
            break
        end

        if currentTarget == "pickup" then
            print("Teleporting to Pickup Point...")
            char.HumanoidRootPart.CFrame = pickupPoint
            wait(1)
            print("Interacting to get package...")
            -- Kodi për marrjen e paketës (specifik për lojën)
            currentTarget = "dropoff"
        else
            print("Teleporting to Drop-off Point...")
            char.HumanoidRootPart.CFrame = dropoffPoint
            wait(1)
            print("Interacting to deliver package...")
            -- Kodi për dorëzimin e paketës (specifik për lojën)
            currentTarget = "pickup"
        end
        
        wait(farmDelay)
    end
    -- Pasi mbaron cikli, përditëso statusin
    FarmStatusLabel:Set("Farm Status: Inactive")
    FarmStatusLabel:SetColor(Color3.fromRGB(231, 76, 60))
end

FarmSection:CreateButton({
   Name = "Start / Stop Farming",
   Callback = function()
      isFarming = not isFarming
      if isFarming then
         if pickupPoint and dropoffPoint then
            FarmStatusLabel:Set("Farm Status: Active")
            FarmStatusLabel:SetColor(Color3.fromRGB(46, 204, 113))
            farmLoopThread = coroutine.create(FarmLoop)
            coroutine.resume(farmLoopThread)
         else
            print("Cannot start: Please set both points first.")
            isFarming = false
         end
      else
         if farmLoopThread then
            coroutine.close(farmLoopThread)
            farmLoopThread = nil
         end
         print("Farming stopped by user.")
      end
   end,
})

-- =================================================================
-- TAB 5: MISC (Saktësisht si në HTML)
-- =================================================================

-- Seksioni i parë: Teleport
local TeleportSection = MiscTab:CreateSection("Teleport")
local targetPlayerName = ""

TeleportSection:CreateInput({
   Name = "Player Name",
   PlaceholderText = "Enter Player Name...",
   CharacterLimit = 30,
   Flag = "TeleportPlayerName",
   Callback = function(Text)
      targetPlayerName = Text
   end,
})

TeleportSection:CreateButton({
   Name = "Teleport to Player",
   Callback = function()
      if targetPlayerName ~= "" then
         local targetPlayer = game.Players:FindFirstChild(targetPlayerName)
         if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame
            print("Teleported to:", targetPlayerName)
         else
            Rayfield:Notify({ title = "Error", content = "Player not found or is dead.", duration = 5 })
         end
      else
         Rayfield:Notify({ title = "Error", content = "Please enter a player name.", duration = 5 })
      end
   end,
})

-- Seksioni i dytë: Give Weapon
local WeaponGiverSection = MiscTab:CreateSection("Give Weapon")
local gunName = ""

WeaponGiverSection:CreateInput({
   Name = "Gun Name",
   PlaceholderText = "Enter Gun Name (e.g., Glock)",
   CharacterLimit = 30,
   Flag = "GunNameToGive",
   Callback = function(Text)
      gunName = Text
   end,
})

WeaponGiverSection:CreateButton({
   Name = "Give Gun",
   Callback = function()
      if gunName ~= "" then
         print("Attempting to give gun:", gunName)
         -- Kodi specifik i lojës për të thirrur një RemoteEvent/Function
         -- Shembull: game.ReplicatedStorage.Events.GiveWeapon:FireServer(gunName)
         Rayfield:Notify({ title = "Action", content = "Sent request to give '" .. gunName .. "'.", duration = 5 })
      else
         Rayfield:Notify({ title = "Error", content = "Please enter a gun name.", duration = 5 })
      end
   end,
})

-- Seksioni i tretë: Menu Settings
local MenuSettingsSection = MiscTab:CreateSection("Menu Settings")

MenuSettingsSection:CreateLabel("Toggle Key: [P]") -- Supozojmë se tasti është P

MenuSettingsSection:CreateButton({
   Name = "Save Config",
   Callback = function()
      Rayfield:SaveConfiguration()
      Rayfield:Notify({ title = "Success", content = "Configuration saved!", duration = 5 })
   end,
})
