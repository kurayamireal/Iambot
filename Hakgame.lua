-- FULL HAKGAME DEMO TEST SCRIPT 2026 - Anti-Kick + Parvus Aimbot/ESP + Toggle/Draggable Mobile

-- ========== PHẦN 1: ANTI-KICK BYPASS (Chống kick mạnh) ==========
getgenv().ED_AntiKick = {Enabled = true, SendNotifications = true, CheckCaller = true}

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local args = {...}
    local method = getnamecallmethod()
    
    if self == game.Players.LocalPlayer and (method == "Kick" or method == "kick") and ED_AntiKick.Enabled then
        if ED_AntiKick.SendNotifications then
            game:GetService("StarterGui"):SetCore("SendNotification", {
                Title = "Anti-Kick",
                Text = "Đã chặn kick thành công!",
                Duration = 3
            })
        end
        return
    end
    
    return oldNamecall(self, ...)
end)

setreadonly(mt, true)

print("✅ Anti-Kick bypass loaded - Chống hầu hết kick client-side 2026")

-- ========== PHẦN 2: LOAD PARVUS HUB (Aimbot + ESP Universal, team xanh/đỏ) ==========
-- Parvus là hub mạnh nhất universal hiện nay (update thường xuyên, silent aim, box ESP, tracer, health, name, team check)
-- Team mình: xanh lá / xanh dương, địch: đỏ (chỉnh trong GUI Parvus)

loadstring(game:HttpGet("https://raw.githubusercontent.com/AlexR32/Parvus/main/Loader.lua", true))()

wait(2)  -- Chờ Parvus load GUI (thường mất 1-3s)

-- ========== PHẦN 3: TOGGLE MENU BẰNG TOUCH MOBILE (chạm giữ góc phải dưới) ==========
local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")

local toggleState = true  -- Menu bắt đầu bật

local function toggleMenuFunc()
    -- Tìm GUI Parvus hoặc hakgame demo test
    local menuGui = nil
    for _, v in ipairs(pg:GetChildren()) do
        if v:IsA("ScreenGui") and (v.Name:lower():find("parvus") or v.Name:lower():find("hakgame") or v.Name:lower():find("demo") or v.Name:lower():find("test")) then
            menuGui = v
            break
        end
    end
    
    if menuGui then
        toggleState = not toggleState
        menuGui.Enabled = toggleState
        
        -- Nếu là Parvus (thường dùng .UI.Visible)
        if getgenv().Parvus and getgenv().Parvus.UI then
            getgenv().Parvus.UI.Visible = toggleState
        end
        
        print("Hakgame Demo Test Menu: " .. (toggleState and "BẬT" or "TẮT (Ẩn)"))
    else
        print("Không tìm thấy menu hakgame/Parvus! Kiểm tra PlayerGui.")
    end
end

-- Detect chạm giữ > 0.8s ở góc phải dưới
local touchStartTime = 0
UIS.TouchStarted:Connect(function(touch, processed)
    if processed then return end
    touchStartTime = tick()
end)

UIS.TouchEnded:Connect(function(touch, processed)
    if processed then return end
    local holdDuration = tick() - touchStartTime
    local pos = touch.Position
    local screen = workspace.CurrentCamera.ViewportSize
    
    if holdDuration >= 0.8 and pos.X >= screen.X * 0.75 and pos.Y >= screen.Y * 0.75 then
        toggleMenuFunc()
    end
end)

print("Toggle menu: Chạm giữ góc phải dưới màn hình để bật/tắt hakgame demo test")

-- ========== PHẦN 4: DRAGGABLE MENU (Kéo thả menu khắp màn hình) ==========
spawn(function()
    wait(4)  -- Chờ GUI load đầy đủ
    local mainFrame = nil
    
    -- Tìm Frame chính (Parvus thường là "Parvus" hoặc custom hakgame)
    for _, obj in ipairs(pg:GetDescendants()) do
        if obj:IsA("Frame") and (obj.Name:lower():find("parvus") or obj.Name:lower():find("hakgame") or obj.Name:lower():find("demo") or obj.Name:lower():find("test")) then
            mainFrame = obj
            break
        end
    end
    
    if not mainFrame then 
        print("Không tìm thấy Frame để draggable! Menu có thể không hỗ trợ kéo.")
        return 
    end
    
    local dragging = false
    local dragInput, dragStart, startPos
    
    mainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            mainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    print("Menu hakgame demo test đã draggable! Kéo từ phần trên menu để di chuyển khắp màn hình.")
end)

-- ========== HOÀN TẤT ==========
print("FULL SCRIPT HAKGAME DEMO TEST LOADED!")
print("Features: Anti-kick + Parvus Aimbot/ESP (team xanh/đỏ) + Toggle chạm giữ góc phải dưới + Draggable menu")
print("Vào game → Mở Parvus GUI (nếu không tự mở) → Combat/Visuals tab chỉnh team check, colors, FOV...")
print("Chơi acc phụ/private server thôi bro, ban wave 2026 đang mạnh lắm!")
