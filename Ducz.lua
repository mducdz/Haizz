
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- WINDOW
local Window = Rayfield:CreateWindow({
   Name = "🍌 Banana Hub",
   LoadingTitle = "Banana Hub",
   LoadingSubtitle = "Yellow Edition",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BananaHub",
      FileName = "BananaStyle"
   },
   KeySystem = false
})

-- MAIN TAB
local MainTab = Window:CreateTab("🍌 Main", 4483362458)

MainTab:CreateToggle({
   Name = "Auto Farm",
   CurrentValue = false,
   Callback = function(Value)
      print("Auto Farm:", Value)
   end,
})

MainTab:CreateToggle({
   Name = "Fast Attack",
   CurrentValue = false,
   Callback = function(Value)
      print("Fast Attack:", Value)
   end,
})

MainTab:CreateSlider({
   Name = "Walk Speed",
   Range = {16, 250},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

-- VISUAL TAB
local VisualTab = Window:CreateTab("👁 Visual", 4483362458)

VisualTab:CreateToggle({
   Name = "ESP Player",
   CurrentValue = false,
   Callback = function(Value)
      print("ESP:", Value)
   end,
})

-- SETTINGS TAB
local SettingsTab = Window:CreateTab("⚙ Settings", 4483362458)

SettingsTab:CreateButton({
   Name = "Destroy UI",
   Callback = function()
      Rayfield:Destroy()
   end,
})

-- MENU TOGGLE (RightShift giống Banana Hub)
Rayfield:Notify({
   Title = "Banana Hub",
   Content = "Press RightShift to open/close menu 🍌",
   Duration = 6.5
})
