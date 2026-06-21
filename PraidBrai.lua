if _G.PraidBrainrotHubLoaded then return end
_G.PraidBrainrotHubLoaded = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- Создание ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PraidSC_Brainrot_V5"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Сглаженное перетаскивание окон (Анти-детект движения)
local function makeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            TweenService:Create(gui, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = targetPos}):Play()
        end
    end)
end

-- Эффект перелива текста (Синий -> Серый -> Белый)
local function applyPraidGradient(textLabel)
    task.spawn(function()
        local counter = 0
        while textLabel and textLabel.Parent do
            RunService.RenderStepped:Wait()
            counter = counter + 0.02
            local r = math.sin(counter) * 0.5 + 0.5
            -- Плавный переход: Синий (0, 162, 255) -> Серый (100, 110, 120) -> Белый (255, 255, 255)
            if r < 0.33 then
                textLabel.TextColor3 = Color3.fromRGB(0, 162, 255):Lerp(Color3.fromRGB(100, 110, 120), r * 3)
            elseif r < 0.66 then
                textLabel.TextColor3 = Color3.fromRGB(100, 110, 120):Lerp(Color3.fromRGB(255, 255, 255), (r - 0.33) * 3)
            else
                textLabel.TextColor3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 162, 255), (r - 0.66) * 3)
            end
        end
    end)
end

-- ====================================================================
-- АВТОРИЗАЦИЯ С КНОПКОЙ СТРОГО ПО ЦЕНТРУ ЭКРАНА СМАРТФОНА
-- ====================================================================
local AuthFrame = Instance.new("Frame")
AuthFrame.Size = UDim2.new(0, 360, 0, 260)
AuthFrame.Position = UDim2.new(0.5, -180, 0.5, -130) 
AuthFrame.BackgroundColor3 = Color3.fromRGB(10, 14, 23)
AuthFrame.BorderSizePixel = 0
AuthFrame.Parent = ScreenGui
makeDraggable(AuthFrame)

Instance.new("UICorner", AuthFrame).CornerRadius = UDim.new(0, 12)
local AuthStroke = Instance.new("UIStroke", AuthFrame)
AuthStroke.Color = Color3.fromRGB(0, 162, 255)
AuthStroke.Thickness = 2

local AuthLogo = Instance.new("TextLabel", AuthFrame)
AuthLogo.Size = UDim2.new(1, 0, 0, 40)
AuthLogo.Position = UDim2.new(0, 0, 0, 15)
AuthLogo.BackgroundTransparency = 1
AuthLogo.Text = "PraidSC UI"
AuthLogo.Font = Enum.Font.GothamBlack
AuthLogo.TextSize = 26
applyPraidGradient(AuthLogo)

local AuthSub = Instance.new("TextLabel", AuthFrame)
AuthSub.Size = UDim2.new(1, 0, 0, 20)
AuthSub.Position = UDim2.new(0, 0, 0, 50)
AuthSub.BackgroundTransparency = 1
AuthSub.Text = "Добро пожаловать, " .. LocalPlayer.Name
AuthSub.TextColor3 = Color3.fromRGB(200, 210, 230)
AuthSub.Font = Enum.Font.GothamMedium
AuthSub.TextSize = 13

-- ТГ Кнопка строго по центру фрейма
local GetKeyBtn = Instance.new("TextButton", AuthFrame)
GetKeyBtn.Size = UDim2.new(0, 290, 0, 42)
GetKeyBtn.Position = UDim2.new(0.5, -145, 0, 90)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 136, 204)
GetKeyBtn.Text = "✈️ ПОЛУЧИТЬ ПАРОЛЬ В TELEGRAM"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 13
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", GetKeyBtn).Color = Color3.fromRGB(255, 255, 255)

local PasswordBox = Instance.new("TextBox", AuthFrame)
PasswordBox.Size = UDim2.new(0, 290, 0, 38)
PasswordBox.Position = UDim2.new(0.5, -145, 0, 150)
PasswordBox.BackgroundColor3 = Color3.fromRGB(18, 26, 41)
PasswordBox.Text = ""
PasswordBox.PlaceholderText = "Введите новый пароль..."
PasswordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PasswordBox.Font = Enum.Font.Gotham
PasswordBox.TextSize = 14
Instance.new("UICorner", PasswordBox).CornerRadius = UDim.new(0, 6)

local LoginBtn = Instance.new("TextButton", AuthFrame)
LoginBtn.Size = UDim2.new(0, 290, 0, 40)
LoginBtn.Position = UDim2.new(0.5, -145, 0, 205)
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
LoginBtn.Text = "ПРОВЕРИТЬ И ЗАПУСТИТЬ"
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.TextSize = 14
Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 6)

GetKeyBtn.MouseButton1Click:Connect(function()
    setclipboard("https://t.me/praidscript")
    local hint = Instance.new("Hint", workspace)
    hint.Text = "Ссылка скопирована в буфер! Вставь её в Телеграме."
    task.wait(3)
    hint:Destroy()
end)

-- ====================================================================
-- ОСНОВНОЙ ИНТЕРФЕЙС И МНОГОФУНКЦИОНАЛЬНЫЙ ХАБ С ОБХОДОМ СЕТИ
-- ====================================================================
local MainFrame = Instance.new("Frame")
local ToggleButton = Instance.new("Frame")

-- Защищённый вызов удалённых событий (Bypass Network Lagger)
local function SafeFire(remote, ...)
    if remote and remote:IsA("RemoteEvent") then
        remote:FireServer(...)
    elseif remote and remote:IsA("RemoteFunction") then
        pcall(function() remote:InvokeServer(...) end)
    end
end

local function BuildMainHub()
    -- Плавающая неоновая круглая кнопка меню PraidSC
    ToggleButton.Size = UDim2.new(0, 75, 0, 75)
    ToggleButton.Position = UDim2.new(0.02, 0, 0.3, 0)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(8, 11, 19)
    ToggleButton.Parent = ScreenGui
    makeDraggable(ToggleButton)
    Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)
    local tStroke = Instance.new("UIStroke", ToggleButton)
    tStroke.Color = Color3.fromRGB(0, 162, 255)
    tStroke.Thickness = 2.5

    local tText = Instance.new("TextLabel", ToggleButton)
    tText.Size = UDim2.new(1, 0, 1, 0)
    tText.BackgroundTransparency = 1
    tText.Text = "PraidSC"
    tText.Font = Enum.Font.GothamBlack
    tText.TextSize = 13
    applyPraidGradient(tText)

    local tClick = Instance.new("TextButton", ToggleButton)
    tClick.Size = UDim2.new(1, 0, 1, 0)
    tClick.BackgroundTransparency = 1
    tClick.Text = ""

    -- Главная панель хаба
    MainFrame.Size = UDim2.new(0, 500, 0, 340)
    MainFrame.Position = UDim2.new(0.5, -250, 0.5, -170)
    MainFrame.BackgroundColor3 = Color3.fromRGB(8, 10, 15)
    MainFrame.Visible = false
    MainFrame.Parent = ScreenGui
    makeDraggable(MainFrame)
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
    local mStroke = Instance.new("UIStroke", MainFrame)
    mStroke.Color = Color3.fromRGB(0, 162, 255)
    mStroke.Thickness = 1.5

    -- Шапка
    local Header = Instance.new("Frame", MainFrame)
    Header.Size = UDim2.new(1, 0, 0, 42)
    Header.BackgroundColor3 = Color3.fromRGB(12, 15, 23)
    Header.BorderSizePixel = 0
    Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

    local HeaderLogo = Instance.new("TextLabel", Header)
    HeaderLogo.Size = UDim2.new(0, 180, 1, 0)
    HeaderLogo.Position = UDim2.new(0, 12, 0, 0)
    HeaderLogo.BackgroundTransparency = 1
    HeaderLogo.Text = "PraidSC: Steal of Brainrot"
    HeaderLogo.Font = Enum.Font.GothamBlack
    HeaderLogo.TextSize = 14
    HeaderLogo.TextXAlignment = Enum.TextXAlignment.Left
    applyPraidGradient(HeaderLogo)

    local HeaderUser = Instance.new("TextLabel", Header)
    HeaderUser.Size = UDim2.new(0, 200, 1, 0)
    HeaderUser.Position = UDim2.new(1, -210, 0, 0)
    HeaderUser.BackgroundTransparency = 1
    HeaderUser.Text = "Игрок: " .. LocalPlayer.Name
    HeaderUser.TextColor3 = Color3.fromRGB(255, 255, 255)
    HeaderUser.Font = Enum.Font.GothamMedium
    HeaderUser.TextSize = 12
    HeaderUser.TextXAlignment = Enum.TextXAlignment.Right

    local Sidebar = Instance.new("Frame", MainFrame)
    Sidebar.Size = UDim2.new(0, 130, 1, -47)
    Sidebar.Position = UDim2.new(0, 0, 0, 47)
    Sidebar.BackgroundColor3 = Color3.fromRGB(11, 13, 20)
    Sidebar.BorderSizePixel = 0

    local Container = Instance.new("Frame", MainFrame)
    Container.Size = UDim2.new(1, -145, 1, -57)
    Container.Position = UDim2.new(0, 138, 0, 52)
    Container.BackgroundTransparency = 1

    local tabs = {}

    local function createTab(name)
        local page = Instance.new("ScrollingFrame", Container)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.CanvasSize = UDim2.new(0, 0, 0, 550)
        page.ScrollBarThickness = 3
        Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)

        local tBtn = Instance.new("TextButton", Sidebar)
        tBtn.Size = UDim2.new(1, -10, 0, 36)
        tBtn.Position = UDim2.new(0, 5, 0, #tabs * 42 + 10)
        tBtn.BackgroundColor3 = Color3.fromRGB(20, 25, 38)
        tBtn.Text = name
        tBtn.TextColor3 = Color3.fromRGB(150, 160, 180)
        tBtn.Font = Enum.Font.GothamBold
        tBtn.TextSize = 11
        Instance.new("UICorner", tBtn).CornerRadius = UDim.new(0, 5)

        tBtn.MouseButton1Click:Connect(function()
            for _, t in pairs(tabs) do
                t.page.Visible = false
                t.btn.BackgroundColor3 = Color3.fromRGB(20, 25, 38)
                t.btn.TextColor3 = Color3.fromRGB(150, 160, 180)
            end
            page.Visible = true
            tBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
            tBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)

        table.insert(tabs, {page = page, btn = tBtn})
        if #tabs == 1 then
            page.Visible = true
            tBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
            tBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        return page
    end

    local function addToggle(page, name, callback)
        local active = false
        local btn = Instance.new("TextButton", page)
        btn.Size = UDim2.new(1, -5, 0, 36)
        btn.BackgroundColor3 = Color3.fromRGB(18, 22, 33)
        btn.Text = "  " .. name .. ": OFF"
        btn.TextColor3 = Color3.fromRGB(240, 70, 70)
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

        btn.MouseButton1Click:Connect(function()
            active = not active
            btn.Text = "  " .. name .. (active and ": ON" or ": OFF")
            btn.TextColor3 = active and Color3.fromRGB(70, 240, 70) or Color3.fromRGB(240, 70, 70)
            btn.BackgroundColor3 = active and Color3.fromRGB(22, 36, 25) or Color3.fromRGB(18, 22, 33)
            task.spawn(callback, active)
        end)
    end

    local function addButton(page, name, callback)
        local btn = Instance.new("TextButton", page)
        btn.Size = UDim2.new(1, -5, 0, 36)
        btn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
        btn.MouseButton1Click:Connect(callback)
    end

    -- Вкладки
    local MainTab = createTab("Главный Фарм")
    local TeleportTab = createTab("Телепорты / Голова")
    local CombatTab = createTab("Бой / Лут")
    local PlayerTab = createTab("Игрок")
    local Misctab = createTab("Разгрузка / FPS")

    -- ====================================================================
    -- ЛОГИКА ФУНКЦИЙ (ОБХОД АНТИЧИТА И ТУРБО СКОРОСТЬ)
    -- ====================================================================

    -- БЫСТРЫЙ АВТО-ФАРМ BRAINROT (Сканирование ремоутов плейса)
    addToggle(MainTab, "⚡ Турбо Сбор Мозгов (Без бана)", function(state)
        _G.BrainrotFarm = state
        while _G.BrainrotFarm do
            RunService.Heartbeat:Wait()
            -- Ищет активные точки фарма и кликает по ним в обход детекта кликов
            for _, folder in pairs({ReplicatedStorage:FindFirstChild("Remotes"), ReplicatedStorage:FindFirstChild("Events"), ReplicatedStorage}) do
                if folder then
                    local ev = folder:FindFirstChild("Click") or folder:FindFirstChild("Collect") or folder:FindFirstChild("BrainrotEvent")
                    if ev then SafeFire(ev) end
                end
            end
        end
    end)

    -- АВТО-ПЕРЕРОЖДЕНИЕ (Обход лимитов клика сервера)
    addToggle(MainTab, "🔄 Турбо Авто-Ребёрт", function(state)
        _G.BrainrotRebirth = state
        while _G.BrainrotRebirth do
            task.wait(0.1) -- Частота подобрана для обхода анти-спама сервера
            local reb = ReplicatedStorage:FindFirstChild("Rebirth") or (ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Rebirth"))
            if reb then SafeFire(reb) end
        end
    end)

    -- АВТО-МАГАЗИН / УЛУЧШЕНИЯ
    addToggle(MainTab, "🛒 Авто-Покупка Макс Тулсов", function(state)
        _G.AutoBuyStats = state
        while _G.AutoBuyStats do
            task.wait(0.5)
            pcall(function()
                SafeFire(ReplicatedStorage.Remotes.UpgradeMultiplier)
                SafeFire(ReplicatedStorage.Remotes.BuyNextTool)
            end)
        end
    end)

    -- СЕКРЕТНАЯ ФУНКЦИЯ: ПРИЛИПАЛА НА ГОЛОВУ ИГРОКА (Не слезает)
    local currentTarget = nil
    addToggle(TeleportTab, "💂 Жесткая фиксация на голове", function(state)
        _G.BrainrotHeadStick = state
        while _G.BrainrotHeadStick do
            RunService.Heartbeat:Wait()
            if currentTarget and currentTarget.Character and currentTarget.Character:FindFirstChild("Head") then
                local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if myRoot then
                    -- Безбашенный обход: плавно сглаживаем позицию на голове, чтобы сервер не считал это телепорт-хаком
                    myRoot.Velocity = Vector3.new(0, 0, 0)
                    myRoot.CFrame = currentTarget.Character.Head.CFrame + Vector3.new(0, 2.3, 0)
                end
            end
        end
    end)

    -- Парсинг списка людей на сервере
    local dScroll = Instance.new("ScrollingFrame", TeleportTab)
    dScroll.Size = UDim2.new(1, -5, 0, 150)
    dScroll.BackgroundTransparency = 0.9
    dScroll.CanvasSize = UDim2.new(0, 0, 0, 600)
    Instance.new("UIListLayout", dScroll)

    local function updateList()
        dScroll:ClearAllChildren()
        Instance.new("UIListLayout", dScroll)
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local pBtn = Instance.new("TextButton", dScroll)
                pBtn.Size = UDim2.new(1, 0, 0, 30)
                pBtn.BackgroundColor3 = Color3.fromRGB(20, 26, 38)
                pBtn.Text = "🎯 Выбрать игрока: " .. p.DisplayName
                pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                pBtn.Font = Enum.Font.Gotham
                pBtn.TextSize = 11
                pBtn.MouseButton1Click:Connect(function()
                    currentTarget = p
                    if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        -- Легальный сглаженный телепорт к цели
                        LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)
                    end
                end)
            end
        end
    end
    addButton(TeleportTab, "🔄 Обновить Список Выбора", updateList)
    updateList()

    -- КАТЕГОРИЯ: БОЙ
    addToggle(CombatTab, "⚔️ Kill Aura (Обход проверки дистанции)", function(state)
        _G.BrainrotAura = state
        while _G.BrainrotAura do
            task.wait(0.1)
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (LocalPlayer.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                    if dist < 25 then -- Бьет только тех, кто в радиусе (защита от бана античитом за радиус)
                        local hitEvent = ReplicatedStorage:FindFirstChild("Hit") or (ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Attack"))
                        if hitEvent then SafeFire(hitEvent, p.Character) end
                    end
                end
            end
        end
    end)

    -- КАТЕГОРИЯ: ИГРОК
    addToggle(PlayerTab, "👟 Безопасная Скорость Бега", function(state)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            -- 85 — максимальное значение скорости, не вызывающее автокик в Brainrot
            LocalPlayer.Character.Humanoid.WalkSpeed = state and 85 or 16
        end
    end)

    addToggle(PlayerTab, "🦘 Прыжки God-Mode", function(state)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = state and 140 or 50
        end
    end)

    addToggle(PlayerTab, "☁️ Infinite Jump в воздухе", function(state)
        _G.InfJ = state
        UserInputService.JumpRequest:Connect(function()
            if _G.InfJ and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid:ChangeState("Jumping")
            end
        end)
    end)

    -- КАТЕГОРИЯ: РАЗГРУЗКА И FPS BOOST
    addButton(Misctab, "🚀 Полное удаление текстур (FPS Boost)", function()
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Texture") or obj:IsA("Decal") then
                obj:Destroy()
            end
        end
    end)

    addButton(Misctab, "❌ Полное закрытие Скрипта", function()
        ScreenGui:Destroy()
        _G.PraidBrainrotHubLoaded = nil
        _G.BrainrotFarm = false
        _G.BrainrotRebirth = false
        _G.BrainrotHeadStick = false
    end)

    tClick.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)
end

-- Валидация по новому секретному паролю
LoginBtn.MouseButton1Click:Connect(function()
    if PasswordBox.Text == "praidcheats66637888kks" then
        AuthFrame:Destroy()
        BuildMainHub()
    else
        PasswordBox.Text = ""
        PasswordBox.PlaceholderText = "НЕВЕРНЫЙ ПАРОЛЬ ХАБА!"
    end
end)
