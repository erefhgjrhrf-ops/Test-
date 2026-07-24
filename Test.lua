-- کارپێکردنی سکریپتی سەرەکی Speed Hub X
task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", true))()
    end)
end)

-- گۆڕینی ناوەکان بۆ Sigma Hub و گۆڕینی تەواوی بەشەکانی دیسکۆرد بۆ تیکتۆک
task.spawn(function()
    local CoreGui = game:GetService("CoreGui")
    local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    while task.wait(0.3) do
        pcall(function()
            for _, container in ipairs({CoreGui, playerGui}) do
                for _, v in pairs(container:GetDescendants()) do
                    if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
                        local t = v.Text
                        if t then
                            local lowerT = string.lower(t)
                            if string.find(lowerT, "speed hub") or string.find(lowerT, "nova hub") then
                                v.Text = "Sigma Hub"
                            elseif string.find(lowerT, "discord") or string.find(lowerT, "invite") then
                                if string.find(lowerT, "join") then
                                    v.Text = "TikTok"
                                else
                                    v.Text = "tiktok.com/@e68a4"
                                end
                            elseif string.find(lowerT, "reset config") then
                                if v.Parent and v.Parent:IsA("GuiObject") then
                                    v.Parent.Visible = false
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)
