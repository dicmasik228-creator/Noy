-- ======================================================
-- SAI MOBILE INJECTOR v5.0
-- Только для телефона. Минимум кода, максимум работы.
-- ======================================================

-- Удаляем старый GUI, если есть
pcall(function()
    game:GetService("CoreGui"):FindFirstChild("SAI_Mobile"):Destroy()
end)

-- Ждём загрузки игрока
repeat wait(0.1) until game:GetService("Players").LocalPlayer

local player = game:GetService("Players").LocalPlayer
local mouse = player:GetMouse()
local coreGui = game:GetService("CoreGui")

-- ======================================================
-- ГЛАВНОЕ ОКНО (простое, без лишнего)
-- ======================================================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SAI_Mobile"
screenGui.Parent = coreGui
screenGui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Parent = screenGui
frame.Size = UDim2.new(0.9, 0, 0.7, 0)
frame.Position = UDim2.new(0.05, 0, 0.15, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
frame.BackgroundTransparency = 0.05
frame.BorderColor3 = Color3.fromRGB(0, 150, 255)
frame.BorderSizePixel = 3
frame.Active = true

-- Заголовок
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
title.Text = "SAI INJECTOR (МОБ.)"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold

-- Кнопка закрытия (крестик)
local closeBtn = Instance.new("TextButton")
closeBtn.Parent = title
closeBtn.Size = UDim2.new(0, 50, 1, 0)
closeBtn.Position = UDim2.new(1, -50, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 24
closeBtn.Font = Enum.Font.GothamBold
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- ======================================================
-- ПОЛЕ ДЛЯ СКРИПТА
-- ======================================================
local textBox = Instance.new("TextBox")
textBox.Parent = frame
textBox.Size = UDim2.new(0.95, 0, 0.5, 0)
textBox.Position = UDim2.new(0.025, 0, 0.12, 0)
textBox.BackgroundColor3 = Color3.fromRGB(5, 5, 20)
textBox.BorderColor3 = Color3.fromRGB(50, 50, 150)
textBox.BorderSizePixel = 2
textBox.TextColor3 = Color3.fromRGB(200, 200, 255)
textBox.TextSize = 18
textBox.Font = Enum.Font.SourceSans
textBox.Text = "-- Вставь сюда свой скрипт"
textBox.TextWrapped = true
textBox.TextXAlignment = Enum.TextXAlignment.Left
textBox.TextYAlignment = Enum.TextYAlignment.Top
textBox.ClearTextOnFocus = true
textBox.MultiLine = true

-- ======================================================
-- КНОПКИ (крупные, для пальцев)
-- ======================================================

-- Кнопка "Выполнить"
local execBtn = Instance.new("TextButton")
execBtn.Parent = frame
execBtn.Size = UDim2.new(0.45, 0, 0.12, 0)
execBtn.Position = UDim2.new(0.025, 0, 0.67, 0)
execBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 60)
execBtn.BorderColor3 = Color3.fromRGB(0, 255, 100)
execBtn.BorderSizePixel = 2
execBtn.Text = "▶ ВЫПОЛНИТЬ"
execBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
execBtn.TextSize = 20
execBtn.Font = Enum.Font.GothamBold

-- Кнопка "Очистить"
local clearBtn = Instance.new("TextButton")
clearBtn.Parent = frame
clearBtn.Size = UDim2.new(0.2, 0, 0.12, 0)
clearBtn.Position = UDim2.new(0.5, 0, 0.67, 0)
clearBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
clearBtn.BorderColor3 = Color3.fromRGB(255, 80, 80)
clearBtn.BorderSizePixel = 2
clearBtn.Text = "ОЧИСТИТЬ"
clearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
clearBtn.TextSize = 18
clearBtn.Font = Enum.Font.GothamBold

-- Кнопка "Вставить" (если поддерживается)
local pasteBtn = Instance.new("TextButton")
pasteBtn.Parent = frame
pasteBtn.Size = UDim2.new(0.25, 0, 0.12, 0)
pasteBtn.Position = UDim2.new(0.72, 0, 0.67, 0)
pasteBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 220)
pasteBtn.BorderColor3 = Color3.fromRGB(100, 180, 255)
pasteBtn.BorderSizePixel = 2
pasteBtn.Text = "ВСТАВИТЬ"
pasteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
pasteBtn.TextSize = 18
pasteBtn.Font = Enum.Font.GothamBold

-- Кнопка "Скрыть/Показать"
local hideBtn = Instance.new("TextButton")
hideBtn.Parent = frame
hideBtn.Size = UDim2.new(0.3, 0, 0.1, 0)
hideBtn.Position = UDim2.new(0.35, 0, 0.85, 0)
hideBtn.BackgroundColor3 = Color3.fromRGB(200, 160, 0)
hideBtn.BorderColor3 = Color3.fromRGB(255, 200, 50)
hideBtn.BorderSizePixel = 2
hideBtn.Text = "СВЕРНУТЬ"
hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
hideBtn.TextSize = 20
hideBtn.Font = Enum.Font.GothamBold

-- ======================================================
-- ЛОГ (вывод результатов)
-- ======================================================
local logBox = Instance.new("TextBox")
logBox.Parent = frame
logBox.Size = UDim2.new(0.95, 0, 0.18, 0)
logBox.Position = UDim2.new(0.025, 0, 0.82, 0)
logBox.BackgroundColor3 = Color3.fromRGB(5, 5, 15)
logBox.BorderColor3 = Color3.fromRGB(30, 30, 80)
logBox.BorderSizePixel = 1
logBox.TextColor3 = Color3.fromRGB(0, 255, 0)
logBox.TextSize = 14
logBox.Font = Enum.Font.SourceSans
logBox.Text = "[SAI] Готов. Вставь скрипт и нажми ВЫПОЛНИТЬ."
logBox.TextWrapped = true
logBox.TextXAlignment = Enum.TextXAlignment.Left
logBox.TextYAlignment = Enum.TextYAlignment.Top
logBox.ReadOnly = true
logBox.ClearTextOnFocus = false

-- ======================================================
-- ЛОГИКА РАБОТЫ
-- ======================================================

-- Функция добавления в лог
local function addLog(msg)
    logBox.Text = logBox.Text .. "\n" .. msg
    -- Оставляем только последние 20 строк
    local lines = {}
    for line in string.gmatch(logBox.Text, "[^\n]+") do
        table.insert(lines, line)
    end
    if #lines > 20 then
        table.remove(lines, 1)
        logBox.Text = table.concat(lines, "\n")
    end
end

-- Выполнение скрипта
execBtn.MouseButton1Click:Connect(function()
    local code = textBox.Text
    if code == "" or code == "-- Вставь сюда свой скрипт" then
        addLog("[ОШИБКА] Скрипт пустой!")
        return
    end
    
    addLog("[SAI] Выполняю...")
    
    local success, err = pcall(function()
        local func, compileErr = loadstring(code)
        if not func then
            addLog("[ОШИБКА] " .. tostring(compileErr))
            return
        end
        func()
        addLog("[SAI] ✅ Скрипт выполнен!")
    end)
    
    if not success then
        addLog("[ОШИБКА] " .. tostring(err))
    end
end)

-- Очистка
clearBtn.MouseButton1Click:Connect(function()
    textBox.Text = ""
    addLog("[SAI] Поле очищено")
end)

-- Вставка из буфера (если доступно)
pasteBtn.MouseButton1Click:Connect(function()
    local success, data = pcall(function()
        if getclipboard then
            return getclipboard()
        end
    end)
    if success and data and data ~= "" then
        textBox.Text = data
        addLog("[SAI] ✅ Вставлено (" .. #data .. " симв.)")
    else
        addLog("[SAI] ⚠️ Вставка недоступна")
    end
end)

-- Скрыть/Показать
local hidden = false
hideBtn.MouseButton1Click:Connect(function()
    hidden = not hidden
    frame.Visible = not hidden
    hideBtn.Text = hidden and "ПОКАЗАТЬ" or "СВЕРНУТЬ"
    if not hidden then
        addLog("[SAI] Меню показано")
    end
end)

-- ======================================================
-- ПРИВЕТСТВИЕ
-- ======================================================
print("[SAI] Mobile Injector v5.0 загружен!")
addLog("[SAI] ====================================")
addLog("[SAI] ✅ МОБИЛЬНЫЙ ИНЖЕКТОР ЗАГРУЖЕН")
addLog("[SAI] ▶ Вставь скрипт в поле")
addLog("[SAI] ▶ Нажми 'ВЫПОЛНИТЬ' для запуска")
addLog("[SAI] ▶ Кнопка 'СВЕРНУТЬ' - скрыть меню")
addLog("[SAI] ====================================")
