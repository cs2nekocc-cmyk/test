-- Darkside UI
-- Вкладки: Farm / Misc / Settings. Поддержка ПК + мобильных устройств.

if game.PlaceId ~= 85920622393590 then
    return warn("[Darkside] Wrong place: " .. tostring(game.PlaceId))
end

local genv = getgenv()
if genv.DarksideUI then
    pcall(function() genv.DarksideUI.Gui:Destroy() end)
    genv.DarksideUI = nil
end
-- убираем осиротевший GUI от неудачного инжекта (когда genv уже сброшен)
pcall(function()
    local oldGui = game:GetService("CoreGui"):FindFirstChild("DarksideUI")
    if oldGui then oldGui:Destroy() end
end)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local player = Players.LocalPlayer

local WIN_W, BAR_H, TAB_H, FOOTER_H = 360, 48, 34, 22
local MAX_CONTENT_H = 420
local ACCENT = Color3.fromRGB(130, 100, 255)

local LANG = "en"
local STR = {
    en = {
        autofarm = "Auto Farm",
        autofarm_desc = "Collects nearest targets",
        autocollect = "Auto Collect",
        autocollect_desc = "Collects orbs and lootbags to you",
        autoindex = "Auto Pet Index",
        autoindex_desc = "Auto-farms pet collection across worlds",
        speed = "Speed",
        speed_desc = "Movement speed boost",
        menu_btn = "Menu Toggle Button",
        menu_btn_desc = "Floating button to show/hide menu",
        antiafk = "Anti-AFK",
        antiafk_desc = "Jumps every 10 minutes",
        uiscale = "UI Scale",
        uiscale_desc = "Adjust menu size for your screen",
        tab_farm = "Farm",
        tab_misc = "Misc",
        tab_settings = "Settings",
        status = "Status",
        target = "Target: ",
        max_rarity = "Max rarity:",
        lock_warn = "⚠ Lock important pets (to avoid accidental delete)",
        lang = "Language",
        lang_desc = "Switch interface language",
        warn_title = "Auto Pet Index - Warning",
        warn_text = "Auto Pet Index may delete duplicate pets to free inventory space.\nLock any pets you do not want the script to delete.",
        cancel = "Cancel",
        start = "Start",
        status_ready = "Ready",
        lib_unavailable = "Library not available",
        no_targets = "No targets",
        farm_status = "Farm: %s [%s]",
        starting = "Starting...",
        autofarm_off = "Auto Farm: off",
        collect_drops = "Collecting drops...",
        drops_plus = "Drops: +%d",
        collect_off = "Collect: off",
        index_scanning = "Index: scanning...",
        inventory_cleaning = "Inventory: cleaning %d...",
        idx_scan_map = "Index: scanning map...",
        idx_scan_eggs = "Index: scanning eggs...",
        idx_scan_pets = "Index: scanning pets...",
        world_loading = "World: loading %s...",
        world_loaded = "World: %s loaded",
        rainbow_farming = "Rainbow: %s %d/%d (farming gold)",
        idx_prefix = "Index: %s",
        rainbow_progress = "Rainbow: %s %d/%d",
        inv_full = "Inventory full - cleaning...",
        inv_fail = "Inventory full (cleanup failed: %s)",
        rainbow_no_currency = "Rainbow: no currency/access to %s",
        idx_lib_missing = "Index: Library not loaded",
        idx_scan_error = "Index: scan error (see F9 console)",
        idx_no_save = "Index: no save data",
        idx_all_switch = "Index: all collected here - switching world...",
        idx_nomoney_switch = "Index: no affordable eggs here - switching world...",
        idx_locked_switch = "Index: required eggs locked - switching world...",
        idx_noegg_switch = "Index: no suitable egg here - switching world...",
        idx_reason_switch = "Index: %s - switching world...",
        idx_noworld = "Index: no reachable world - waiting...",
        rainbow_tp_machine = "Rainbow: teleporting to machine...",
        rainbow_prefix = "Rainbow: %s",
        rainbow_crafting = "Rainbow: crafting %s...",
        rainbow_got = "Rainbow: got %s \xe2\x9c\x93",
        rainbow_err = "Rainbow: error (%s)",
        rainbow_no_world = "Rainbow: cannot reach machine world (%s)",
        rainbow_not_enough = "Rainbow: not enough golden copies in this world",
        idx_teleport = "Index: teleport -> %s",
        idx_hatching = "Index: hatching %s <- %s",
        idx_got = "Index: got %s \xe2\x9c\x93",
        idx_hatching_attempt = "Index: hatching %s (%d)",
        idx_nocurrency = "Index: no access/currency for %s",
        idx_starting = "Index: starting...",
        idx_off = "Index: off",
        speed_value = "Speed: %d",
        type_all = "All",
        type_coins = "Coins",
        type_diamonds = "Diamonds",
        type_crates = "Crates",
        type_chests = "Chests",
        type_safes = "Safes",
        type_presents = "Presents",
    },
    ru = {
        autofarm = "Автофарм",
        autofarm_desc = "Собирает ближайшие цели",
        autocollect = "Автосбор",
        autocollect_desc = "Подтягивает орбы и лутбэги к вам",
        autoindex = "Авто Пет Коллекция",
        autoindex_desc = "Авто-фарм коллекции питомцев по мирам",
        speed = "Скорость",
        speed_desc = "Ускорение передвижения",
        menu_btn = "Кнопка меню",
        menu_btn_desc = "Плавающая кнопка показать/скрыть меню",
        antiafk = "Анти-АФК",
        antiafk_desc = "Прыжок каждые 10 минут",
        uiscale = "Масштаб UI",
        uiscale_desc = "Размер меню под экран",
        tab_farm = "Фарм",
        tab_misc = "Разное",
        tab_settings = "Настройки",
        status = "Статус",
        target = "Цель: ",
        max_rarity = "Макс. редкость:",
        lock_warn = "⚠ Залочь важных петов (чтобы не удалить случайно)",
        lang = "Язык",
        lang_desc = "Переключение языка интерфейса",
        warn_title = "Авто Пет Коллекция - Предупреждение",
        warn_text = "Авто Пет Коллекция может удалять дубликаты питомцев, чтобы освободить место в инвентаре.\nЗалочь питомцев, которых не хочешь потерять.",
        cancel = "Отмена",
        start = "Начать",
        status_ready = "Готово",
        lib_unavailable = "Библиотека недоступна",
        no_targets = "Нет целей",
        farm_status = "Фарм: %s [%s]",
        starting = "Запуск...",
        autofarm_off = "Автофарм: выкл",
        collect_drops = "Сбор дропа...",
        drops_plus = "Дроп: +%d",
        collect_off = "Сбор: выкл",
        index_scanning = "Индекс: скан...",
        inventory_cleaning = "Инвентарь: очистка %d...",
        idx_scan_map = "Индекс: скан карты...",
        idx_scan_eggs = "Индекс: скан яиц...",
        idx_scan_pets = "Индекс: скан питомцев...",
        world_loading = "Мир: загрузка %s...",
        world_loaded = "Мир: %s загружен",
        rainbow_farming = "Радуга: %s %d/%d (фарм золота)",
        idx_prefix = "Индекс: %s",
        rainbow_progress = "Радуга: %s %d/%d",
        inv_full = "Инвентарь полный — очистка...",
        inv_fail = "Инвентарь полный (очистка не удалась: %s)",
        rainbow_no_currency = "Радуга: нет валюты/доступа к %s",
        idx_lib_missing = "Индекс: библиотека не загружена",
        idx_scan_error = "Индекс: ошибка скана (см. консоль F9)",
        idx_no_save = "Индекс: нет данных сохранения",
        idx_all_switch = "Индекс: всё собрано здесь — смена мира...",
        idx_nomoney_switch = "Индекс: нет доступных яиц — смена мира...",
        idx_locked_switch = "Индекс: нужные яйца закрыты — смена мира...",
        idx_noegg_switch = "Индекс: нет подходящего яйца — смена мира...",
        idx_reason_switch = "Индекс: %s — смена мира...",
        idx_noworld = "Индекс: нет доступного мира — ожидание...",
        rainbow_tp_machine = "Радуга: телепорт к машине...",
        rainbow_prefix = "Радуга: %s",
        rainbow_crafting = "Радуга: крафт %s...",
        rainbow_got = "Радуга: получен %s \xe2\x9c\x93",
        rainbow_err = "Радуга: ошибка (%s)",
        rainbow_no_world = "Радуга: нет доступа к миру с машиной (%s)",
        rainbow_not_enough = "Радуга: мало золотых копий в этом мире",
        idx_teleport = "Индекс: телепорт -> %s",
        idx_hatching = "Индекс: выбиваю %s <- %s",
        idx_got = "Индекс: получен %s \xe2\x9c\x93",
        idx_hatching_attempt = "Индекс: выбиваю %s (%d)",
        idx_nocurrency = "Индекс: нет доступа/валюты для %s",
        idx_starting = "Индекс: запуск...",
        idx_off = "Индекс: выкл",
        speed_value = "Скорость: %d",
        type_all = "Все",
        type_coins = "Монеты",
        type_diamonds = "Алмазы",
        type_crates = "Ящики",
        type_chests = "Сундуки",
        type_safes = "Сейфы",
        type_presents = "Подарки",
    }
}
local function T(key)
    local t = STR[LANG] or STR.en
    return t[key] or STR.en[key] or key
end

-- Translate with format arguments: ST("key", arg1, arg2)
local function ST(key, ...)
    local s = T(key)
    local args = {...}
    if #args > 0 then
        local ok, res = pcall(string.format, s, table.unpack(args))
        if ok then return res end
    end
    return s
end


local gui = Instance.new("ScreenGui")
gui.Name = "DarksideUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 1000
gui.IgnoreGuiInset = true

local okParent = pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not okParent then gui.Parent = player:WaitForChild("PlayerGui") end

local currentTab = "Farm"
local closeTypePopup = nil
local refreshTypeUI = nil
local collapsed = false
local uiScaleValue = 1

-- ===== main window =====
local main = Instance.new("Frame")
main.Name = "Window"
main.Size = UDim2.new(0, WIN_W, 0, 320)
main.Position = UDim2.new(0.5, -WIN_W / 2, 0.5, -160)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Active = true
main.Parent = gui

local uiScale = Instance.new("UIScale")
uiScale.Scale = uiScaleValue
uiScale.Parent = main

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(90, 78, 135)
stroke.Thickness = 1.2
stroke.Transparency = 0.45

-- ===== title bar =====
local bar = Instance.new("Frame")
bar.Name = "TitleBar"
bar.Size = UDim2.new(1, 0, 0, BAR_H)
bar.BackgroundColor3 = Color3.fromRGB(29, 29, 41)
bar.BorderSizePixel = 0
bar.Parent = main
-- match the window radius so the bar doesn't leave sharp corners inside it
Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 12)

local accent = Instance.new("Frame")
accent.Name = "Accent"
-- inset so it stays inside the rounded corners when the menu is collapsed
accent.Size = UDim2.new(1, -24, 0, 3)
accent.Position = UDim2.new(0, 12, 1, -3)
accent.BackgroundColor3 = ACCENT
accent.BorderSizePixel = 0
accent.Parent = bar
Instance.new("UICorner", accent).CornerRadius = UDim.new(0, 2)

local logo = Instance.new("Frame")
logo.Size = UDim2.new(0, 26, 0, 26)
logo.Position = UDim2.new(0, 11, 0.5, -13)
logo.BackgroundColor3 = Color3.fromRGB(29, 29, 41)
logo.BorderSizePixel = 0
logo.Parent = bar
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 7)
local logoIcon = Instance.new("ImageLabel")
logoIcon.Size = UDim2.new(0.8, 0, 0.8, 0)
logoIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
logoIcon.AnchorPoint = Vector2.new(0.5, 0.5)
logoIcon.BackgroundTransparency = 1
logoIcon.Image = "rbxassetid://103995324275618"
logoIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
logoIcon.ScaleType = Enum.ScaleType.Fit
logoIcon.Parent = logo

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -120, 0, 20)
title.Position = UDim2.new(0, 46, 0, 7)
title.BackgroundTransparency = 1
title.Text = "Darkside"
title.TextColor3 = Color3.fromRGB(242, 240, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = bar

local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(1, -120, 0, 16)
subtitle.Position = UDim2.new(0, 46, 0, 26)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Pet Simulator"
subtitle.TextColor3 = Color3.fromRGB(145, 143, 170)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = bar

local function makeTopButton(text, xOffset)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 28, 0, 28)
    b.Position = UDim2.new(1, xOffset, 0.5, -14)
    b.BackgroundColor3 = Color3.fromRGB(45, 45, 62)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(205, 203, 225)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 16
    b.AutoButtonColor = false
    b.Parent = bar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local closeBtn = makeTopButton("X", -38)
local minBtn = makeTopButton("-", -72)

-- ===== tabs =====
local tabsBar = Instance.new("Frame")
tabsBar.Name = "Tabs"
tabsBar.Size = UDim2.new(1, -20, 0, TAB_H)
tabsBar.Position = UDim2.new(0, 10, 0, BAR_H + 6)
tabsBar.BackgroundTransparency = 1
tabsBar.Parent = main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 8)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabsBar

local tabButtons = {}
local tabOrder = { Farm = 1, Misc = 2, Settings = 3 }

local function makeTab(name)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Size = UDim2.new(0.333, -6, 1, 0)
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 56)
    b.BorderSizePixel = 0
    b.Text = T("tab_" .. string.lower(name))
    b.TextColor3 = Color3.fromRGB(200, 200, 220)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.AutoButtonColor = false
    b.LayoutOrder = tabOrder[name] or 99
    b.Parent = tabsBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    tabButtons[name] = b
    return b
end

makeTab("Farm")
makeTab("Misc")
makeTab("Settings")

-- ===== content =====
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, 0, 1, -(BAR_H + TAB_H + 18 + FOOTER_H))
content.Position = UDim2.new(0, 0, 0, BAR_H + TAB_H + 14)
content.BackgroundTransparency = 1
content.Parent = main

local scroll = Instance.new("ScrollingFrame")
scroll.Name = "Scroll"
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = ACCENT
scroll.ScrollBarImageTransparency = 0.3
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.Parent = content

local padding = Instance.new("UIPadding")
padding.PaddingLeft = UDim.new(0, 12)
padding.PaddingRight = UDim.new(0, 12)
padding.PaddingTop = UDim.new(0, 2)
padding.PaddingBottom = UDim.new(0, 8)
padding.Parent = scroll

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 10)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = scroll

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "Status"
statusLabel.Size = UDim2.new(1, -24, 0, 18)
statusLabel.Position = UDim2.new(0, 12, 1, -20)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 10
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = main

local lastStatusKey, lastStatusArgs = nil, nil
local function setStatus(key, ...)
    lastStatusKey = key
    lastStatusArgs = {...}
    local ok, txt = pcall(ST, key, table.unpack(lastStatusArgs))
    if ok then pcall(function() statusLabel.Text = txt end) end
end

setStatus("status_ready")

local features = {}
local speedLabel = nil
local uiScaleNameLabel, uiScaleDescLabel = nil, nil
local rowsByTab = { Farm = {}, Misc = {}, Settings = {} }
local order = 0

local function recalcSize()
    local h = 10
    local shown = rowsByTab[currentTab] or {}
    for _, row in ipairs(shown) do
        if row.Visible then h = h + row.Size.Y.Offset + 10 end
    end
    if h < 60 then h = 60 end
    if h > MAX_CONTENT_H then h = MAX_CONTENT_H end
    local total = BAR_H + TAB_H + 18 + FOOTER_H + h
    if collapsed then total = BAR_H end
    main.Size = UDim2.new(0, WIN_W, 0, total)
end

local function applyTab(tab)
    currentTab = tab
    for name, btn in pairs(tabButtons) do
        local active = (name == tab)
        btn.BackgroundColor3 = active and ACCENT or Color3.fromRGB(40, 40, 56)
        btn.TextColor3 = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(200, 200, 220)
    end
    for t, rows in pairs(rowsByTab) do
        for _, row in ipairs(rows) do
            row.Visible = (t == tab)
        end
    end
    if closeTypePopup then closeTypePopup() end
    task.defer(recalcSize)
end

for name, btn in pairs(tabButtons) do
    btn.MouseButton1Click:Connect(function() applyTab(name) end)
end

local function registerFeature(a, b)
    local cfg = (type(a) == "table" and a.Name) and a or b
    if type(cfg) ~= "table" or not cfg.Name then return nil end
    if features[cfg.Name] then return features[cfg.Name] end
    order = order + 1
    local color = cfg.Color or ACCENT
    local tab = cfg.Tab or "Farm"
    local rowHeight = cfg.Height or 66

    local row = Instance.new("Frame")
    row.Name = "Row_" .. cfg.Name
    row.Size = UDim2.new(1, 0, 0, rowHeight)
    row.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Visible = (tab == currentTab)
    row.Parent = scroll
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)

    local rowStroke = Instance.new("UIStroke", row)
    rowStroke.Color = Color3.fromRGB(62, 62, 82)
    rowStroke.Thickness = 1
    rowStroke.Transparency = 0.55

    local mark = Instance.new("Frame")
    mark.Size = UDim2.new(0, 3, 0, 32)
    mark.Position = UDim2.new(0, 0, 0.5, -16)
    mark.BackgroundColor3 = color
    mark.BorderSizePixel = 0
    mark.Parent = row
    Instance.new("UICorner", mark).CornerRadius = UDim.new(0, 2)

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, -100, 0, 20)
    nameLabel.Position = UDim2.new(0, 14, 0, 11)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = cfg.LangKey and T(cfg.LangKey) or cfg.Name
    nameLabel.TextColor3 = Color3.fromRGB(238, 237, 250)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = row

    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1, -100, 0, 16)
    descLabel.Position = UDim2.new(0, 14, 0, 33)
    descLabel.BackgroundTransparency = 1
    descLabel.Text = cfg.DescKey and T(cfg.DescKey) or (cfg.Desc or "")
    descLabel.TextColor3 = Color3.fromRGB(148, 148, 172)
    descLabel.Font = Enum.Font.Gotham
    descLabel.TextSize = 10
    descLabel.TextXAlignment = Enum.TextXAlignment.Left
    descLabel.Parent = row

    local state = false
    local hasToggle = cfg.HasToggle ~= false
    local track, knob
    local function setState(value, silent)
        state = value and true or false
        if track and knob then
            Tween:Create(track, TweenInfo.new(0.2), {BackgroundColor3 = state and color or Color3.fromRGB(55,55,72)}):Play()
            Tween:Create(knob, TweenInfo.new(0.2), {Position = state and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9)}):Play()
        end
        if not silent and cfg.OnToggle then
            pcall(cfg.OnToggle, state)
        end
    end

    if hasToggle then
        track = Instance.new("TextButton")
        track.Size = UDim2.new(0, 44, 0, 24)
        if cfg.ToggleAtTop then
            track.AnchorPoint = Vector2.new(1, 0)
            track.Position = UDim2.new(1, -12, 0, 12)
        else
            track.AnchorPoint = Vector2.new(1, 0.5)
            track.Position = UDim2.new(1, -12, 0.5, 0)
        end
        track.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
        track.BorderSizePixel = 0
        track.Text = ""
        track.AutoButtonColor = false
        track.Parent = row
        Instance.new("UICorner", track).CornerRadius = UDim.new(0, 12)

        knob = Instance.new("Frame")
        knob.Size = UDim2.new(0, 18, 0, 18)
        knob.Position = UDim2.new(0, 3, 0.5, -9)
        knob.BackgroundColor3 = Color3.fromRGB(228, 228, 240)
        knob.BorderSizePixel = 0
        knob.Parent = track
        Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 9)

        track.MouseButton1Click:Connect(function() setState(not state) end)
        track.MouseEnter:Connect(function() Tween:Create(row,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(39,39,53)}):Play() end)
        track.MouseLeave:Connect(function() Tween:Create(row,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(32,32,44)}):Play() end)
    end

    rowsByTab[tab] = rowsByTab[tab] or {}
    table.insert(rowsByTab[tab], row)

    local obj = {Row=row, SetState=setState, IsEnabled=function() return state end, Config=cfg, Tab=tab, NameLabel=nameLabel, DescLabel=descLabel}
    features[cfg.Name] = obj
    recalcSize()
    return obj
end

-- ===== Target selector (Farm, multiselect) =====
local TYPES = {
    {id="All",      key="type_all"},
    {id="Coins",    key="type_coins"},
    {id="Diamonds", key="type_diamonds"},
    {id="Crates",   key="type_crates"},
    {id="Chests",   key="type_chests"},
    {id="Safes",    key="type_safes"},
    {id="Presents", key="type_presents"},
}
local function typeLabel(t) return T(t.key) end

local selectedTypes = { All = true }
local function isAllSelected()
    return selectedTypes["All"] == true
end
local function getSelectedTypeIds()
    local out = {}
    for _, t in ipairs(TYPES) do
        if t.id ~= "All" and selectedTypes[t.id] then
            table.insert(out, t.id)
        end
    end
    return out
end
local function isTypeSelected(id)
    if id == "All" then return isAllSelected() end
    return (not isAllSelected()) and selectedTypes[id] == true
end
local function selectedTypesSummary()
    if isAllSelected() then return T("type_all") end
    local names = {}
    for _, t in ipairs(TYPES) do
        if t.id ~= "All" and selectedTypes[t.id] then
            table.insert(names, typeLabel(t))
        end
    end
    if #names == 0 then return T("type_all") end
    if #names <= 2 then return table.concat(names, ", ") end
    return tostring(#names) .. " / " .. tostring(#TYPES - 1)
end

local targetRow = Instance.new("Frame")
targetRow.Name = "TargetRow"
targetRow.Size = UDim2.new(1, 0, 0, 52)
targetRow.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
targetRow.BorderSizePixel = 0
targetRow.LayoutOrder = 2
targetRow.Parent = scroll
Instance.new("UICorner", targetRow).CornerRadius = UDim.new(0, 10)
local trStroke = Instance.new("UIStroke", targetRow)
trStroke.Color = Color3.fromRGB(62, 62, 82)
trStroke.Thickness = 1
trStroke.Transparency = 0.55

local targetLabel = Instance.new("TextLabel")
targetLabel.Size = UDim2.new(0, 70, 0, 20)
targetLabel.Position = UDim2.new(0, 12, 0, 16)
targetLabel.BackgroundTransparency = 1
targetLabel.Text = T("target")
targetLabel.TextColor3 = Color3.fromRGB(238, 237, 250)
targetLabel.Font = Enum.Font.GothamBold
targetLabel.TextSize = 12
targetLabel.TextXAlignment = Enum.TextXAlignment.Left
targetLabel.Parent = targetRow

local typeBtn = Instance.new("TextButton")
typeBtn.Size = UDim2.new(1, -96, 0, 30)
typeBtn.Position = UDim2.new(0, 84, 0.5, -15)
typeBtn.BackgroundColor3 = ACCENT
typeBtn.BorderSizePixel = 0
typeBtn.Text = T("type_all")
typeBtn.TextColor3 = Color3.fromRGB(255,255,255)
typeBtn.Font = Enum.Font.GothamBold
typeBtn.TextSize = 12
typeBtn.AutoButtonColor = false
typeBtn.ClipsDescendants = true
typeBtn.Parent = targetRow
Instance.new("UICorner", typeBtn).CornerRadius = UDim.new(0, 8)

local typeBackdrop = Instance.new("TextButton")
typeBackdrop.Name = "TypeBackdrop"
typeBackdrop.Size = UDim2.new(1, 0, 1, 0)
typeBackdrop.Position = UDim2.new(0, 0, 0, 0)
typeBackdrop.BackgroundTransparency = 1
typeBackdrop.Text = ""
typeBackdrop.AutoButtonColor = false
typeBackdrop.Visible = false
typeBackdrop.ZIndex = 39
typeBackdrop.Parent = gui

local typePopup = Instance.new("Frame")
typePopup.Name = "TypePopup"
typePopup.Visible = false
typePopup.Active = true
typePopup.BackgroundColor3 = Color3.fromRGB(28, 28, 40)
typePopup.BorderSizePixel = 0
typePopup.ZIndex = 40
typePopup.Parent = gui
Instance.new("UICorner", typePopup).CornerRadius = UDim.new(0, 10)
local typePopupStroke = Instance.new("UIStroke", typePopup)
typePopupStroke.Color = Color3.fromRGB(90, 78, 135)
typePopupStroke.Thickness = 1
typePopupStroke.Transparency = 0.35

local typePopupList = Instance.new("UIListLayout")
typePopupList.Padding = UDim.new(0, 4)
typePopupList.SortOrder = Enum.SortOrder.LayoutOrder
typePopupList.Parent = typePopup
local typePopupPad = Instance.new("UIPadding")
typePopupPad.PaddingTop = UDim.new(0, 6)
typePopupPad.PaddingBottom = UDim.new(0, 6)
typePopupPad.PaddingLeft = UDim.new(0, 6)
typePopupPad.PaddingRight = UDim.new(0, 6)
typePopupPad.Parent = typePopup

local typeOptionButtons = {}

refreshTypeUI = function()
    typeBtn.Text = selectedTypesSummary()
    for _, t in ipairs(TYPES) do
        local opt = typeOptionButtons[t.id]
        if opt then
            local on = isTypeSelected(t.id)
            opt.Button.BackgroundColor3 = on and Color3.fromRGB(95, 78, 170) or Color3.fromRGB(44, 44, 60)
            opt.Check.Text = on and "✓" or ""
            opt.Label.Text = typeLabel(t)
            opt.Label.TextColor3 = on and Color3.fromRGB(255,255,255) or Color3.fromRGB(200,200,220)
        end
    end
end

closeTypePopup = function()
    typePopup.Visible = false
    typeBackdrop.Visible = false
end
local function openTypePopup()
    local absRow = targetRow.AbsolutePosition
    local absMain = main.AbsolutePosition
    local w = main.AbsoluteSize.X - 24
    if w < 120 then w = 180 end
    local h = (#TYPES * 30) + ((#TYPES - 1) * 4) + 12
    local x = absMain.X + 12
    local y = absRow.Y + targetRow.AbsoluteSize.Y + 6
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    if y + h > vp.Y - 8 then
        y = absRow.Y - h - 6
    end
    if y < 8 then y = 8 end
    typePopup.Position = UDim2.new(0, x, 0, y)
    typePopup.Size = UDim2.new(0, w, 0, h)
    typePopup.Visible = true
    typeBackdrop.Visible = true
    refreshTypeUI()
end

local function setTargetTypeSelection(id)
    if type(id) ~= "string" then return end
    if id == "All" then
        table.clear(selectedTypes)
        selectedTypes.All = true
    else
        if isAllSelected() then
            table.clear(selectedTypes)
        end
        if selectedTypes[id] then
            selectedTypes[id] = nil
        else
            selectedTypes[id] = true
        end
        local hasAny = false
        for _, t in ipairs(TYPES) do
            if t.id ~= "All" and selectedTypes[t.id] then hasAny = true break end
        end
        if not hasAny then
            table.clear(selectedTypes)
            selectedTypes.All = true
        end
    end
    currentCoinInstance = nil
    currentCoinId = nil
    refreshTypeUI()
end

for i, t in ipairs(TYPES) do
    local b = Instance.new("TextButton")
    b.Name = "Opt_" .. t.id
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = Color3.fromRGB(44, 44, 60)
    b.BorderSizePixel = 0
    b.Text = ""
    b.AutoButtonColor = false
    b.LayoutOrder = i
    b.ZIndex = 41
    b.Parent = typePopup
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)

    local check = Instance.new("TextLabel")
    check.Size = UDim2.new(0, 20, 0, 20)
    check.Position = UDim2.new(0, 8, 0.5, -10)
    check.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    check.BorderSizePixel = 0
    check.Text = ""
    check.TextColor3 = Color3.fromRGB(170, 255, 190)
    check.Font = Enum.Font.GothamBold
    check.TextSize = 13
    check.ZIndex = 42
    check.Parent = b
    Instance.new("UICorner", check).CornerRadius = UDim.new(0, 5)
    local checkStroke = Instance.new("UIStroke", check)
    checkStroke.Color = Color3.fromRGB(90, 90, 120)
    checkStroke.Thickness = 1
    checkStroke.Transparency = 0.4

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -44, 1, 0)
    lbl.Position = UDim2.new(0, 36, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = typeLabel(t)
    lbl.TextColor3 = Color3.fromRGB(220, 220, 235)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 42
    lbl.Parent = b

    typeOptionButtons[t.id] = {Button = b, Check = check, Label = lbl}
    b.MouseButton1Click:Connect(function()
        setTargetTypeSelection(t.id)
    end)
end

typeBtn.MouseButton1Click:Connect(function()
    if typePopup.Visible then closeTypePopup() else openTypePopup() end
end)
typeBackdrop.MouseButton1Click:Connect(function()
    closeTypePopup()
end)

local function setTargetType(a, b)
    -- backward compat: setTargetType("Coins") selects that type only
    local t = (type(a) == "string") and a or b
    if type(t) ~= "string" then return end
    table.clear(selectedTypes)
    selectedTypes[t] = true
    if t ~= "All" then selectedTypes["All"] = nil end
    currentCoinInstance = nil
    currentCoinId = nil
    refreshTypeUI()
end

refreshTypeUI()
table.insert(rowsByTab.Farm, targetRow)

-- ===== AutoFarm logic (Network: Join Coin + Farm Coin, хук античита) =====
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local autofarmRunning = false
local autofarmThread = nil

-- ===== Framework / Library =====
-- ВАЖНО: на некоторых экзекуторах require(Framework.Library) может зависнуть навсегда.
-- Грузим в отдельном потоке с таймаутом, чтобы UI всегда доходил до регистрации фич.
local Library = nil
local libraryReady = false
local libLoadDone = false
task.spawn(function()
    pcall(function()
        local framework = ReplicatedStorage:FindFirstChild("Framework") or ReplicatedStorage:WaitForChild("Framework", 5)
        if not framework then return end
        local libModule = framework:FindFirstChild("Library") or framework:WaitForChild("Library", 5)
        if not libModule then return end
        Library = require(libModule)
        libraryReady = Library ~= nil
    end)
    libLoadDone = true
end)
local libWaitStart = os.clock()
while not libLoadDone and os.clock() - libWaitStart < 3 do
    task.wait(0.05)
end

if libraryReady then
    local waitLimit = os.clock() + 10
    while not Library.Loaded and os.clock() < waitLimit do
        RunService.Heartbeat:Wait()
    end
    -- Обход античита: первая upvalue Network.Invoke — проверка callerScript/getgenv.
    pcall(function()
        local checkFn = debug.getupvalue(Library.Network.Invoke, 1)
        if type(checkFn) == "function" then
            hookfunction(checkFn, function(...) return true end)
        end
    end)
else
    warn("[Darkside] Framework.Library unavailable - network autofarm will not run on this executor")
end

local function isBreakable(inst)
    if not inst:IsA("Folder") then return false end
    local id = inst:GetAttribute("ID")
    if id == nil then return false end
    if not inst:FindFirstChild("POS") then return false end
    local health = inst:GetAttribute("Health")
    if health ~= nil and health <= 0 then return false end
    return true
end

local function getTargetCategory(inst)
    local n = tostring(inst:GetAttribute("Name") or inst.Name):lower()
    if n:find("diamond", 1, true) then return "Diamonds" end
    if n:find("present", 1, true) then return "Presents" end
    if n:find("safe", 1, true) or n:find("vault", 1, true) then return "Safes" end
    if n:find("chest", 1, true) then return "Chests" end
    if n:find("crate", 1, true) or n:find("box", 1, true) then return "Crates" end
    return "Coins"
end

local function getPlayerArea()
    local char = player.Character
    local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
    if not root then return nil end
    local THINGS = workspace:FindFirstChild("__THINGS")
    local coins = THINGS and THINGS:FindFirstChild("Coins")
    if not coins then return nil end
    local bestArea, bestD = nil, math.huge
    for _, t in ipairs(coins:GetChildren()) do
        local pos = t:FindFirstChild("POS")
        local area = t:GetAttribute("Area")
        if pos and area then
            local d = (pos.Position - root.Position).Magnitude
            if d < bestD then
                bestD = d
                bestArea = area
            end
        end
    end
    return bestArea
end

local function isAreaUnlocked(areaName)
    if not areaName or areaName == "" then return true end
    if not libraryReady or not Library then return true end
    local ok, res = pcall(function()
        if Library.AreaCmds and type(Library.AreaCmds.IsUnlocked) == "function" then
            return Library.AreaCmds.IsUnlocked(areaName)
        end
        if Library.AreaCmds and type(Library.AreaCmds.GetUnlockedAreas) == "function" then
            local unlocked = Library.AreaCmds.GetUnlockedAreas()
            if type(unlocked) == "table" then
                for k, v in pairs(unlocked) do
                    if tostring(k) == tostring(areaName) then return v == true end
                    if tostring(v) == tostring(areaName) then return true end
                end
                return false
            end
        end
        local save = Library.Save and Library.Save.Get and Library.Save.Get()
        if type(save) == "table" then
            local areas = save.AreasUnlocked or save.UnlockedAreas or save.Areas
            if type(areas) == "table" then
                if areas[areaName] ~= nil then return areas[areaName] == true end
                local foundAny = false
                for k, v in pairs(areas) do
                    foundAny = true
                    if tostring(k) == tostring(areaName) then return v == true end
                    if tostring(v) == tostring(areaName) then return true end
                end
                -- if it's a non-empty list/map and area not present, treat as locked
                if foundAny then return false end
            end
        end
        return nil
    end)
    if ok and res == true then return true end
    if ok and res == false then return false end
    return true -- unknown structure => don't block
end

local function collectTargets(preferredArea)
    local listOut = {}
    local THINGS = workspace:FindFirstChild("__THINGS")
    if not THINGS then return listOut end
    local containers = { "Coins", "Lootbags" }

    for _, name in ipairs(containers) do
        local folder = THINGS:FindFirstChild(name)
        if folder then
            for _, t in ipairs(folder:GetChildren()) do
                if isBreakable(t) then
                    local cat = getTargetCategory(t)
                    local okType = isAllSelected() or (selectedTypes[cat] == true)
                    if okType then
                        local area = t:GetAttribute("Area")
                        local unlocked = isAreaUnlocked(area)
                        if unlocked then
                            if preferredArea then
                                if area == nil or area == preferredArea then
                                    listOut[#listOut+1] = t
                                end
                            else
                                listOut[#listOut+1] = t
                            end
                        end
                    end
                end
            end
        end
    end

    local char = player.Character
    local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
    if root then
        local maxDist, filtered = 2500, {}
        for _, t in ipairs(listOut) do
            local pos = t:FindFirstChild("POS")
            local d = pos and (pos.Position - root.Position).Magnitude or math.huge
            if d <= maxDist then filtered[#filtered+1] = t end
        end
        listOut = filtered
        table.sort(listOut, function(a,b)
            local pa,pb = a:FindFirstChild("POS"), b:FindFirstChild("POS")
            local da = pa and (pa.Position-root.Position).Magnitude or math.huge
            local db = pb and (pb.Position-root.Position).Magnitude or math.huge
            return da < db
        end)
    end
    return listOut
end

local function getVIM()
    local ok, vim = pcall(function() return game:GetService("VirtualInputManager") end)
    if ok then return vim end
    return nil
end

-- ===== Отправка питомцев на цель через Library.Network =====
local function getEquippedPetUIDs()
    local uids = {}
    local ok, equipped = pcall(function()
        return Library.PetCmds.GetEquipped()
    end)
    if ok and type(equipped) == "table" then
        for _, pet in ipairs(equipped) do
            local uid = type(pet) == "table" and (pet.uid or pet.UID) or nil
            if uid then uids[#uids+1] = tostring(uid) end
        end
    end
    if #uids == 0 then
        -- fallback: питомцы игрока из workspace.__THINGS.Pets
        local things = workspace:FindFirstChild("__THINGS")
        local petsFolder = things and things:FindFirstChild("Pets")
        if petsFolder then
            for _, m in ipairs(petsFolder:GetChildren()) do
                local owner = m:GetAttribute("Owner")
                local id = m:GetAttribute("ID")
                if (owner == player.Name or owner == player.UserId) and id then
                    uids[#uids+1] = tostring(id)
                end
            end
        end
    end
    return uids
end

local function sendPetsToCoin(coin)
    local coinId = coin:GetAttribute("ID")
    if not coinId then return false end
    local uids = getEquippedPetUIDs()
    if #uids == 0 then return false end
    local coinIdStr = tostring(coinId)

    local ok, joined = pcall(function()
        return Library.Network.Invoke("Join Coin", coinIdStr, uids)
    end)
    if not ok or type(joined) ~= "table" then
        return false
    end

    for uid, success in pairs(joined) do
        if success == true then
            pcall(function()
                Library.Network.Fire("Farm Coin", coinIdStr, tostring(uid))
            end)
        end
    end
    return true
end

local currentCoinId = nil
local currentCoinInstance = nil
local sending = false

local function coinExists(coinInstance)
    return coinInstance ~= nil and coinInstance.Parent ~= nil and isBreakable(coinInstance)
end

local function autofarmLoop()
    currentCoinId = nil
    currentCoinInstance = nil

    while autofarmRunning do
        if not gui or not gui.Parent then autofarmRunning = false break end

        local okIter, iterErr = pcall(function()
            if not libraryReady or not Library then
                setStatus("lib_unavailable")
                task.wait(1)
                return
            end

            -- Keep locked target until it is actually gone (do not switch mid-farm).
            if currentCoinInstance and not coinExists(currentCoinInstance) then
                currentCoinInstance = nil
                currentCoinId = nil
            end
            -- If player moved to another area, don't keep farming old-area targets.
            if currentCoinInstance then
                local playerAreaNow = getPlayerArea()
                local targetArea = currentCoinInstance:GetAttribute("Area")
                if playerAreaNow and targetArea and targetArea ~= playerAreaNow then
                    currentCoinInstance = nil
                    currentCoinId = nil
                end
            end

            if not currentCoinInstance then
                local playerArea = getPlayerArea()
                if not playerArea then
                    setStatus("no_targets")
                    task.wait(0.25)
                    return
                end
                local targets = collectTargets(playerArea)
                if #targets == 0 then
                    setStatus("no_targets")
                    task.wait(0.25)
                    return
                end
                currentCoinInstance = targets[1]
                currentCoinId = currentCoinInstance:GetAttribute("ID")
            end

            local targetName = tostring(currentCoinInstance:GetAttribute("Name") or currentCoinInstance.Name)
            local areaName = tostring(currentCoinInstance:GetAttribute("Area") or "?")
            setStatus("farm_status", targetName, areaName)

            if not sending then
                sending = true
                local success = false
                local okSend, sendRes = pcall(function()
                    return sendPetsToCoin(currentCoinInstance)
                end)
                success = okSend and sendRes == true
                sending = false
                if not success then
                    -- If target disappeared or join failed, clear and retry next tick.
                    if not coinExists(currentCoinInstance) then
                        currentCoinInstance = nil
                        currentCoinId = nil
                    else
                        -- transient failure; don't hard-stop
                        task.wait(0.2)
                    end
                end
            end

            task.wait(0.8)
        end)

        if not okIter then
            warn("[Darkside] AutoFarm loop error: " .. tostring(iterErr))
            currentCoinInstance = nil
            currentCoinId = nil
            sending = false
            task.wait(0.5)
        end
    end
end

local function startAutofarm()
    if autofarmRunning then
        -- if a stale thread died without cleanup, allow restart
        if not autofarmThread then
            autofarmRunning = false
        else
            return
        end
    end

    local old = autofarmThread
    autofarmThread = nil
    if old then pcall(function() task.cancel(old) end) end

    autofarmRunning = true
    currentCoinId = nil
    currentCoinInstance = nil
    sending = false
    setStatus("starting")

    local thisThread
    thisThread = task.spawn(function()
        local ok, err = pcall(autofarmLoop)
        if not ok then warn("[Darkside] AutoFarm error: " .. tostring(err)) end
        if autofarmThread == thisThread then
            autofarmRunning = false
            autofarmThread = nil
            if statusLabel and statusLabel.Parent then
                setStatus("autofarm_off")
            end
        end
    end)
    autofarmThread = thisThread
end

local function stopAutofarm()
    autofarmRunning = false
    currentCoinId = nil
    currentCoinInstance = nil
    sending = false
    local t = autofarmThread
    autofarmThread = nil
    if t then pcall(function() task.cancel(t) end) end
    if statusLabel and statusLabel.Parent then
        setStatus("autofarm_off")
    end
end

-- ===== AutoCollect Orbs/Lootbags =====
local orbsRunning = false
local orbsThread = nil

local function collectDropsOnce()
    local THINGS = workspace:FindFirstChild("__THINGS")
    local char = player.Character
    local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)
    if not THINGS or not root then return 0 end
    local n = 0
    local function grab(folderName)
        local folder = THINGS:FindFirstChild(folderName)
        if not folder then return end
        for _, item in ipairs(folder:GetChildren()) do
            if item:IsA("BasePart") then
                pcall(function()
                    item.CanCollide = false
                    item.CFrame = root.CFrame
                end)
                n = n + 1
            elseif item:IsA("Model") then
                pcall(function()
                    local part = item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart", true)
                    if part then
                        part.CanCollide = false
                        part.CFrame = root.CFrame
                    end
                end)
                n = n + 1
            end
        end
    end
    grab("Orbs")
    grab("Lootbags")
    return n
end

local function startOrbs()
    if orbsRunning then return end
    orbsRunning = true
    setStatus("collect_drops")
    orbsThread = task.spawn(function()
        while orbsRunning do
            if not gui or not gui.Parent then orbsRunning = false break end
            local n = collectDropsOnce()
            if n > 0 then setStatus("drops_plus", n) end
            task.wait(0.25)
        end
    end)
end

local function stopOrbs()
    orbsRunning = false
    if orbsThread then pcall(function() task.cancel(orbsThread) end) orbsThread = nil end
    if not autofarmRunning then setStatus("collect_off") end
end

-- ===== Auto Pet Index (обычные + золотые яйца) =====
local indexRunning = false
local indexThread = nil
local maxRarityLevel = 4 -- Legendary
local RARITY_NAMES = { "Basic", "Rare", "Epic", "Legendary", "Mythical", "Secret", "Event", "Exclusive" }

local rarityRow = Instance.new("Frame")
rarityRow.Name = "Row_MaxRarity"
rarityRow.Size = UDim2.new(1, 0, 0, 48)
rarityRow.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
rarityRow.BorderSizePixel = 0
rarityRow.LayoutOrder = 90
rarityRow.Parent = scroll
Instance.new("UICorner", rarityRow).CornerRadius = UDim.new(0, 10)
local rrStroke = Instance.new("UIStroke", rarityRow)
rrStroke.Color = Color3.fromRGB(62, 62, 82)
rrStroke.Thickness = 1
rrStroke.Transparency = 0.55

local rarityLabel = Instance.new("TextLabel")
rarityLabel.Size = UDim2.new(1, -170, 1, 0)
rarityLabel.Position = UDim2.new(0, 12, 0, 0)
rarityLabel.BackgroundTransparency = 1
rarityLabel.Text = T("max_rarity")
rarityLabel.TextColor3 = Color3.fromRGB(238, 237, 250)
rarityLabel.Font = Enum.Font.GothamBold
rarityLabel.TextSize = 12
rarityLabel.TextXAlignment = Enum.TextXAlignment.Left
rarityLabel.Parent = rarityRow

local rarityDown = Instance.new("TextButton")
rarityDown.Size = UDim2.new(0, 28, 0, 28)
rarityDown.Position = UDim2.new(1, -150, 0.5, -14)
rarityDown.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
rarityDown.BorderSizePixel = 0
rarityDown.Text = "<"
rarityDown.TextColor3 = Color3.fromRGB(230,230,240)
rarityDown.Font = Enum.Font.GothamBold
rarityDown.TextSize = 14
rarityDown.AutoButtonColor = false
rarityDown.Parent = rarityRow
Instance.new("UICorner", rarityDown).CornerRadius = UDim.new(0, 7)

local rarityValueBtn = Instance.new("TextButton")
rarityValueBtn.Size = UDim2.new(0, 84, 0, 28)
rarityValueBtn.Position = UDim2.new(1, -120, 0.5, -14)
rarityValueBtn.BackgroundColor3 = ACCENT
rarityValueBtn.BorderSizePixel = 0
rarityValueBtn.Text = RARITY_NAMES[maxRarityLevel]
rarityValueBtn.TextColor3 = Color3.fromRGB(255,255,255)
rarityValueBtn.Font = Enum.Font.GothamBold
rarityValueBtn.TextSize = 10
rarityValueBtn.AutoButtonColor = false
rarityValueBtn.Parent = rarityRow
Instance.new("UICorner", rarityValueBtn).CornerRadius = UDim.new(0, 7)

local rarityUp = Instance.new("TextButton")
rarityUp.Size = UDim2.new(0, 28, 0, 28)
rarityUp.Position = UDim2.new(1, -34, 0.5, -14)
rarityUp.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
rarityUp.BorderSizePixel = 0
rarityUp.Text = ">"
rarityUp.TextColor3 = Color3.fromRGB(230,230,240)
rarityUp.Font = Enum.Font.GothamBold
rarityUp.TextSize = 14
rarityUp.AutoButtonColor = false
rarityUp.Parent = rarityRow
Instance.new("UICorner", rarityUp).CornerRadius = UDim.new(0, 7)

local function setMaxRarity(deltaOrValue, absolute)
    if absolute == true and type(deltaOrValue) == "number" then
        maxRarityLevel = math.clamp(math.floor(deltaOrValue), 1, #RARITY_NAMES)
    else
        local delta = tonumber(deltaOrValue) or 0
        maxRarityLevel = math.clamp(maxRarityLevel + delta, 1, #RARITY_NAMES)
    end
    rarityValueBtn.Text = RARITY_NAMES[maxRarityLevel] or "?"
end

rarityDown.MouseButton1Click:Connect(function() setMaxRarity(-1) end)
rarityUp.MouseButton1Click:Connect(function() setMaxRarity(1) end)
rarityValueBtn.MouseButton1Click:Connect(function() setMaxRarity(1) end)
table.insert(rowsByTab.Misc, rarityRow)

local function safeCallT(timeout, fn, ...)
    local args = {...}
    local done, ok, res = false, false, nil
    task.spawn(function()
        local packed = {pcall(fn, table.unpack(args))}
        ok = packed[1]
        res = packed[2]
        done = true
    end)
    local t0 = os.clock()
    while not done and os.clock() - t0 < timeout do
        task.wait(0.05)
    end
    if not done then return false, "timeout" end
    return ok, res
end

local function safeCall(fn, ...)
    return safeCallT(2, fn, ...)
end

local function getSaveTable()
    if not libraryReady or not Library then return nil end
    local ok, save = safeCall(function() return Library.Save.Get() end)
    if ok and type(save) == "table" then return save end
    return nil
end

local function isOwned(save, petId, variant)
    -- 1) Try save table
    if save and type(save.Collection) == "table" then
        local key = tostring(petId) .. "-" .. tostring(variant)
        local v = save.Collection[key]
        if v ~= nil and v ~= false then return true end
    end
    -- 2) Fallback: read from Collection GUI if present
    local pg = player:FindFirstChild("PlayerGui")
    if pg then
        local colGui = pg:FindFirstChild("Collection")
        if colGui then
            local frame = colGui:FindFirstChild("Frame")
            local container = frame and frame:FindFirstChild("Container")
            local holder = container and container:FindFirstChild("Holder")
            if holder then
                for _, child in ipairs(holder:GetChildren()) do
                    if tostring(child:GetAttribute("petId")) == tostring(petId) then
                        local isGolden = child:GetAttribute("isGolden") == true
                        local isRainbow = child:GetAttribute("isRainbow") == true
                        local isDarkMatter = child:GetAttribute("isDarkMatter") == true
                        local vnum = 1
                        if isDarkMatter then vnum = 4
                        elseif isRainbow then vnum = 3
                        elseif isGolden then vnum = 2 end
                        if vnum == variant then
                            local locked = child:FindFirstChild("Locked")
                            if locked and locked:IsA("GuiObject") then
                                return not locked.Visible
                            end
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

local function buildCapsuleMap()
    local map = {}
    local eggsRoot = workspace:FindFirstChild("__MAP")
    eggsRoot = eggsRoot and eggsRoot:FindFirstChild("Eggs")
    if not eggsRoot then return map end
    for _, area in ipairs(eggsRoot:GetChildren()) do
        local folder = area:FindFirstChild("Eggs")
        if folder then
            for _, capsule in ipairs(folder:GetChildren()) do
                local id = capsule:GetAttribute("ID")
                if id then
                    local center = capsule:FindFirstChild("Center")
                    if center and center:IsA("BasePart") then
                        map[tostring(id)] = {
                            model = capsule,
                            center = center,
                            unlocked = capsule:GetAttribute("Unlocked"),
                            canAfford = capsule:GetAttribute("CanAfford"),
                        }
                    end
                end
            end
        end
    end
    return map
end

local function getCurrencyAmount(save, currencyName)
    if not save then return 0 end
    local c = tostring(currencyName or "Coins")
    if c == "Coins" then
        return tonumber(save.Coins) or tonumber(save.coins) or 0
    elseif c == "Diamonds" then
        local d = tonumber(save.Diamonds) or tonumber(save.diamonds) or 0
        if d == 0 and type(save.Currencies) == "table" then
            d = tonumber(save.Currencies.Diamonds) or tonumber(save.Currencies.diamonds) or 0
        end
        return d
    end
    -- event/world currencies are stored directly on the save table (e.g. save["Fantasy Coins"])
    local v = tonumber(save[c]) or tonumber(save[string.lower(c)])
    if v == nil and type(save.Currencies) == "table" then
        v = tonumber(save.Currencies[c])
    end
    if v ~= nil then return v end
    return math.huge -- unknown currency: don't block
end

local function getRoot()
    local char = player.Character
    local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char.PrimaryPart)
    if root and root:IsA("BasePart") then return root end
    return nil
end

local function teleportToEggId(eggId, capsuleMap)
    capsuleMap = capsuleMap or buildCapsuleMap()
    local cap = capsuleMap[tostring(eggId)]
    if not cap or not cap.center or not cap.center.Parent then
        -- refresh once
        capsuleMap = buildCapsuleMap()
        cap = capsuleMap[tostring(eggId)]
    end
    if not cap or not cap.center or not cap.center.Parent then
        return false, "egg not found on map"
    end
    local root = getRoot()
    if not root then return false, "no character" end
    -- Same spot as before (right at the egg), only the height is corrected:
    -- the old +5 put the character in the air and they fell / slid away.
    local p = cap.center.CFrame.Position
    local ok = pcall(function()
        root.CFrame = CFrame.new(p.X, p.Y - 0.3, p.Z)
        root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
    end)
    return ok, ok and "ok" or "tp fail"
end

local TRIPLE_EGG_PASS_FALLBACK_ID = 18674307
local triplePassCache = nil

local function ownsTripleEggPass()
    if triplePassCache ~= nil then return triplePassCache end
    if not libraryReady or not Library then return false end
    local ok, res = pcall(function()
        local gps = Library.Directory and Library.Directory.Gamepasses
        local pass = gps and (gps["Triple Egg Open"] or gps["TripleEggOpen"])
        local id = pass and (pass.ID or pass.OldPassId) or TRIPLE_EGG_PASS_FALLBACK_ID
        if Library.Gamepasses and type(Library.Gamepasses.Owns) == "function" then
            return Library.Gamepasses.Owns(id) == true
        end
        local gpModule = Library.Client and Library.Client.Gamepasses
        if gpModule and type(gpModule.Owns) == "function" then
            return gpModule.Owns(id) == true
        end
        local save = Library.Save and Library.Save.Get and Library.Save.Get()
        if type(save) == "table" and type(save.Gamepasses) == "table" then
            for _, v in pairs(save.Gamepasses) do
                if tostring(v) == tostring(id) then return true end
            end
        end
        return false
    end)
    triplePassCache = (ok and res == true)
    return triplePassCache
end

local function isCurrencyHatchReason(reason)
    local s = string.lower(tostring(reason or ""))
    return s:find("coin") ~= nil
        or s:find("diamond") ~= nil
        or s:find("afford") ~= nil
        or s:find("money") ~= nil
        or s:find("currency") ~= nil
end

-- triple=false => 1 egg; triple=true => 3 eggs at once (requires "Triple Egg Open" gamepass)
local function hatchOnce(eggId, triple)
    if not libraryReady or not Library or not Library.Network then return false, "no network" end
    local ok, success, reason = pcall(function()
        return Library.Network.Invoke("Egg Ticket", eggId, false, triple == true)
    end)
    if not ok then return false, tostring(success) end
    if success then return true, "ok" end
    return false, tostring(reason or "denied")
end

-- Uses 3-at-once when the pass is owned and currency covers 3 eggs;
-- falls back to 1 egg otherwise (or if triple was denied for lack of currency).
local function hatchSmart(eggId)
    if ownsTripleEggPass() then
        local save = getSaveTable()
        local data = Library and Library.Directory and Library.Directory.Eggs and Library.Directory.Eggs[eggId]
        if save and data then
            local isHardcore = Library.Shared and Library.Shared.IsHardcore
            local cost = tonumber(isHardcore and (data.hardcoreCost or data.cost) or data.cost) or 0
            local have = getCurrencyAmount(save, data.currency)
            if cost > 0 and have >= (cost * 3) then
                local ok, reason = hatchOnce(eggId, true)
                if ok then return true, "ok" end
                if not isCurrencyHatchReason(reason) then
                    return false, reason
                end
                -- currency check differed from actual cost (e.g. mastery discount); retry single
            end
        end
    end
    return hatchOnce(eggId, false)
end

local function pickNextMissingFast()
    local save = getSaveTable()
    if not save or type(save.Collection) ~= "table" then return nil, "no save" end
    if not libraryReady or not Library or not Library.Directory then return nil, "no library" end

    setStatus("index_scanning")
    local capsuleMap = buildCapsuleMap()

    local dirEggs = Library.Directory.Eggs
    local dirPets = Library.Directory.Pets
    if type(dirEggs) ~= "table" or type(dirPets) ~= "table" then return nil, "no directory" end

    -- Build usable egg index: for each eggId that is hatchable and on map and unlocked
    local usableEggs = {} -- eggId -> {data=..., cap=..., affordable=...}
    local hasLocked = false
    local hasNoMoney = false
    for eggId, data in pairs(dirEggs) do
        if type(data) == "table" and not data.disabled and data.hatchable ~= false then
            local cap = capsuleMap[tostring(eggId)]
            if cap and cap.center and cap.center.Parent then
                if cap.unlocked == false then
                    hasLocked = true
                else
                    local affordable = false
                    if cap.canAfford == true then
                        affordable = true
                    else
                        local cost = tonumber(data.cost) or 0
                        local have = getCurrencyAmount(save, data.currency)
                        affordable = have >= cost
                    end
                    if affordable then
                        usableEggs[tostring(eggId)] = data
                    else
                        hasNoMoney = true
                    end
                end
            end
        end
    end

    local all = nil
    if Library.Shared and Library.Shared.GetAllCollectablePets then
        local ok, list = pcall(function() return Library.Shared.GetAllCollectablePets() end)
        if ok and type(list) == "table" then all = list end
    end
    if not all then
        all = {}
        for petId, petData in pairs(dirPets) do
            if type(petData) == "table" and not petData.hidden and not petData.isGift then
                all[#all+1] = { petId = petId, isGolden = false }
                all[#all+1] = { petId = petId, isGolden = true }
            end
        end
    end

    local best = nil
    local sawMissingButNoEgg = false
    local totalMissing = 0
    for _, entry in ipairs(all) do
        local isGolden = entry.isGolden == true
        local isRainbow = entry.isRainbow == true
        local isDarkMatter = entry.isDarkMatter == true
        if not isRainbow and not isDarkMatter then
            local variant = isGolden and 2 or 1
            local petId = entry.petId
            if not isOwned(save, petId, variant) then
                local petData = dirPets[petId] or dirPets[tostring(petId)] or dirPets[tonumber(petId)]
                local rarityName = petData and petData.rarity or nil
                local rarityNum = 99
                if rarityName and Library.Shared and Library.Shared.PetRarityNumbers then
                    rarityNum = Library.Shared.PetRarityNumbers[rarityName] or 99
                end
                if rarityNum <= maxRarityLevel then
                    totalMissing = totalMissing + 1
                    -- find best usable egg containing this pet
                    local bestEggId, bestChance = nil, -1
                    for eggId, data in pairs(usableEggs) do
                        local isGoldenEgg = data.isGolden == true
                        if (isGolden and isGoldenEgg) or ((not isGolden) and (not isGoldenEgg)) then
                            local drops = data.drops
                            if type(drops) == "table" then
                                for _, drop in ipairs(drops) do
                                    if tostring(drop[1]) == tostring(petId) then
                                        local chance = tonumber(drop[2]) or 0
                                        if chance > bestChance then
                                            bestChance = chance
                                            bestEggId = eggId
                                        end
                                        break
                                    end
                                end
                            end
                        end
                    end
                    if bestEggId then
                        local cand = {
                            petId = tostring(petId),
                            petName = petData and petData.name or tostring(petId),
                            variant = variant,
                            eggId = tostring(bestEggId),
                            chance = bestChance,
                            rarityNum = rarityNum,
                        }
                        if not best
                            or cand.rarityNum < best.rarityNum
                            or (cand.rarityNum == best.rarityNum and cand.chance > best.chance) then
                            best = cand
                        end
                    else
                        sawMissingButNoEgg = true
                    end
                end
            end
        end
    end

    if best then return best, nil end
    if totalMissing == 0 then return nil, "all done" end
    if hasNoMoney then return nil, "no money" end
    if hasLocked then return nil, "locked" end
    if sawMissingButNoEgg then return nil, "no egg" end
    return nil, "no match"
end

local function indexSetStatus(key, ...)
    setStatus(key, ...)
end

local function buildOwnedSet()
    local ownedSet = {}
    -- Source 1: Collection GUI (safe, no game-module function calls)
    local pg = player:FindFirstChild("PlayerGui")
    local colGui = pg and pg:FindFirstChild("Collection")
    local frame = colGui and colGui:FindFirstChild("Frame")
    local container = frame and frame:FindFirstChild("Container")
    local holder = container and container:FindFirstChild("Holder")
    if holder then
        for _, child in ipairs(holder:GetChildren()) do
            local pid = child:GetAttribute("petId")
            if pid ~= nil then
                local isGolden = child:GetAttribute("isGolden") == true
                local isRainbow = child:GetAttribute("isRainbow") == true
                local isDarkMatter = child:GetAttribute("isDarkMatter") == true
                local vnum = 1
                if isDarkMatter then vnum = 4
                elseif isRainbow then vnum = 3
                elseif isGolden then vnum = 2 end
                local locked = child:FindFirstChild("Locked")
                local isLocked = locked and locked:IsA("GuiObject") and locked.Visible
                if not isLocked then
                    ownedSet[tostring(pid) .. "-" .. tostring(vnum)] = true
                end
            end
        end
    end
    -- Source 2: Save.Get() через изолированный поток (не роняет capability текущего потока)
    if next(ownedSet) == nil then
        local ok, save = safeCall(function() return Library.Save.Get() end)
        if ok and type(save) == "table" and type(save.Collection) == "table" then
            for k, v in pairs(save.Collection) do
                if type(k) == "string" and (v ~= nil and v ~= false) then
                    -- формат "petId-variant"
                    ownedSet[k] = true
                elseif type(v) == "string" then
                    ownedSet[v] = true
                end
            end
        end
    end
    return ownedSet
end

local function getSavePetsSafe()
    local ok, save = safeCall(function() return Library.Save.Get() end)
    if ok and type(save) == "table" and type(save.Pets) == "table" then
        return save.Pets, save
    end
    return nil, nil
end

local function countGoldenOwnedForPet(petId, wantHardcore)
    local pets = getSavePetsSafe()
    if not pets then return 0, {} end
    local out = {}
    for _, p in ipairs(pets) do
        if tostring(p.id) == tostring(petId) and p.g == true and not p.r and not p.dm then
            local isHc = p.hc == true
            if (wantHardcore == nil) or (isHc == wantHardcore) then
                -- не берём залоченных/заёмных
                if not p.l then
                    table.insert(out, p.uid)
                end
            end
        end
    end
    return #out, out
end

local function canUseRainbowMachineNow()
    if not libraryReady or not Library then return false end
    local ok = false
    pcall(function()
        ok = Library.Shared.IsHardcore ~= nil -- просто проверка что Library жива
    end)
    return ok
end

local function findRainbowMachineModel()
    local map = workspace:FindFirstChild("__MAP")
    if not map then return nil end
    local interactive = map:FindFirstChild("Interactive")
    if interactive then
        local m = interactive:FindFirstChild("Rainbow Machine")
        if m then return m end
    end
    for _,d in ipairs(map:GetDescendants()) do
        if d.Name == "Rainbow Machine" and d:IsA("Model") then return d end
    end
    return nil
end

local function teleportToRainbowMachine()
    local m = findRainbowMachineModel()
    if not m then return false, "no Rainbow Machine" end
    local root = getRoot()
    if not root then return false, "no character" end
    local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
    if not part then return false, "no machine part" end
    local ok = pcall(function()
        root.CFrame = part.CFrame + Vector3.new(0, 5, 0)
    end)
    return ok, ok and "ok" or "tp fail"
end

local function isPetEligibleForRainbow(petId)
    -- по GUI: golden only, not rainbow, not dm, not Event, not Exclusive, not premium, not gift, not loaned
    if not libraryReady or not Library or not Library.Directory then return false end
    local petData = Library.Directory.Pets[tostring(petId)] or Library.Directory.Pets[tonumber(petId)] or Library.Directory.Pets[petId]
    if type(petData) ~= "table" then return false end
    if petData.isPremium or petData.isGift then return false end
    local rarity = petData.rarity
    if rarity == "Event" or rarity == "Exclusive" then return false end
    return true, petData
end

local function isInventoryFullReason(reason)
    local s = string.lower(tostring(reason or ""))
    return s:find("inventory", 1, true) ~= nil
        or s:find("full", 1, true) ~= nil
        or s:find("slot", 1, true) ~= nil
        or s:find("space", 1, true) ~= nil
        or s:find("no room", 1, true) ~= nil
end

local function cleanupInventoryForTarget(targetPetId, targetVariant, mode, protectIds)
    -- mode "rainbowFarm": keep ALL golden copies of target pet (needed for rainbow craft), delete other safe normal/golden pets.
    -- mode default: clean duplicates (keep 1) for target + other collected normal/golden duplicates.
    local pets, save = getSavePetsSafe()
    if not pets then return false, "no save" end

    local dirPets = Library.Directory and Library.Directory.Pets
    local targetIdStr = tostring(targetPetId)
    local wantGolden = (tonumber(targetVariant) == 2)
    local ownedSet = buildOwnedSet()
    local rainbowFarm = (mode == "rainbowFarm")
    -- Golden copies of every pet queued for a rainbow craft must survive cleanup.
    local protectedTargets = protectIds or {}

    local function isProtectedPet(p, petData)
        local rarity = petData and petData.rarity
        if p.l or p.sh or p.equipped or p.merchData then return true end
        if p.dm then return true end -- never touch dark matter
        if petData then
            if petData.isPremium or petData.isGift or petData.huge or petData.titanic then return true end
            if rarity == "Event" or rarity == "Exclusive" then return true end
            -- Never delete mythic+ (user rule). Unknown rarities are treated as protected.
            local rarityNum = 99
            if Library and Library.Shared and Library.Shared.PetRarityNumbers and rarity then
                rarityNum = Library.Shared.PetRarityNumbers[rarity] or 99
            else
                local fallback = {Basic=1,Rare=2,Epic=3,Legendary=4,Mythical=5,Secret=6,Event=7,Exclusive=8}
                rarityNum = fallback[tostring(rarity)] or 99
            end
            if rarityNum >= 5 then
                return true
            end
        end
        return false
    end

    local function variantOf(p)
        if p.r == true then return 3 end
        if p.dm == true then return 4 end
        if p.g == true then return 2 end
        return 1
    end

    local targetDeletes = {}
    local otherDeletes = {}
    local keptByKey = {}

    for _, p in ipairs(pets) do
        local petData = dirPets and (dirPets[p.id] or dirPets[tostring(p.id)] or dirPets[tonumber(p.id)])
        if not isProtectedPet(p, petData) then
            local v = variantOf(p)
            if v == 1 or v == 2 or v == 3 then
                local key = tostring(p.id) .. "-" .. tostring(v)
                local isTarget = (tostring(p.id) == targetIdStr and ((wantGolden and v == 2) or ((not wantGolden) and v == 1) or (tonumber(targetVariant) == 3 and v == 3)))
                local isOwnedInCollection = ownedSet[key] == true

                if rainbowFarm then
                    -- Keep golden copies of the current target AND of every other pet
                    -- queued in this rainbow batch, otherwise their 6 copies get deleted.
                    -- Rainbows/normal copies are not needed as craft input.
                    if (isTarget and wantGolden and v == 2) or (v == 2 and protectedTargets[tostring(p.id)]) then
                        -- keep golden copies needed for rainbow craft
                    elseif v == 3 then
                        -- Rainbow: delete old/owned copies to save space, but keep 1 if it's the
                        -- just-obtained result for the current/protected target.
                        local rainbowProtected = (tostring(p.id) == targetIdStr) or (protectedTargets[tostring(p.id)] == true)
                        if isOwnedInCollection then
                            table.insert(otherDeletes, p.uid)
                        elseif rainbowProtected then
                            keptByKey[key] = (keptByKey[key] or 0) + 1
                            if keptByKey[key] > 1 then
                                table.insert(otherDeletes, p.uid)
                            end
                        else
                            table.insert(otherDeletes, p.uid)
                        end
                    else
                        table.insert(otherDeletes, p.uid)
                    end
                else
                    -- no keep-one reservation: delete every safe copy of an already-collected pet
                    local isCurrentPet = (tostring(p.id) == targetIdStr)
                    if isOwnedInCollection then
                        if isTarget or (v == 3 and isCurrentPet) then
                            table.insert(targetDeletes, p.uid)
                        else
                            table.insert(otherDeletes, p.uid)
                        end
                    elseif isTarget or (v == 3 and isCurrentPet) then
                        -- keep one copy of the pet we are currently hatching/crafting (incl. just-crafted rainbow)
                        keptByKey[key] = (keptByKey[key] or 0) + 1
                        if keptByKey[key] > 1 then
                            table.insert(targetDeletes, p.uid)
                        end
                    end
                end
            end
        end
    end

    local toDelete = {}
    for _,uid in ipairs(targetDeletes) do table.insert(toDelete, uid) end
    for _,uid in ipairs(otherDeletes) do table.insert(toDelete, uid) end

    if #toDelete == 0 then return false, "nothing to delete" end

    indexSetStatus("inventory_cleaning", #toDelete)
    local ok, success, msg = safeCall(function()
        return Library.Network.Invoke("Delete Several Pets", toDelete)
    end)
    if not ok then return false, tostring(success) end
    if success then return true, "ok" end
    return false, tostring(msg or "fail")
end

local function tryCraftRainbow(petId, hardcore)
    local count, uids = countGoldenOwnedForPet(petId, hardcore)
    if count < 6 then return false, "need_more", count, uids end
    -- нужно оставить хотя бы 1 питомца вообще (KeepsAPet)
    local pets = getSavePetsSafe()
    local totalPets = pets and #pets or 0
    if totalPets <= 6 then return false, "keep_one", count, uids end

    local use = {}
    for i = 1, 6 do use[#use+1] = uids[i] end

    local ok, success, msg = safeCall(function()
        return Library.Network.Invoke("Use Rainbow Machine", use)
    end)
    if not ok then return false, "invoke_err:" .. tostring(success), count, uids end
    if success then return true, "ok", count, uids end
    return false, tostring(msg or "fail"), count, uids
end

-- Rainbow pets whose craft failed this cycle are skipped until we travel again.
local skipRainbowPets = {}

local function pickRainbowTargets(ownedSet, capsuleMap, usableEggs, dirPets, maxRarityLevelLocal, limit)
    -- After normal+golden are done: find pets without rainbow (variant 3) that have a usable golden egg.
    -- Returns up to `limit` candidates (3 when this world has no rainbow machine, 1 when it does).
    limit = limit or 1
    local candidates = {}
    for petId, petData in pairs(dirPets) do
        if type(petData) == "table" and not petData.hidden and not petData.isGift and not petData.isPremium then
            local rarity = petData.rarity
            if rarity ~= "Event" and rarity ~= "Exclusive" then
                local rarityNum = 99
                if rarity and Library.Shared and type(Library.Shared.PetRarityNumbers) == "table" then
                    rarityNum = Library.Shared.PetRarityNumbers[rarity] or 99
                end
                if rarityNum <= (maxRarityLevelLocal or 999) then
                    local keyR = tostring(petId) .. "-3"
                    if not ownedSet[keyR] and not skipRainbowPets[tostring(petId)] then
                        local bestEggId, bestChance = nil, -1
                        for eggId, entry in pairs(usableEggs) do
                            local eggData = entry.data
                            if eggData and eggData.isGolden == true then
                                local drops = entry.drops
                                if type(drops) == "table" then
                                    for _, drop in ipairs(drops) do
                                        if tostring(drop[1]) == tostring(petId) then
                                            local chance = tonumber(drop[2]) or 0
                                            if chance > bestChance then
                                                bestChance = chance
                                                bestEggId = eggId
                                            end
                                            break
                                        end
                                    end
                                end
                            end
                        end
                        if bestEggId then
                            candidates[#candidates+1] = {
                                kind = "rainbow",
                                petId = tostring(petId),
                                petName = petData.name or tostring(petId),
                                eggId = tostring(bestEggId),
                                chance = bestChance,
                                rarityNum = rarityNum,
                            }
                        end
                    end
                end
            end
        end
    end
    table.sort(candidates, function(a, b)
        if a.rarityNum ~= b.rarityNum then return a.rarityNum < b.rarityNum end
        return a.chance > b.chance
    end)
    local out = {}
    local seen = {}
    for _, c in ipairs(candidates) do
        if #out >= limit then break end
        if not seen[c.petId] then
            seen[c.petId] = true
            out[#out+1] = c
        end
    end
    return out
end

-- Eggs that failed at hatch (currency/access) are skipped for the current scan cycle.
local skipEggs = {}

local function pickNextMissingSafe()
    -- Do NOT call Save.Get()/GetAllCollectablePets() directly here: on some executors
    -- game-module calls poison the thread's Instance capability. Use isolated safeCall.
    if not libraryReady or not Library or not Library.Directory then return nil, "no library" end
    local save = getSaveTable()
    if not save or type(save.Collection) ~= "table" then return nil, "no save" end

    indexSetStatus("idx_scan_map")
    local capsuleMap = buildCapsuleMap()

    local dirEggs = Library.Directory.Eggs
    local dirPets = Library.Directory.Pets
    if type(dirEggs) ~= "table" or type(dirPets) ~= "table" then return nil, "no directory" end

    local ownedSet = buildOwnedSet()

    indexSetStatus("idx_scan_eggs")
    local usableEggs = {}
    local lockedEggs = {}
    local poorEggs = {}

    local function resolveDrops(data)
        local drops = data and data.drops
        if type(drops) == "string" then
            local ref = dirEggs[drops]
            if type(ref) == "table" then
                drops = ref.drops
            end
        end
        if type(drops) == "table" then return drops end
        return nil
    end

    local function isEggUnlocked(eggId, cap, data)
        if not cap then return false end
        if cap.unlocked ~= false then return true end
        local name = tostring(eggId)
        if data and data.isGolden == true then
            local normalName = name:gsub("^Golden%s+", "")
            if normalName ~= name then
                local normalCap = capsuleMap[normalName]
                if normalCap and normalCap.unlocked ~= false then return true end
            end
        end
        if not (data and data.isGolden == true) then
            local goldenCap = capsuleMap["Golden " .. name]
            if goldenCap and goldenCap.unlocked ~= false then return true end
        end
        return false
    end

    for eggId, data in pairs(dirEggs) do
        if type(data) == "table" and not data.disabled and data.hatchable ~= false then
            local cap = capsuleMap[tostring(eggId)]
            if cap and cap.center and cap.center.Parent then
                local entry = { data = data, drops = resolveDrops(data) }
                if skipEggs[tostring(eggId)] then
                    -- temporarily skipped after a failed hatch
                elseif isEggUnlocked(eggId, cap, data) then
                    local cost = tonumber(data.cost) or 0
                    local have = getCurrencyAmount(save, data.currency)
                    if cost <= 0 or have >= cost then
                        usableEggs[tostring(eggId)] = entry
                    else
                        -- not enough currency: never try to hatch it this cycle
                        poorEggs[tostring(eggId)] = entry
                    end
                else
                    lockedEggs[tostring(eggId)] = entry
                end
            end
        end
    end

    indexSetStatus("idx_scan_pets")
    local best = nil
    local totalMissing = 0
    local missingButLocked = 0
    local missingButNoMoney = 0
    local missingButNoEgg = 0
    for petId, petData in pairs(dirPets) do
        if type(petData) == "table" and not petData.hidden and not petData.isGift then
            local rarityName = petData.rarity
            local rarityNum = 99
            if rarityName and Library.Shared and type(Library.Shared.PetRarityNumbers) == "table" then
                rarityNum = Library.Shared.PetRarityNumbers[rarityName] or 99
            end
            if rarityNum <= maxRarityLevel then
                for variant = 1, 2 do
                    local key = tostring(petId) .. "-" .. tostring(variant)
                    if not ownedSet[key] then
                        totalMissing = totalMissing + 1
                        local wantGolden = (variant == 2)
                        local bestEggId, bestChance = nil, -1
                        local foundLocked = nil
                        local foundPoor = nil
                        for eggId, entry in pairs(usableEggs) do
                            local eggData = entry.data
                            local isGoldenEgg = eggData.isGolden == true
                            if (wantGolden and isGoldenEgg) or ((not wantGolden) and (not isGoldenEgg)) then
                                local drops = entry.drops
                                if type(drops) == "table" then
                                    for _, drop in ipairs(drops) do
                                        if tostring(drop[1]) == tostring(petId) then
                                            local chance = tonumber(drop[2]) or 0
                                            if chance > bestChance then
                                                bestChance = chance
                                                bestEggId = eggId
                                            end
                                            break
                                        end
                                    end
                                end
                            end
                        end
                        if bestEggId then
                            local cand = {
                                petId = tostring(petId),
                                petName = petData.name or tostring(petId),
                                variant = variant,
                                eggId = tostring(bestEggId),
                                chance = bestChance,
                                rarityNum = rarityNum,
                            }
                            if not best
                                or cand.rarityNum < best.rarityNum
                                or (cand.rarityNum == best.rarityNum and cand.chance > best.chance) then
                                best = cand
                            end
                        else
                            -- no usable egg: check poor (not enough currency) first, then locked
                            for eggId, entry in pairs(poorEggs) do
                                local eggData = entry.data
                                local isGoldenEgg = eggData.isGolden == true
                                if (wantGolden and isGoldenEgg) or ((not wantGolden) and (not isGoldenEgg)) then
                                    local drops = entry.drops
                                    if type(drops) == "table" then
                                        for _, drop in ipairs(drops) do
                                            if tostring(drop[1]) == tostring(petId) then
                                                foundPoor = eggId
                                                break
                                            end
                                        end
                                    end
                                end
                                if foundPoor then break end
                            end
                            if not foundPoor then
                                for eggId, entry in pairs(lockedEggs) do
                                    local eggData = entry.data
                                    local isGoldenEgg = eggData.isGolden == true
                                    if (wantGolden and isGoldenEgg) or ((not wantGolden) and (not isGoldenEgg)) then
                                        local drops = entry.drops
                                        if type(drops) == "table" then
                                            for _, drop in ipairs(drops) do
                                                if tostring(drop[1]) == tostring(petId) then
                                                    foundLocked = eggId
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if foundLocked then break end
                                end
                            end
                            if foundPoor then
                                missingButNoMoney = missingButNoMoney + 1
                            elseif foundLocked then
                                missingButLocked = missingButLocked + 1
                            else
                                missingButNoEgg = missingButNoEgg + 1
                            end
                        end
                    end
                end
            end
        end
    end

    if best then return best, nil end

    -- Phase 2: normal+golden (available) done -> rainbow.
    -- A rainbow machine only exists in Spawn; batch up to 3 pets elsewhere to travel less.
    local machineHere = findRainbowMachineModel() ~= nil
    local rainbowLimit = machineHere and 1 or 3
    local rainbowJobs = pickRainbowTargets(ownedSet, capsuleMap, usableEggs, dirPets, maxRarityLevel, rainbowLimit)
    if #rainbowJobs > 0 then
        if machineHere then
            return rainbowJobs[1], nil
        end
        return { kind = "rainbow_batch", jobs = rainbowJobs }, nil
    end

    if totalMissing == 0 then return nil, "all done" end
    if missingButNoMoney > 0 then return nil, "no money" end
    if missingButLocked > 0 then return nil, "locked" end
    if missingButNoEgg > 0 then return nil, "no egg" end
    return nil, "no match"
end

-- ===== World travel (cannons / WorldCmds) =====
local visitedWorlds = {}
local RAINBOW_HOME_WORLD = "Spawn"

local function getWorldSafe()
    if not libraryReady or not Library or not Library.WorldCmds then return nil end
    local ok, w = safeCall(function() return Library.WorldCmds.Get() end)
    if ok then return w end
    return nil
end

local function worldHasAccess(world)
    if not world or not libraryReady or not Library then return false end
    local dir = Library.Directory and Library.Directory.Worlds
    local data = dir and dir[world]
    if type(data) ~= "table" or data.disabled == true then return false end
    if data.hardcoreOnly and not (Library.Shared and Library.Shared.IsHardcore) then return false end
    local ok, has = safeCall(function() return Library.WorldCmds.HasAccess(world) end)
    return ok and has == true
end

-- Only worlds that have a cannon in the current map are considered reachable.
local function getReachableWorlds()
    local out = {}
    if not libraryReady or not Library then return out end
    local map = workspace:FindFirstChild("__MAP")
    local cannons = map and map:FindFirstChild("Cannons")
    if not cannons then return out end
    for _, c in ipairs(cannons:GetChildren()) do
        if worldHasAccess(c.Name) then out[#out+1] = c.Name end
    end
    return out
end

-- Fallback: any world we have access to (some worlds have no visible cannon from here).
local function getAllAccessibleWorlds()
    local out = {}
    if not libraryReady or not Library or not Library.Directory then return out end
    for name, data in pairs(Library.Directory.Worlds) do
        if type(data) == "table" and worldHasAccess(name) then out[#out+1] = name end
    end
    table.sort(out, function(a, b)
        local da, db = Library.Directory.Worlds[a], Library.Directory.Worlds[b]
        return (tonumber(da.worldOrder) or 999) < (tonumber(db.worldOrder) or 999)
    end)
    return out
end

local function travelToWorld(world)
    if not world then return false, "no world" end
    local cur = getWorldSafe()
    if cur == world then return true, "already there" end
    if not worldHasAccess(world) then return false, "no access: " .. tostring(world) end

    indexSetStatus("world_loading", tostring(world))
    local ok, res = safeCallT(25, function() return Library.WorldCmds.Load(world) end)
    if not ok then return false, "load error: " .. tostring(res) end
    if res ~= true then return false, "load denied: " .. tostring(res) end

    local verified = false
    local t0 = os.clock()
    while os.clock() - t0 < 12 do
        local now = getWorldSafe()
        if now == world and workspace:FindFirstChild("__MAP") then
            verified = true
            break
        end
        task.wait(0.25)
    end
    if not verified then return false, "map did not switch" end

    visitedWorlds[world] = true
    skipEggs = {}
    skipRainbowPets = {}
    indexSetStatus("world_loaded", tostring(world))
    return true, "ok"
end

local function switchToNextWorld()
    local cur = getWorldSafe()
    local list = getReachableWorlds()
    for _, name in ipairs(list) do
        if name ~= cur and not visitedWorlds[name] then
            local ok = travelToWorld(name)
            if ok then return true end
        end
    end
    -- everything visited in this cycle: try again, then start a fresh cycle
    for _, name in ipairs(list) do
        if name ~= cur then
            local ok = travelToWorld(name)
            if ok then return true end
        end
    end
    -- last resort: any accessible world via WorldCmds.Load (cannons may be absent here)
    for _, name in ipairs(getAllAccessibleWorlds()) do
        if name ~= cur and not visitedWorlds[name] then
            local ok = travelToWorld(name)
            if ok then return true end
        end
    end
    visitedWorlds = {}
    skipEggs = {}
    skipRainbowPets = {}
    return false, "no reachable world"
end

local function travelToMachineWorld()
    if findRainbowMachineModel() then return true, "already here" end
    if worldHasAccess(RAINBOW_HOME_WORLD) then
        return travelToWorld(RAINBOW_HOME_WORLD)
    end
    for _, name in ipairs(getReachableWorlds()) do
        if worldHasAccess(name) then return travelToWorld(name) end
    end
    return false, "no machine world"
end

local function autoIndexLoop()
    -- Farm 6 golden copies of one pet for a rainbow craft. Returns true when 6 are owned.
    local function farmGoldensForRainbow(sub, protectIds)
        local needed = 6
        local countNow = select(1, countGoldenOwnedForPet(sub.petId, false))
        if countNow >= needed then return true end

        indexSetStatus("rainbow_farming", tostring(sub.petName), countNow, needed)
        local tpOk, tpErr = teleportToEggId(sub.eggId)
        if not tpOk then
            indexSetStatus("idx_prefix", tostring(tpErr))
            return false
        end
        task.wait(0.3)

        local attempts = 0
        while indexRunning and attempts < 800 do
            if not gui or not gui.Parent then indexRunning = false break end
            countNow = select(1, countGoldenOwnedForPet(sub.petId, false))
            if countNow >= needed then break end
            indexSetStatus("rainbow_progress", tostring(sub.petName), countNow, needed)
            local okHatch, why = hatchSmart(sub.eggId)
            if okHatch then
                attempts = attempts + 1
                task.wait(0.35)
            else
                local whyLower = string.lower(tostring(why))
                if isInventoryFullReason(why) then
                    indexSetStatus("inv_full")
                    local cleaned, cmsg = cleanupInventoryForTarget(sub.petId, 2, "rainbowFarm", protectIds)
                    if not cleaned then
                        indexSetStatus("inv_fail", tostring(cmsg))
                        task.wait(1.5)
                        break
                    end
                    task.wait(0.5)
                elseif whyLower:find("coin") or whyLower:find("diamond") or whyLower:find("afford") or whyLower:find("money") or whyLower:find("unlock") then
                    skipEggs[tostring(sub.eggId)] = true
                    indexSetStatus("rainbow_no_currency", tostring(sub.eggId))
                    task.wait(1.2)
                    break
                else
                    task.wait(0.35)
                end
            end
            task.wait(0.2)
        end
        countNow = select(1, countGoldenOwnedForPet(sub.petId, false))
        return countNow >= needed
    end

    while indexRunning do
        if not gui or not gui.Parent then indexRunning = false break end
        if not libraryReady or not Library then
            indexSetStatus("idx_lib_missing")
            task.wait(1)
            continue
        end

        local okPick, job, reason = xpcall(pickNextMissingSafe, function(e)
            return tostring(e) .. "\n" .. debug.traceback(nil, 2)
        end)
        if not okPick then
            warn("[Darkside] Auto Pet Index scan error: " .. tostring(job))
            indexSetStatus("idx_scan_error")
            task.wait(2)
            continue
        end

        if not job then
            if reason == "no save" then
                indexSetStatus("idx_no_save")
            elseif reason == "all done" then
                indexSetStatus("idx_all_switch")
            elseif reason == "no money" then
                indexSetStatus("idx_nomoney_switch")
            elseif reason == "locked" then
                indexSetStatus("idx_locked_switch")
            elseif reason == "no egg" then
                indexSetStatus("idx_noegg_switch")
            else
                indexSetStatus("idx_reason_switch", tostring(reason))
            end
            if reason == "no save" then
                task.wait(2)
            else
                local moved = switchToNextWorld()
                if not moved then
                    indexSetStatus("idx_noworld")
                    task.wait(3)
                end
            end
            continue
        end

        -- Rainbow, single (rainbow machine is in this world)
        if job.kind == "rainbow" then
            if farmGoldensForRainbow(job, { [tostring(job.petId)] = true }) then
                indexSetStatus("rainbow_tp_machine")
                local tpM, tpMerr = teleportToRainbowMachine()
                if not tpM then
                    indexSetStatus("rainbow_prefix", tostring(tpMerr))
                    task.wait(1)
                else
                    task.wait(0.5)
                    indexSetStatus("rainbow_crafting", tostring(job.petName))
                    local okCraft, craftMsg = tryCraftRainbow(job.petId, false)
                    if okCraft then
                        indexSetStatus("rainbow_got", tostring(job.petName))
                    else
                        skipRainbowPets[tostring(job.petId)] = true
                        indexSetStatus("rainbow_err", tostring(craftMsg))
                    end
                    task.wait(1)
                end
            else
                task.wait(0.5)
            end
            continue
        end

        -- Rainbow batch (no machine here): farm up to 3 pets, then travel to machine world and craft all.
        if job.kind == "rainbow_batch" then
            local farmWorld = getWorldSafe()
            local protectIds = {}
            for _, sub in ipairs(job.jobs) do
                protectIds[tostring(sub.petId)] = true
            end
            local ready = {}
            for _, sub in ipairs(job.jobs) do
                if not indexRunning then break end
                if farmGoldensForRainbow(sub, protectIds) then
                    ready[#ready+1] = sub
                end
            end
            if #ready > 0 then
                local okTravel, tmsg = travelToMachineWorld()
                -- give the new map a moment to finish loading before looking for the machine
                local machineReady = nil
                if okTravel then
                    for _ = 1, 12 do
                        machineReady = findRainbowMachineModel()
                        if machineReady then break end
                        task.wait(0.25)
                    end
                end
                if okTravel and machineReady then
                    -- The server only allows crafting while standing next to the machine.
                    indexSetStatus("rainbow_tp_machine")
                    local tpM, tpMerr = teleportToRainbowMachine()
                    if not tpM then
                        indexSetStatus("rainbow_prefix", tostring(tpMerr))
                        task.wait(1.5)
                    else
                        task.wait(0.5)
                        for _, sub in ipairs(ready) do
                            if not indexRunning then break end
                            indexSetStatus("rainbow_crafting", tostring(sub.petName))
                            local okCraft, craftMsg = tryCraftRainbow(sub.petId, false)
                            if okCraft then
                                indexSetStatus("rainbow_got", tostring(sub.petName))
                            else
                                skipRainbowPets[tostring(sub.petId)] = true
                                indexSetStatus("rainbow_err", tostring(craftMsg))
                            end
                            task.wait(0.5)
                        end
                        -- come back to the world we were farming, so we can continue there
                        if farmWorld and farmWorld ~= getWorldSafe() and worldHasAccess(farmWorld) then
                            local backOk = travelToWorld(farmWorld)
                            if backOk then visitedWorlds = {} end
                        end
                    end
                else
                    indexSetStatus("rainbow_no_world", tostring(tmsg))
                    task.wait(2)
                end
            else
                indexSetStatus("rainbow_not_enough")
                task.wait(1)
            end
            task.wait(0.5)
            continue
        end

        -- Normal / golden missing pet
        local label = (job.petName or job.petId) .. (job.variant == 2 and " [Golden]" or "")
        indexSetStatus("idx_teleport", tostring(job.eggId))

        local tpOk, tpErr = teleportToEggId(job.eggId)
        if not tpOk then
            indexSetStatus("idx_prefix", tostring(tpErr))
            task.wait(1)
            continue
        end

        indexSetStatus("idx_hatching", label, tostring(job.eggId))
        task.wait(0.35)

        local attempts = 0
        while indexRunning and attempts < 400 do
            if not gui or not gui.Parent then indexRunning = false break end
            if attempts % 3 == 0 then
                local ownedSet = buildOwnedSet()
                if ownedSet[tostring(job.petId) .. "-" .. tostring(job.variant)] == true then
                    indexSetStatus("idx_got", label)
                    task.wait(0.6)
                    break
                end
            end

            local okHatch, why = hatchSmart(job.eggId)
            if okHatch then
                attempts = attempts + 1
                indexSetStatus("idx_hatching_attempt", label, attempts)
                task.wait(0.35)
                local ownedSet2 = buildOwnedSet()
                local ownKey = tostring(job.petId) .. "-" .. tostring(job.variant)
                local gotIt = ownedSet2[ownKey] == true
                if not gotIt and (attempts % 5 == 0) then
                    local okS, save = safeCall(function() return Library.Save.Get() end)
                    if okS and type(save) == "table" and type(save.Collection) == "table" then
                        local sv = save.Collection[ownKey]
                        gotIt = (sv ~= nil and sv ~= false)
                    end
                end
                if gotIt then
                    indexSetStatus("idx_got", label)
                    task.wait(0.3)
                    break
                end
            else
                local whyLower = string.lower(tostring(why))
                if isInventoryFullReason(why) then
                    indexSetStatus("inv_full")
                    local cleaned, cmsg = cleanupInventoryForTarget(job.petId, job.variant)
                    if not cleaned then
                        indexSetStatus("inv_fail", tostring(cmsg))
                        task.wait(1.5)
                        break
                    end
                    task.wait(0.5)
                elseif whyLower:find("coin") or whyLower:find("diamond") or whyLower:find("afford") or whyLower:find("money") or whyLower:find("unlock") or whyLower:find("cant") then
                    -- don't retry this egg: mark it skipped and move on
                    skipEggs[tostring(job.eggId)] = true
                    indexSetStatus("idx_nocurrency", tostring(job.eggId))
                    task.wait(1)
                    break
                else
                    indexSetStatus("idx_hatching_attempt", label, attempts)
                    task.wait(0.35)
                end
            end
            task.wait(0.2)
        end
        task.wait(0.2)
    end
end

local function startAutoIndex()
    triplePassCache = nil
    if indexRunning then
        if not indexThread then
            indexRunning = false
        else
            return
        end
    end

    local old = indexThread
    indexThread = nil
    if old then pcall(function() task.cancel(old) end) end

    indexRunning = true
    indexSetStatus("idx_starting")

    local thisThread
    thisThread = task.spawn(function()
        local ok, err = xpcall(autoIndexLoop, function(e)
            return tostring(e) .. "\n" .. debug.traceback(nil, 2)
        end)
        if not ok then
            warn("[Darkside] Auto Pet Index error: " .. tostring(err))
        end
        if indexThread == thisThread then
            indexRunning = false
            indexThread = nil
            if gui and gui.Parent then
                indexSetStatus("idx_off")
            end
        end
    end)
    indexThread = thisThread
end

local function stopAutoIndex()
    indexRunning = false
    local t = indexThread
    indexThread = nil
    if t then pcall(function() task.cancel(t) end) end
    indexSetStatus("idx_off")
end

-- ===== Speed =====
local speedValue = 16
local speedEnabled = false
local defaultSpeed = 16

local function applySpeed(value)
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = value end
end
local function currentSpeed()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    return hum and hum.WalkSpeed or nil
end

player.CharacterAdded:Connect(function()
    if speedEnabled then task.wait(0.1) applySpeed(speedValue) end
end)

task.spawn(function()
    while gui and gui.Parent do
        if speedEnabled then
            local cur = currentSpeed()
            if cur and math.abs(cur - speedValue) > 0.05 then applySpeed(speedValue) end
        end
        task.wait(0.25)
    end
end)

-- ===== Settings: floating toggle button =====
local menuButtonEnabled = false
local menuButton = nil
local menuButtonDragging = false

local function createMenuButton()
    if menuButton and menuButton.Parent then return end
    menuButton = Instance.new("TextButton")
    menuButton.Name = "DarksideToggle"
    menuButton.Size = UDim2.new(0, 40, 0, 40)
    menuButton.Position = UDim2.new(0, 20, 0.5, -20)
    menuButton.BackgroundColor3 = Color3.fromRGB(29, 29, 41)
    menuButton.BorderSizePixel = 0
    menuButton.Text = ""
    menuButton.AutoButtonColor = false
    menuButton.Active = true
    menuButton.Parent = gui
    Instance.new("UICorner", menuButton).CornerRadius = UDim.new(0, 12)
    local st = Instance.new("UIStroke", menuButton)
    st.Color = ACCENT
    st.Thickness = 1.5
    st.Transparency = 0.2

    -- Иконка меню (Roblox asset, проверено загружается в этой игре)
    local icon = Instance.new("ImageLabel")
    icon.Name = "Icon"
    icon.Size = UDim2.new(0.66, 0, 0.66, 0)
    icon.Position = UDim2.new(0.5, 0, 0.5, 0)
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://103995324275618" -- spiral/target icon
    icon.ImageColor3 = Color3.fromRGB(235, 230, 255)
    icon.ScaleType = Enum.ScaleType.Fit
    icon.Parent = menuButton

    local draggingBtn = false
    local dragStartPos = nil
    local btnStart = nil
    local btnOff = nil
    local moved = false

    menuButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingBtn = true
            moved = false
            dragStartPos = input.Position
            btnStart = menuButton.AbsolutePosition
            -- Saved as Position offsets, not AbsolutePosition (top inset differs).
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
            btnOff = Vector2.new(
                menuButton.Position.X.Offset + menuButton.Position.X.Scale * vp.X,
                menuButton.Position.Y.Offset + menuButton.Position.Y.Scale * vp.Y
            )
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not draggingBtn then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = input.Position - dragStartPos
        if delta.Magnitude > 6 then moved = true end
        if moved then
            local cam = workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1920,1080)
            local sz = menuButton.AbsoluteSize
            local targetAbsX = math.clamp(btnStart.X + delta.X, 0, math.max(0, vp.X - sz.X))
            local targetAbsY = math.clamp(btnStart.Y + delta.Y, 0, math.max(0, vp.Y - sz.Y))
            menuButton.Position = UDim2.fromOffset(
                btnOff.X + (targetAbsX - btnStart.X),
                btnOff.Y + (targetAbsY - btnStart.Y)
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if draggingBtn and not moved then
                main.Visible = not main.Visible
                if not main.Visible then
                    if closeTypePopup then closeTypePopup() end
                    if hideIndexWarning then hideIndexWarning() end
                end
            end
            draggingBtn = false
        end
    end)
end

local function removeMenuButton()
    if menuButton then pcall(function() menuButton:Destroy() end) menuButton = nil end
end

-- ===== UI scale slider row =====
local function makeSliderRow(tab, name, desc, color, minV, maxV, defaultV, onChanged)
    local row = Instance.new("Frame")
    row.Name = "Row_" .. name
    row.Size = UDim2.new(1, 0, 0, 96)
    row.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
    row.BorderSizePixel = 0
    row.Parent = scroll
    row.Visible = (tab == currentTab)
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
    local st = Instance.new("UIStroke", row)
    st.Color = Color3.fromRGB(62,62,82)
    st.Thickness = 1
    st.Transparency = 0.55
    local mark = Instance.new("Frame")
    mark.Size = UDim2.new(0,3,0,32)
    mark.Position = UDim2.new(0,0,0.5,-16)
    mark.BackgroundColor3 = color
    mark.BorderSizePixel = 0
    mark.Parent = row
    Instance.new("UICorner", mark).CornerRadius = UDim.new(0,2)
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1,-24,0,20)
    nameLabel.Position = UDim2.new(0,14,0,10)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = name
    nameLabel.TextColor3 = Color3.fromRGB(238,237,250)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = row
    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1,-24,0,16)
    descLabel.Position = UDim2.new(0,14,0,30)
    descLabel.BackgroundTransparency = 1
    descLabel.Text = desc
    descLabel.TextColor3 = Color3.fromRGB(148,148,172)
    descLabel.Font = Enum.Font.Gotham
    descLabel.TextSize = 10
    descLabel.TextXAlignment = Enum.TextXAlignment.Left
    descLabel.Parent = row

    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, -28, 0, 20)
    sliderTrack.Position = UDim2.new(0, 14, 0, 58)
    sliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 62)
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Active = true
    sliderTrack.Parent = row
    Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(0, 10)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0,0,1,0)
    fill.BackgroundColor3 = color
    fill.BorderSizePixel = 0
    fill.Parent = sliderTrack
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0,10)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(235,235,245)
    knob.BorderSizePixel = 0
    knob.Parent = sliderTrack
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0,8)

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0, 60, 0, 18)
    valueLabel.Position = UDim2.new(1, -74, 0, 10)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(defaultV)
    valueLabel.TextColor3 = Color3.fromRGB(220,220,235)
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 12
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = row

    local value = defaultV
    local draggingSlider = false
    local function setValue(v)
        value = math.clamp(math.floor(v + 0.5), minV, maxV)
        local ratio = (value - minV) / math.max(1, (maxV - minV))
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, -8, 0.5, -8)
        valueLabel.Text = tostring(value) .. (cfgUnit or "")
        if onChanged then onChanged(value) end
    end
    -- cfgUnit hack via upvalue below
    local function setFromX(x)
        local left = sliderTrack.AbsolutePosition.X
        local right = left + sliderTrack.AbsoluteSize.X
        local ratio = math.clamp((x - left) / math.max(1, (right - left)), 0, 1)
        setValue(minV + ratio * (maxV - minV))
    end

    sliderTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
            setFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)

    rowsByTab[tab] = rowsByTab[tab] or {}
    table.insert(rowsByTab[tab], row)
    return {Set = setValue, Get = function() return value end, Row = row}
end


-- ===== Auto Pet Index warning modal =====
local autoIndexFeature = nil
local warnGui = Instance.new("Frame")
warnGui.Name = "IndexWarning"
warnGui.Size = UDim2.new(1, 0, 1, 0)
warnGui.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
warnGui.BackgroundTransparency = 0.55
warnGui.BorderSizePixel = 0
warnGui.Visible = false
warnGui.ZIndex = 50
warnGui.Parent = gui

local warnCard = Instance.new("Frame")
warnCard.Size = UDim2.new(0, 330, 0, 190)
warnCard.Position = UDim2.new(0.5, 0, 0.5, 0)
warnCard.AnchorPoint = Vector2.new(0.5, 0.5)
warnCard.BackgroundColor3 = Color3.fromRGB(28, 26, 38)
warnCard.BorderSizePixel = 0
warnCard.ZIndex = 51
warnCard.Parent = warnGui
Instance.new("UICorner", warnCard).CornerRadius = UDim.new(0, 12)
local warnStroke = Instance.new("UIStroke", warnCard)
warnStroke.Color = Color3.fromRGB(255, 170, 100)
warnStroke.Thickness = 1.5
warnStroke.Transparency = 0.4

local warnTitle = Instance.new("TextLabel")
warnTitle.Size = UDim2.new(1, -32, 0, 26)
warnTitle.Position = UDim2.new(0, 16, 0, 14)
warnTitle.BackgroundTransparency = 1
warnTitle.Font = Enum.Font.GothamBold
warnTitle.TextSize = 15
warnTitle.TextColor3 = Color3.fromRGB(255, 200, 120)
warnTitle.TextXAlignment = Enum.TextXAlignment.Left
warnTitle.ZIndex = 52
warnTitle.Parent = warnCard

local warnText = Instance.new("TextLabel")
warnText.Size = UDim2.new(1, -32, 0, 86)
warnText.Position = UDim2.new(0, 16, 0, 46)
warnText.BackgroundTransparency = 1
warnText.Font = Enum.Font.Gotham
warnText.TextSize = 12
warnText.TextColor3 = Color3.fromRGB(230, 228, 240)
warnText.TextXAlignment = Enum.TextXAlignment.Left
warnText.TextWrapped = true
warnText.ZIndex = 52
warnText.Parent = warnCard

local function makeWarnButton(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 130, 0, 34)
    b.Position = UDim2.new(0, x, 0, 142)
    b.BackgroundColor3 = Color3.fromRGB(55, 55, 72)
    b.BorderSizePixel = 0
    b.Text = text
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.AutoButtonColor = false
    b.ZIndex = 52
    b.Parent = warnCard
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end
local warnCancel = makeWarnButton("Cancel", 16)
local warnStart = makeWarnButton("Start", 184)
warnStart.BackgroundColor3 = ACCENT

local warnOnStart = nil
local function refreshWarningText()
    warnTitle.Text = T("warn_title")
    warnText.Text = T("warn_text")
    warnCancel.Text = T("cancel")
    warnStart.Text = T("start")
end
local function hideIndexWarning()
    warnGui.Visible = false
    warnOnStart = nil
end
local function showIndexWarning(onStart)
    warnOnStart = onStart
    refreshWarningText()
    warnGui.Visible = true
end
refreshWarningText()

warnCancel.MouseButton1Click:Connect(function()
    hideIndexWarning()
    if autoIndexFeature then autoIndexFeature.SetState(false, true) end
end)
warnStart.MouseButton1Click:Connect(function()
    local cb = warnOnStart
    hideIndexWarning()
    if cb then cb() end
end)

-- ===== Feature registrations =====
registerFeature({
    Name = "AutoFarm",
    LangKey = "autofarm",
    Desc = "Pets break targets continuously",
    DescKey = "autofarm_desc",
    Color = ACCENT,
    Tab = "Farm",
    OnToggle = function(state)
        if state then startAutofarm() else stopAutofarm() end
    end,
})

registerFeature({
    Name = "AutoCollect Orbs",
    LangKey = "autocollect",
    Desc = "Collects orbs and lootbags to you",
    DescKey = "autocollect_desc",
    Color = Color3.fromRGB(255, 170, 60),
    Tab = "Farm",
    OnToggle = function(state)
        if state then startOrbs() else stopOrbs() end
    end,
})

autoIndexFeature = registerFeature({
    Name = "Auto Pet Index",
    LangKey = "autoindex",
    Desc = "Hatches normal & golden eggs for missing pets",
    DescKey = "autoindex_desc",
    Color = Color3.fromRGB(255, 120, 200),
    Tab = "Misc",
    OnToggle = function(state)
        if state then
            showIndexWarning(function() startAutoIndex() end)
        else
            hideIndexWarning()
            stopAutoIndex()
        end
    end,
})

-- keep the Max rarity selector directly under Auto Pet Index
if autoIndexFeature and autoIndexFeature.Row then
    rarityRow.LayoutOrder = autoIndexFeature.Row.LayoutOrder + 1
end

-- Language setting
local langRow = Instance.new("Frame")
langRow.Name = "Row_Language"
langRow.Size = UDim2.new(1, 0, 0, 48)
langRow.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
langRow.BorderSizePixel = 0
langRow.LayoutOrder = 200
langRow.Parent = scroll
Instance.new("UICorner", langRow).CornerRadius = UDim.new(0, 10)
local langStroke = Instance.new("UIStroke", langRow)
langStroke.Color = Color3.fromRGB(62, 62, 82)
langStroke.Thickness = 1
langStroke.Transparency = 0.55
local langLabel = Instance.new("TextLabel")
langLabel.Size = UDim2.new(1, -100, 1, 0)
langLabel.Position = UDim2.new(0, 12, 0, 0)
langLabel.BackgroundTransparency = 1
langLabel.Text = T("lang")
langLabel.TextColor3 = Color3.fromRGB(238, 237, 250)
langLabel.Font = Enum.Font.GothamBold
langLabel.TextSize = 12
langLabel.TextXAlignment = Enum.TextXAlignment.Left
langLabel.Parent = langRow
local langBtn = Instance.new("TextButton")
langBtn.Size = UDim2.new(0, 72, 0, 28)
langBtn.Position = UDim2.new(1, -84, 0.5, -14)
langBtn.BackgroundColor3 = ACCENT
langBtn.BorderSizePixel = 0
langBtn.Text = (LANG == "en" and "EN" or "RU")
langBtn.TextColor3 = Color3.fromRGB(255,255,255)
langBtn.Font = Enum.Font.GothamBold
langBtn.TextSize = 12
langBtn.AutoButtonColor = false
langBtn.Parent = langRow
Instance.new("UICorner", langBtn).CornerRadius = UDim.new(0, 7)

local function applyLanguage()
    langLabel.Text = T("lang")
    targetLabel.Text = T("target")
    rarityLabel.Text = T("max_rarity")
    refreshWarningText()
    langBtn.Text = (LANG == "en" and "EN" or "RU")

    for name, btn in pairs(tabButtons) do
        btn.Text = T("tab_" .. string.lower(tostring(name)))
    end
    if refreshTypeUI then refreshTypeUI() end
    for _, f in pairs(features) do
        if f.Config then
            if f.Config.LangKey and f.NameLabel then f.NameLabel.Text = T(f.Config.LangKey) end
            if f.Config.DescKey and f.DescLabel then f.DescLabel.Text = T(f.Config.DescKey) end
        end
    end
    if speedLabel then speedLabel.Text = ST("speed_value", speedValue) end
    if uiScaleNameLabel then uiScaleNameLabel.Text = T("uiscale") end
    if uiScaleDescLabel then uiScaleDescLabel.Text = T("uiscale_desc") end
    if lastStatusKey then
        local ok, txt = pcall(ST, lastStatusKey, table.unpack(lastStatusArgs or {}))
        if ok then pcall(function() statusLabel.Text = txt end) end
    end
end

langBtn.MouseButton1Click:Connect(function()
    LANG = (LANG == "en") and "ru" or "en"
    applyLanguage()
end)
langRow.Visible = (activeTab == "Settings")
table.insert(rowsByTab.Settings, langRow)

-- Speed (Misc) with slider
local speedFeature = registerFeature({
    Name = "Speed",
    LangKey = "speed",
    Desc = "Movement speed boost",
    DescKey = "speed_desc",
    Color = Color3.fromRGB(80, 180, 120),
    Tab = "Misc",
    OnToggle = function(state)
        speedEnabled = state
        applySpeed(speedEnabled and speedValue or 16)
    end,
})

do
    local row = speedFeature.Row
    row.Size = UDim2.new(1, 0, 0, 96)
    row.LayoutOrder = 20

    -- Align toggle with the title (top-right) instead of centered in tall row
    for _, ch in ipairs(row:GetChildren()) do
        if ch:IsA("TextButton") then
            ch.AnchorPoint = Vector2.new(1, 0)
            ch.Position = UDim2.new(1, -12, 0, 11)
            break
        end
    end

    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, -28, 0, 18)
    sliderTrack.Position = UDim2.new(0, 14, 0, 56)
    sliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 62)
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Parent = row
    Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(0, 9)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0,0,1,0)
    fill.BackgroundColor3 = Color3.fromRGB(80, 180, 120)
    fill.BorderSizePixel = 0
    fill.Parent = sliderTrack
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0,9)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = Color3.fromRGB(235,235,245)
    knob.BorderSizePixel = 0
    knob.Parent = sliderTrack
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0,7)

    local speedLabel = Instance.new("TextLabel")
    speedLabel.Size = UDim2.new(1, -28, 0, 16)
    speedLabel.Position = UDim2.new(0, 14, 0, 76)
    speedLabel.BackgroundTransparency = 1
    speedLabel.Text = ST("speed_value", 16)
    speedLabel.TextColor3 = Color3.fromRGB(148, 148, 172)
    speedLabel.Font = Enum.Font.Gotham
    speedLabel.TextSize = 10
    speedLabel.TextXAlignment = Enum.TextXAlignment.Left
    speedLabel.Parent = row

    local draggingSlider = false
    local function setSpeed(v)
        speedValue = math.clamp(math.floor(v + 0.5), 16, 200)
        local ratio = (speedValue - 16) / (200 - 16)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, -7, 0.5, -7)
        speedLabel.Text = ST("speed_value", speedValue)
        if speedEnabled then applySpeed(speedValue) end
    end
    local function speedFromX(x)
        local left = sliderTrack.AbsolutePosition.X
        local right = left + sliderTrack.AbsoluteSize.X
        local ratio = math.clamp((x - left) / math.max(1, (right - left)), 0, 1)
        setSpeed(16 + ratio * (200 - 16))
    end
    sliderTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = true
            speedFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            speedFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingSlider = false
        end
    end)
    _G.DarksideSetSpeed = setSpeed -- not used, but handy
    speedFeature.SetSpeed = setSpeed
end

-- Settings: Toggle Button
registerFeature({
    Name = "Menu Toggle Button",
    LangKey = "menu_btn",
    Desc = "Floating button to show/hide menu",
    DescKey = "menu_btn_desc",
    Color = Color3.fromRGB(130, 170, 255),
    Tab = "Settings",
    OnToggle = function(state)
        menuButtonEnabled = state
        if state then
            createMenuButton()
        else
            removeMenuButton()
            -- без кнопки меню окно может остаться скрытым — вернём его
            main.Visible = true
        end
    end,
})

-- Anti-AFK
local antiAfkRunning = false
local antiAfkThread = nil

local function doJump()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
        hum.Jump = true
    end
    local vim = getVIM()
    if vim then
        pcall(function()
            vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.05)
            vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        end)
    end
end

local function startAntiAfk()
    if antiAfkRunning then return end
    antiAfkRunning = true
    antiAfkThread = task.spawn(function()
        pcall(doJump) -- тестовый прыжок сразу при включении
        while antiAfkRunning do
            local t0 = os.clock()
            while antiAfkRunning and (os.clock() - t0) < 600 do
                task.wait(1)
            end
            if not antiAfkRunning then break end
            pcall(doJump)
        end
    end)
end

local function stopAntiAfk()
    antiAfkRunning = false
    if antiAfkThread then pcall(function() task.cancel(antiAfkThread) end) antiAfkThread = nil end
end

registerFeature({
    Name = "Anti-AFK",
    LangKey = "antiafk",
    Desc = "Jumps every 10 minutes",
    DescKey = "antiafk_desc",
    Color = Color3.fromRGB(255, 200, 80),
    Tab = "Settings",
    OnToggle = function(state)
        if state then startAntiAfk() else stopAntiAfk() end
    end,
})


-- Settings: UI Scale
do
    local row = Instance.new("Frame")
    row.Name = "Row_UIScale"
    row.Size = UDim2.new(1, 0, 0, 96)
    row.BackgroundColor3 = Color3.fromRGB(32, 32, 44)
    row.BorderSizePixel = 0
    row.Parent = scroll
    row.Visible = (currentTab == "Settings")
    row.LayoutOrder = 50
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)
    local st = Instance.new("UIStroke", row)
    st.Color = Color3.fromRGB(62,62,82); st.Thickness = 1; st.Transparency = 0.55
    local mark = Instance.new("Frame")
    mark.Size = UDim2.new(0,3,0,32); mark.Position = UDim2.new(0,0,0.5,-16)
    mark.BackgroundColor3 = Color3.fromRGB(200, 140, 255); mark.BorderSizePixel = 0; mark.Parent = row
    Instance.new("UICorner", mark).CornerRadius = UDim.new(0,2)
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1,-24,0,20); nameLabel.Position = UDim2.new(0,14,0,10)
    nameLabel.BackgroundTransparency = 1; nameLabel.Text = T("uiscale")
    uiScaleNameLabel = nameLabel
    nameLabel.TextColor3 = Color3.fromRGB(238,237,250); nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14; nameLabel.TextXAlignment = Enum.TextXAlignment.Left; nameLabel.Parent = row
    local descLabel = Instance.new("TextLabel")
    descLabel.Size = UDim2.new(1,-24,0,16); descLabel.Position = UDim2.new(0,14,0,30)
    descLabel.BackgroundTransparency = 1; descLabel.Text = T("uiscale_desc")
    uiScaleDescLabel = descLabel
    descLabel.TextColor3 = Color3.fromRGB(148,148,172); descLabel.Font = Enum.Font.Gotham
    descLabel.TextSize = 10; descLabel.TextXAlignment = Enum.TextXAlignment.Left; descLabel.Parent = row

    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, -28, 0, 18)
    sliderTrack.Position = UDim2.new(0, 14, 0, 56)
    sliderTrack.BackgroundColor3 = Color3.fromRGB(45, 45, 62)
    sliderTrack.BorderSizePixel = 0
    sliderTrack.Parent = row
    Instance.new("UICorner", sliderTrack).CornerRadius = UDim.new(0, 9)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0,0,1,0)
    fill.BackgroundColor3 = Color3.fromRGB(200, 140, 255)
    fill.BorderSizePixel = 0
    fill.Parent = sliderTrack
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0,9)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = Color3.fromRGB(235,235,245)
    knob.BorderSizePixel = 0
    knob.Parent = sliderTrack
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local pctLabel = Instance.new("TextLabel")
    pctLabel.Size = UDim2.new(1, -28, 0, 16)
    pctLabel.Position = UDim2.new(0, 14, 0, 76)
    pctLabel.BackgroundTransparency = 1
    pctLabel.Text = "100%"
    pctLabel.TextColor3 = Color3.fromRGB(148, 148, 172)
    pctLabel.Font = Enum.Font.Gotham
    pctLabel.TextSize = 10
    pctLabel.TextXAlignment = Enum.TextXAlignment.Left
    pctLabel.Parent = row

    local function setScale(pct)
        pct = math.clamp(math.floor(pct + 0.5), 75, 125)
        uiScaleValue = pct / 100
        uiScale.Scale = uiScaleValue
        local alpha = (pct - 75) / 50
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        local trackW = sliderTrack.AbsoluteSize.X
        if trackW <= 0 then trackW = 280 end
        local x = math.clamp(alpha * trackW - 7, 2, trackW - 16)
        knob.Position = UDim2.new(0, x, 0.5, -7)
        pctLabel.Text = tostring(pct) .. "%"
        recalcSize()
    end

    local draggingScale = false
    local function setScaleFromX(x)
        local absPos = sliderTrack.AbsolutePosition.X
        local absSize = sliderTrack.AbsoluteSize.X
        if absSize <= 0 then return end
        local alpha = math.clamp((x - absPos) / absSize, 0, 1)
        local pct = 75 + (alpha * 50)
        setScale(pct)
    end

    sliderTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingScale = true
            setScaleFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if draggingScale and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setScaleFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingScale = false
        end
    end)

    table.insert(rowsByTab.Settings, row)
    setScale(100)
end
-- ===== collapse / close =====
minBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    if collapsed then
        if closeTypePopup then closeTypePopup() end
        if hideIndexWarning then hideIndexWarning() end
    end
    minBtn.Text = collapsed and "+" or "-"
    tabsBar.Visible = not collapsed
    content.Visible = not collapsed
    statusLabel.Visible = not collapsed
    recalcSize()
end)

closeBtn.MouseButton1Click:Connect(function()
    autofarmRunning = false
    orbsRunning = false
    antiAfkRunning = false
    indexRunning = false
    indexState = "idle"
    if indexConn then indexConn:Disconnect() indexConn = nil end
    currentCoinInstance = nil
    currentCoinId = nil
    pcall(function() gui:Destroy() end)
    genv.DarksideUI = nil
end)

for _, b in ipairs({ closeBtn, minBtn }) do
    b.MouseEnter:Connect(function() Tween:Create(b,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(72,72,98)}):Play() end)
    b.MouseLeave:Connect(function() Tween:Create(b,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(45,45,62)}):Play() end)
end

-- ===== dragging (PC + mobile) =====
local dragging = false
local dragStart = nil
local startAbs = nil
local startOff = nil

local function isDragInput(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function pointIn(obj, point)
    local ap = obj.AbsolutePosition
    local sz = obj.AbsoluteSize
    return point.X >= ap.X and point.X <= ap.X + sz.X and point.Y >= ap.Y and point.Y <= ap.Y + sz.Y
end

local function overInteractive(point)
    if pointIn(closeBtn, point) or pointIn(minBtn, point) then return true end
    for _, btn in pairs(tabButtons) do
        if btn.Visible and pointIn(btn, point) then return true end
    end
    -- allow drag on bar area but not on buttons
    return false
end

local function menuInteractive()
    return gui ~= nil and gui.Parent ~= nil and gui.Enabled ~= false and main ~= nil and main.Visible == true
end

local function beginDrag(point)
    if dragging or not menuInteractive() then return end
    dragging = true
    dragStart = point
    startAbs = main.AbsolutePosition
    -- Важно: Position (offset) и AbsolutePosition могут отличаться на размер top inset.
    -- Двигаем именно offset, иначе при первом же движении окно "прыгает".
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    startOff = Vector2.new(
        main.Position.X.Offset + main.Position.X.Scale * vp.X,
        main.Position.Y.Offset + main.Position.Y.Scale * vp.Y
    )
end

local function onGuiInput(input)
    if not menuInteractive() then return end
    if isDragInput(input) and pointIn(bar, input.Position) and not overInteractive(input.Position) then
        beginDrag(input.Position)
    end
end

bar.InputBegan:Connect(onGuiInput)
main.InputBegan:Connect(onGuiInput)

UIS.InputBegan:Connect(function(input)
    if not menuInteractive() then return end
    if isDragInput(input) and pointIn(main, input.Position) and not overInteractive(input.Position) and (input.Position.Y <= (bar.AbsolutePosition.Y + bar.AbsoluteSize.Y)) then
        beginDrag(input.Position)
    end
end)

UIS.InputChanged:Connect(function(input)
    if not dragging then return end
    if not menuInteractive() then dragging = false return end
    if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local delta = input.Position - dragStart
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1920, 1080)
    local sz = main.AbsoluteSize
    local targetAbsX = math.clamp(startAbs.X + delta.X, 0, math.max(0, vp.X - sz.X))
    local targetAbsY = math.clamp(startAbs.Y + delta.Y, 0, math.max(0, vp.Y - sz.Y))
    main.Position = UDim2.new(0, startOff.X + (targetAbsX - startAbs.X), 0, startOff.Y + (targetAbsY - startAbs.Y))
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- init
applyTab("Farm")
recalcSize()

genv.DarksideUI = {
    Gui = gui,
    Main = main,
    Scroll = scroll,
    Features = features,
    RegisterFeature = registerFeature,
    SetTargetType = setTargetType,
    GetTargetType = function()
        if isAllSelected() then return "All" end
        return getSelectedTypeIds()
    end,
    IsTypeSelected = function(id) return isTypeSelected(id) end,
    SetTab = applyTab,
    SetSpeed = function(a,b) local v=(type(a)=='number') and a or b if type(v)=='number' and speedFeature.SetSpeed then speedFeature.SetSpeed(v) end end,
    GetSpeed = function() return speedValue end,
    Start = startAutofarm,
    Stop = stopAutofarm,
    AutoIndexStart = startAutoIndex,
    AutoIndexStop = stopAutoIndex,
    SetMaxRarity = setMaxRarity,
    GetMaxRarity = function() return maxRarityLevel end,
    DebugIndex = function()
        local ownedSet = buildOwnedSet()
        local colCount = 0
        for _ in pairs(ownedSet) do colCount = colCount + 1 end
        local ok, job, reason = pcall(pickNextMissingSafe)
        return {
            libraryReady = libraryReady,
            ownedFromGui = colCount,
            nextJob = ok and job or nil,
            reason = ok and reason or tostring(job),
            scanOk = ok,
            maxRarity = maxRarityLevel,
        }
    end,
    DebugWorld = function()
        local list, all = getReachableWorlds(), getAllAccessibleWorlds()
        local visited = {}
        for k in pairs(visitedWorlds) do visited[#visited+1] = k end
        return {
            current = getWorldSafe(),
            cannonWorlds = list,
            accessibleWorlds = all,
            visited = visited,
            machineHere = findRainbowMachineModel() ~= nil,
        }
    end,
    TravelToWorld = function(name) return travelToWorld(name) end,
}

print("[Darkside] UI loaded, features: " .. tostring(order))

