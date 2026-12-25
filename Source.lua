-- Load Redz Hub UI Library
local redzlib = loadstring(game:HttpGet("https://raw.githubusercontent.com/tbao143/Library-ui/refs/heads/main/Redzhubui"))()

-- Create the main window
local Window = redzlib:MakeWindow({
    Title = "mybloxboxhub",
    SubTitle = "by mv3268732",
    SaveFolder = "mybloxboxhub_config"
})

-- Minimize button
Window:AddMinimizeButton({
    Button = {
        Image = "rbxassetid://71014873973869",
        BackgroundTransparency = 0
    },
    Corner = {
        CornerRadius = UDim.new(0, 8)
    }
})

-- Community / Info tab
local CommunityTab = Window:MakeTab({"Community", "mail"})
CommunityTab:AddDiscordInvite({
    Name = "Project Community",
    Description = "Updates and notes for mybloxboxhub",
    Logo = "rbxassetid://18751483361",
    Invite = "https://discord.gg/example"
})

-- Main controls tab
local MainTab = Window:MakeTab({"Main", "dice-1"})
Window:SelectTab(MainTab)

MainTab:AddButton({
    "Test Button (<font color='rgb(88, 101, 242)'>Hello World</font>)",
    function()
        print("Hello World!")
    end
})

local SampleToggle = MainTab:AddToggle({
    Name = "Sample Toggle",
    Description = "Prints state (<font color='rgb(0, 255, 0)'>On</font> / <font color='rgb(255, 0, 0)'>Off</font>)",
    Default = false
})
SampleToggle:Callback(function(Value)
    print("Toggle is:", Value and "On" or "Off")
end)

MainTab:AddSlider({
    Name = "Sample Slider",
    Min = 1,
    Max = 300,
    Increase = 5,
    Default = 16,
    Callback = function(Value)
        print("Slider value is:", Value)
    end
})

-- Settings / playground tab
local SettingsTab = Window:MakeTab({"Settings", "dice-2"})
SettingsTab:AddSection({"Notes"})
SettingsTab:AddParagraph({
    "Starter Notes",
    "UI template in progress.\nAdd new controls here as you learn."
})

SettingsTab:AddDropdown({
    Name = "Sample Dropdown",
    Description = "Prints the selected option",
    Options = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "10"},
    Default = "2",
    Flag = "sample_dropdown",
    Callback = function(selected)
        print("Selected value:", selected)
    end
})

SettingsTab:AddTextBox({
    Name = "Sample TextBox",
    Description = "Prints whatever you type",
    PlaceholderText = "Type something...",
    Callback = function(text)
        print(text)
    end
})
