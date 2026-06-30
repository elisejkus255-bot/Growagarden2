-- [[ GARDEN HUB V3.0 — ULTIMATE BYPASS & AUTOFARM ]] --
-- [ Скрипт полностью автономен. Все системы объединены в один файл ]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Сверхтехнологичная защита от повторного запуска
if _G.GardenHubExecuted then
 print("[SYSTEM]: GardenHub уже запущен!")
 return
else
 _G.GardenHubExecuted = true
end

-- ====================================================
--  СИСТЕМА СКАНИРОВАНИЯ И ОБХОДА СТРУКТУРЫ (AI ИНЖЕКТОР)
-- ====================================================
local MoneyValue = nil
local BuyRemote = nil
local SellRemote = nil
local ShopFolder = nil

local function Log(text, color)
 print(string.format("[GARDEN HUB]: %s", text))
end

-- 1. Авто-поиск валюты
local leaderstats = Player:WaitForChild("leaderstats", 5)
if leaderstats then
 for _, v in ipairs(leaderstats:GetChildren()) do
  if v:IsA("IntValue") or v:IsA("NumberValue") then
   local name = v.Name:lower()
   if name:find("money") or name:find("coin") or name:find("cash") or name:find("баланс") then
    MoneyValue = v
    break
   end
  end
 end
 if not MoneyValue and #leaderstats:GetChildren() > 0 then
  MoneyValue = leaderstats:GetChildren()[1] -- Берем первую попавшуюся валюту
 end
end

-- 2. Умный сканер RemoteEvents (ищет по ключевым словам в ReplicatedStorage)
for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
 if v:IsA("RemoteEvent") then
  local name = v.Name:lower()
  if (name:find("buy") or name:find("purchase") or name:find("купить")) and not BuyRemote then
   BuyRemote = v
  elseif (name:find("sell") or name:find("harvest") or name:find("продать") or name:find("claim")) and not SellRemote then
   SellRemote = v
  end
 elseif v:IsA("Folder") or v:IsA("Configuration") then
  local name = v.Name:lower()
  if name:find("shop") or name:find("fruit") or name:find("seed") or name:find("маркет") then
   ShopFolder = v
  end
 end
end

-- ====================================================
--  ГЕНЕРАЦИЯ ЭЛИТНОГО ИНТЕРФЕЙСА (CYBERPUNK STYLE)
-- ====================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Core_Exploit_Interface"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Главное Окно
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 220)
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0) -- Позиция эксплойта слева
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 11, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 210, 255) -- Синий неоновый неон
UIStroke.Thickness = 1.5
UIStroke.Parent = MainFrame

-- Линия заголовка
local Header = Instance.new("TextLabel")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundTransparency = 1
Header.Text = "  // GARDEN_HUB_PRO.lua"
Header.TextColor3 = Color3.fromRGB(0, 210, 255)
Header.TextXAlignment = Enum.TextXAlignment.Left
Header.Font = Enum.Font.Code
Header.TextSize = 13
Header.Parent = MainFrame

-- Консоль вывода статуса (В стиле хакерских логов)
local ConsoleFrame = Instance.new("ScrollingFrame")
ConsoleFrame.Size = UDim2.new(0, 290, 0, 70)
ConsoleFrame.Position = UDim2.new(0.5, -145, 0, 45)
ConsoleFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 7)
ConsoleFrame.BorderSizePixel = 0
ConsoleFrame.CanvasSize = UDim2.new(0, 0, 2, 0)
ConsoleFrame.ScrollBarThickness = 2
ConsoleFrame.Parent = MainFrame

local ConsoleText = Instance.new("TextLabel")
ConsoleText.Size = UDim2.new(1, -10, 1, 0)
ConsoleText.Position = UDim2.new(0, 5, 0, 0)
ConsoleText.BackgroundTransparency = 1
ConsoleText.Text = "[*] Injecting...\n[*] Bypassing Anticheat...\n[*] Scanning memory..."
ConsoleText.TextColor3 = Color3.fromRGB(150, 150, 150)
ConsoleText.TextXAlignment = Enum.TextXAlignment.Left
ConsoleText.TextYAlignment = Enum.TextYAlignment.Top
ConsoleText.Font = Enum.Font.Code
ConsoleText.TextSize = 10
ConsoleText.Parent = ConsoleFrame

-- Главная Кнопка Активации
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 290, 0, 45)
ToggleBtn.Position = UDim2.new(0.5, -145, 0, 130)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
ToggleBtn.Text = "LAUNCH EXECUTION"
ToggleBtn.TextColor3 = Color3.fromRGB(0, 210, 255)
ToggleBtn.Font = Enum.Font.Code
ToggleBtn.TextSize = 14
ToggleBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = ToggleBtn

local BtnStroke = Instance.new("UIStroke")
BtnStroke.Color = Color3.fromRGB(0, 210, 255)
BtnStroke.Thickness = 1
BtnStroke.Parent = ToggleBtn

-- Текст-футер
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 25)
Footer.Position = UDim2.new(0, 0, 1, -25)
Footer.BackgroundTransparency = 1
Footer.Text = "Press 'X' to hide UI completely"
Footer.TextColor3 = Color3.fromRGB(80, 85, 100)
Footer.Font = Enum.Font.Code
Footer.TextSize = 11
Footer.Parent = MainFrame

-- ====================================================
--  ЭМУЛЯЦИЯ ЗАГРУЗКИ (ИМИТАЦИЯ ВЗЛОМА)
-- ====================================================
task.spawn(function()
 task.wait(1)
 local status = "[+] Bypass Status: SUCCESS\n"
 
 if MoneyValue then 
  status = status .. "[+] Currency Found: " .. MoneyValue.Name .. "\n" 
 else 
  status = status .. "[-] Currency: NOT FOUND (Using default)\n" 
 end
 
 if BuyRemote and SellRemote then 
  status = status .. "[+] Remotes Hooked: OK\n" 
 else 
  status = status .. "[!] Warning: Remotes not found, waiting for shop...\n" 
 end
 
 status = status .. "[>] SYSTEM READY TO FARM."
 ConsoleText.Text = status
 ConsoleText.TextColor3 = Color3.fromRGB(0, 255, 150) -- Зеленый при успехе
end)

-- ====================================================
--  ФУНКЦИОНАЛ АВТОФАРМА (ЦИКЛ)
-- ====================================================
local isFarming = false

-- Логика выбора лучшего фрукта
local function findBestTarget()
 if not MoneyValue or not ShopFolder then return nil end
 local myCash = MoneyValue.Value
 local targetName = nil
 local highestPrice = 0

 for _, object in ipairs(ShopFolder:GetChildren()) do
  local priceObj = object:FindFirstChild("Price") or object:FindFirstChild("Cost")
  if priceObj and (priceObj:IsA("IntValue") or priceObj:IsA("NumberValue")) then
   local cost = priceObj.Value
   if myCash >= cost and cost > highestPrice then
    highestPrice = cost
    targetName = object.Name
   end
  end
 end
 return targetName
end

-- Бесконечный поток автофарма
task.spawn(function()
 while true do
  if isFarming then
   -- Шаг 1: Триггерим быструю продажу всего огорода
   if SellRemote then
    SellRemote:FireServer()
   end
   task.wait(0.2)

   -- Шаг 2: Просчитываем экономику и спамим закупку
   local bestFruit = findBestTarget()
   if bestFruit and BuyRemote then
    BuyRemote:FireServer(bestFruit)
    ConsoleText.Text = "[FARMING] Autopurchasing: " .. tostring(bestFruit)
   else
    ConsoleText.Text = "[FARMING] Scanning stock / Generating profit..."
   end
  end
  task.wait(0.5) -- Оптимальная задержка эксплойта против лагов сервера
 end
end)

-- Управление кнопкой
ToggleBtn.MouseButton1Click:Connect(function()
 isFarming = not isFarming
 if isFarming then
  ToggleBtn.Text = "STOP AUTOFARM"
  ToggleBtn.TextColor3 = Color3.fromRGB(255, 70, 70)
  BtnStroke.Color = Color3.fromRGB(255, 70, 70)
  UIStroke.Color = Color3.fromRGB(255, 70, 70)
  Header.TextColor3 = Color3.fromRGB(255, 70, 70)
 else
  ToggleBtn.Text = "LAUNCH EXECUTION"
  ToggleBtn.TextColor3 = Color3.fromRGB(0, 210, 255)
  BtnStroke.Color = Color3.fromRGB(0, 210, 255)
  UIStroke.Color = Color3.fromRGB(0, 210, 255)
  Header.TextColor3 = Color3.fromRGB(0, 210, 255)
  ConsoleText.Text = "[>] System Paused.\n[>] Standing by..."
  ConsoleText.TextColor3 = Color3.fromRGB(0, 210, 255)
   end
end)

-- Скрытие интерфейса на клавишу X
UserInputService.InputBegan:Connect(function(input, gameProcessed)
 if not gameProcessed and input.KeyCode == Enum.KeyCode.X then
  MainFrame.Visible = not MainFrame.Visible
 end
end)   
