-- Zenko Framework v1.0.0
-- Author: anhnhat
-- Note: Day la script mo phong, khong tuong tac voi Blox Fruits that.

local Config = {
    Name    = "Zenko",
    Version = "1.0.0",
    Author  = "anhnhat",
    Key     = "anhnhatdeptrai",
    Debug   = true,
}

local function log(msg)
    if Config.Debug then
        print("[Zenko] " .. tostring(msg))
    end
end

-- ==========================================
-- KEY SYSTEM
-- ==========================================
local function checkKey(input)
    if input == Config.Key then
        log("✅ Key hop le! Chao mung den voi " .. Config.Name)
        return true
    else
        log("❌ Key khong hop le!")
        return false
    end
end

-- ==========================================
-- UI (Rayfield)
-- ==========================================
local function createUI()
    local ok, Rayfield = pcall(function()
        return loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
    end)

    if not ok or not Rayfield then
        log("❌ Khong the tai Rayfield UI. Vui long kiem tra mang.")
        return
    end

    local Window = Rayfield:CreateWindow({
        Name = Config.Name .. " v" .. Config.Version,
        LoadingTitle = "Dang tai " .. Config.Name .. "...",
        LoadingSubtitle = "by " .. Config.Author,
        ConfigurationSaving = {
            Enabled = false,
        },
        KeySystem = false,
    })

    -- TAB KEY
    local KeyTab = Window:CreateTab("🔑 Key", nil)
    KeyTab:CreateSection("Xac thuc")
    KeyTab:CreateLabel("Nhap key de su dung script.")

    local keyInput = ""
    KeyTab:CreateInput({
        Name = "Nhap Key",
        PlaceholderText = "Nhap key tai day...",
        RemoveTextAfterFocusLost = false,
        Callback = function(text)
            keyInput = text
        end,
    })

    KeyTab:CreateButton({
        Name = "Xac nhan",
        Callback = function()
            if checkKey(keyInput) then
                KeyTab:CreateLabel("✅ Da xac thuc thanh cong!")
            else
                KeyTab:CreateLabel("❌ Key sai, thu lai!")
            end
        end,
    })

    -- TAB MAIN
    local MainTab = Window:CreateTab("🏠 Trang chinh", nil)
    MainTab:CreateSection("Thong tin")
    MainTab:CreateLabel("Phien ban: " .. Config.Version)
    MainTab:CreateLabel("Tac gia: " .. Config.Author)

    MainTab:CreateSection("Chuc nang mo phong")
    MainTab:CreateToggle({
        Name = "Bat che do Demo",
        CurrentValue = false,
        Flag = "DemoToggle",
        Callback = function(value)
            log("Demo toggle: " .. tostring(value))
        end,
    })

    MainTab:CreateButton({
        Name = "In log kiem tra",
        Callback = function()
            log("Nut kiem tra hoat dong!")
        end,
    })

    -- TAB ABOUT
    local AboutTab = Window:CreateTab("ℹ️ Gioi thieu", nil)
    AboutTab:CreateSection("Ve Zenko")
    AboutTab:CreateParagraph({
        Title = "Zenko Framework",
        Content = "Day la khung script hoc tap. Khong chua logic exploit hay auto-farm.",
    })
end

-- ==========================================
-- MAIN
-- ==========================================
local function main()
    log(string.format("Khoi dong %s v%s...", Config.Name, Config.Version))
    createUI()
end

-- Chay script
if task and task.spawn then
    task.spawn(main)
else
    coroutine.wrap(main)()
end
-- TAB KIRITO
local SkinTab = Window:CreateTab("⚔️ Kirito", nil)
SkinTab:CreateSection("Nhan vat Anime")
SkinTab:CreateParagraph({
    Title = "Kirito (SAO)",
    Content = "Black Swordsman",
})
Theme = "Ocean"
SkinTab:CreateImage({
    Image = "rbxassetid://13096621289", 
    ScaleType = Enum.ScaleType.Fit,
    Height = 200, 
})
