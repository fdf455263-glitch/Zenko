-- Zenko Framework v1.0.0
-- Author: anhnhat
-- Note: Day la script mo phong, khong tuong tac voi Blox Fruits that.

local Config = {
    Name    = "Zenko",
    Version = "1.0.0",
    Author  = "anhnhat",
    Key     = "anhnhatdeptrai","anhnhatdz",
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

    _G.ZenkoWindow = Rayfield:CreateWindow({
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
                KeyTab:CreateLabel("✅ OK KEY ĐC RỒI")
            else
                KeyTab:CreateLabel("❌ ĐM KEY SAI")
            end
        end,
    })

    -- TAB MAIN
    -- ==========================================
-- TẠO LOGO ZENKO (HOA ANH ĐÀO)
-- ==========================================
local function createLogo()
    local player = game:GetService("Players").LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "ZenkoLogo"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local logoButton = Instance.new("TextButton")
    logoButton.Name = "LogoButton"
    logoButton.Size = UDim2.new(0, 50, 0, 50)
    logoButton.Position = UDim2.new(0, 20, 0, 20) -- Góc trên cùng bên trái
    logoButton.BackgroundColor3 = Color3.fromRGB(255, 192, 203) -- Màu hồng phấn (hoa anh đào)
    logoButton.BackgroundTransparency = 0.2
    logoButton.Text = "Z"
    logoButton.TextColor3 = Color3.fromRGB(255, 255, 255) -- Chữ màu trắng
    logoButton.TextSize = 30
    logoButton.Font = Enum.Font.GothamBold
    logoButton.Parent = screenGui

    -- Bo tròn góc (tạo hình tròn)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = logoButton

    -- Thêm họa tiết hoa anh đào (dùng Emoji)
    local flowerText = Instance.new("TextLabel")
    flowerText.Size = UDim2.new(1, 0, 1, 0)
    flowerText.BackgroundTransparency = 1
    flowerText.Text = "🌸" 
    flowerText.TextSize = 35
    flowerText.TextTransparency = 0.5 -- Làm mờ hoa để không đè lên chữ Z
    flowerText.Parent = logoButton

    -- Logic ẩn/hiện Menu Rayfield
    local isHidden = false
    logoButton.MouseButton1Click:Connect(function()
        isHidden = not isHidden
        
        -- Lưu ý: Biến "Window" phải được khai báo toàn cục (global) ở trên thì code này mới nhận diện được.
        if _G.ZenkoWindow then
            _G.ZenkoWindow:Toggle(isHidden) -- Hàm ẩn/hiện của Rayfield
        end
        
        -- Hiệu ứng đổi màu khi bấm
        if isHidden then
            logoButton.BackgroundColor3 = Color3.fromRGB(255, 105, 180) -- Hồng đậm hơn khi tắt
        else
            logoButton.BackgroundColor3 = Color3.fromRGB(255, 192, 203) -- Hồng phấn khi bật
        end
    end)
    end
= Window:CreateTab("🏠 Trang chinh", nil)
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
