--[[
    Saturn UI Library — Demo / Test Script
    Тут собраны все элементы библиотеки, чтобы удобно было тыкать и искать баги.
--]]

local LIBRARY_URL = "https://raw.githubusercontent.com/buysaturn/lib/main/saturn_library.lua"
local source = game:HttpGet(LIBRARY_URL)
local chunk, compileError = loadstring(source, "SaturnLibrary")
assert(chunk, "Saturn library compile error: " .. tostring(compileError))
local SaturnLib = chunk()
assert(type(SaturnLib) == "table", "Saturn library must return a table")

local Window = SaturnLib:CreateWindow({
    Title = "Saturn",
    SubTitle = "v1.0 • test build",
    SizeX = 680,
    SizeY = 460,
    ToggleKey = Enum.KeyCode.Insert,
    BadgeText = "Active Session"
})

-- ====================================================================
-- TAB 1: MAIN
-- ====================================================================
local MainTab = Window:CreateTab({ Name = "Main" })

local AimSec = MainTab:CreateSection("Aimbot")

AimSec:CreateToggle({
    Name = "Enable Aimbot",
    Default = false,
    Flag = "Aimbot",
    Callback = function(state)
        print("Aimbot:", state)
    end
})

AimSec:CreateKeybind({
    Name = "Aim Key",
    Default = Enum.KeyCode.E,
    Flag = "Aimbot_Key",
    Callback = function(key)
        print("Aim key:", key.Name)
    end
})

AimSec:CreateDropdown({
    Name = "Target Part",
    Options = { "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart" },
    Default = "Head",
    Flag = "Aimbot_Target",
    Callback = function(opt)
        print("Target part:", opt)
    end
})

AimSec:CreateSlider({
    Name = "Smoothness",
    Min = 1,
    Max = 20,
    Default = 6,
    Decimals = 1,
    Suffix = "x",
    Flag = "Aimbot_Smooth",
    Callback = function(val) end
})

AimSec:CreateSlider({
    Name = "FOV Radius",
    Min = 20,
    Max = 360,
    Default = 90,
    Suffix = " px",
    Flag = "Aimbot_FOV",
    Callback = function(val) end
})

AimSec:CreateToggle({
    Name = "Wall Check",
    Default = true,
    Flag = "Aimbot_WallCheck",
    Callback = function(state)
        print("Wall check:", state)
    end
})

AimSec:CreateColorPicker({
    Name = "FOV Circle Color",
    Default = Color3.fromRGB(255, 255, 255),
    Flag = "Aimbot_FOVColor",
    Callback = function(color)
        print("FOV color:", color)
    end
})

local TriggerSec = MainTab:CreateSection("Triggerbot")

TriggerSec:CreateToggle({
    Name = "Enable Triggerbot",
    Default = false,
    Flag = "Trigger_Enabled",
    Callback = function(state)
        print("Triggerbot:", state)
    end
})

TriggerSec:CreateSlider({
    Name = "Delay",
    Min = 0,
    Max = 500,
    Default = 40,
    Suffix = " ms",
    Flag = "Trigger_Delay",
    Callback = function(val) end
})

-- ====================================================================
-- TAB 2: VISUALS
-- ====================================================================
local VisualsTab = Window:CreateTab({ Name = "Visuals" })
local EspSec = VisualsTab:CreateSection("Player ESP")

EspSec:CreateToggle({
    Name = "Box ESP",
    Default = true,
    Flag = "ESP_Box",
    Callback = function(state)
        print("Box ESP:", state)
    end
})

EspSec:CreateToggle({
    Name = "Name & Distance",
    Default = true,
    Flag = "ESP_Names",
    Callback = function(state)
        print("Names:", state)
    end
})

EspSec:CreateToggle({
    Name = "Tracers",
    Default = false,
    Flag = "ESP_Tracers",
    Callback = function(state)
        print("Tracers:", state)
    end
})

EspSec:CreateSlider({
    Name = "Max Distance",
    Min = 100,
    Max = 2500,
    Default = 1000,
    Suffix = " m",
    Flag = "ESP_Distance",
    Callback = function(val) end
})

EspSec:CreateDropdown({
    Name = "Box Style",
    Options = { "Full", "Corners", "Outline", "Dot" },
    Default = "Corners",
    Flag = "ESP_Style",
    Callback = function(opt)
        print("Box style:", opt)
    end
})

EspSec:CreateColorPicker({
    Name = "Box Color",
    Default = Color3.fromRGB(255, 255, 255),
    Flag = "ESP_Color",
    Callback = function(color)
        print("ESP color:", color)
    end
})

EspSec:CreateButton({
    Name = "Refresh ESP",
    Callback = function()
        SaturnLib:Notify({
            Title = "Visuals",
            Content = "ESP refreshed.",
            Duration = 2
        })
    end
})

local WorldSec = VisualsTab:CreateSection("World")

WorldSec:CreateToggle({
    Name = "Fullbright",
    Default = false,
    Flag = "World_Fullbright",
    Callback = function(state)
        print("Fullbright:", state)
    end
})

WorldSec:CreateSlider({
    Name = "Field of View",
    Min = 50,
    Max = 120,
    Default = 70,
    Flag = "World_FOV",
    Callback = function(val)
        workspace.CurrentCamera.FieldOfView = val
    end
})

-- ====================================================================
-- TAB 3: PLAYER
-- ====================================================================
local PlayerTab = Window:CreateTab({ Name = "Player" })
local MoveSec = PlayerTab:CreateSection("Movement")

MoveSec:CreateSlider({
    Name = "WalkSpeed",
    Min = 16,
    Max = 200,
    Default = 16,
    Suffix = " spd",
    Flag = "Player_Speed",
    Callback = function(val)
        local char = game.Players.LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = val
        end
    end
})

MoveSec:CreateSlider({
    Name = "JumpPower",
    Min = 50,
    Max = 250,
    Default = 50,
    Suffix = " pwr",
    Flag = "Player_Jump",
    Callback = function(val)
        local char = game.Players.LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.JumpPower = val
        end
    end
})

MoveSec:CreateToggle({
    Name = "Infinite Jump",
    Default = false,
    Flag = "Player_InfJump",
    Callback = function(state)
        print("Infinite jump:", state)
    end
})

MoveSec:CreateToggle({
    Name = "Fly (visual only)",
    Default = false,
    Flag = "Player_Fly",
    Callback = function(state)
        print("Fly:", state)
    end
})

local CharSec = PlayerTab:CreateSection("Character")

CharSec:CreateButton({
    Name = "Reset Character",
    Callback = function()
        local char = game.Players.LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.Health = 0
        end
    end
})

CharSec:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        SaturnLib:Notify({
            Title = "Player",
            Content = "Rejoin requested.",
            Duration = 2
        })
    end
})

-- ====================================================================
-- TAB 4: MISC
-- ====================================================================
local MiscTab = Window:CreateTab({ Name = "Misc" })
local ToolSec = MiscTab:CreateSection("Utilities")

ToolSec:CreateButton({
    Name = "Send Test Notification",
    Callback = function()
        SaturnLib:Notify({
            Title = "Saturn",
            Content = "Тестовое уведомление.",
            Duration = 3
        })
    end
})

ToolSec:CreateButton({
    Name = "Print All Flags",
    Callback = function()
        for flag, value in pairs(SaturnLib.Flags) do
            print(flag, "=", value)
        end
    end
})

ToolSec:CreateTextBox({
    Name = "Webhook URL",
    Placeholder = "https://discord.com/api/webhooks/...",
    Flag = "Misc_Webhook",
    Callback = function(text)
        print("Webhook:", text)
    end
})

ToolSec:CreateKeybind({
    Name = "Panic Key",
    Default = Enum.KeyCode.Delete,
    Flag = "Misc_Panic",
    Callback = function(key)
        print("Panic key:", key.Name)
    end
})

local ExtraSec = MiscTab:CreateSection("Extra Toggles")

for i = 1, 4 do
    ExtraSec:CreateToggle({
        Name = "Test Toggle " .. i,
        Default = (i % 2 == 0),
        Flag = "Misc_Test" .. i,
        Callback = function(state)
            print("Test toggle " .. i .. ":", state)
        end
    })
end

-- ====================================================================
-- TAB 5: CONFIG
-- ====================================================================
local ConfigTab = Window:CreateTab({ Name = "Config" })
local CfgSec = ConfigTab:CreateSection("Configuration")

CfgSec:CreateTextBox({
    Name = "Config Name",
    Default = "default",
    Placeholder = "config name",
    Flag = "Config_Name",
    Callback = function(text)
        print("Config name:", text)
    end
})

CfgSec:CreateButton({
    Name = "Save Config",
    Callback = function()
        SaturnLib:Notify({
            Title = "Config",
            Content = "Saved \"" .. tostring(SaturnLib.Flags["Config_Name"] or "default") .. "\".",
            Duration = 2
        })
    end
})

CfgSec:CreateButton({
    Name = "Load Config",
    Callback = function()
        SaturnLib:Notify({
            Title = "Config",
            Content = "Loaded \"" .. tostring(SaturnLib.Flags["Config_Name"] or "default") .. "\".",
            Duration = 2
        })
    end
})

CfgSec:CreateButton({
    Name = "Unload Menu",
    Callback = function()
        Window:Destroy()
    end
})

-- Welcome notification
SaturnLib:Notify({
    Title = "Saturn",
    Content = "Menu loaded successfully.",
    Duration = 3
})
