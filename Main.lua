-- ==================== PART 2: TÍNH NĂNG ====================

CreateToggle("ESP Players", function(state)
    ESPPlayers = state
    if state then
        task.spawn(function()
            while ESPPlayers do
                for _, player in ipairs(Players:GetPlayers()) do
                    if player \~= LocalPlayer and player.Character then
                        local char = player.Character
                        if not char:FindFirstChild("ESP_P") then
                            local h = Instance.new("Highlight")
                            h.Name = "ESP_P"
                            h.FillColor = Color3.fromRGB(0, 255, 120)
                            h.OutlineColor = Color3.fromRGB(255, 255, 255)
                            h.FillTransparency = 0.5
                            h.Parent = char
                        end
                    end
                end
                task.wait(0.6)
            end
            for _, player in ipairs(Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("ESP_P") then
                    player.Character.ESP_P:Destroy()
                end
            end
        end)
    end
end)

CreateToggle("ESP Guards (Đỏ)", function(state)
    ESPGuards = state
    if state then
        task.spawn(function()
            while ESPGuards do
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
                        if not obj:FindFirstChild("ESP_Guard") then
                            local h = Instance.new("Highlight")
                            h.Name = "ESP_Guard"
                            h.FillColor = Color3.fromRGB(255, 50, 50)
                            h.OutlineColor = Color3.fromRGB(255, 200, 0)
                            h.FillTransparency = 0.5
                            h.Parent = obj
                        end
                    end
                end
                task.wait(1)
            end
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:FindFirstChild("ESP_Guard") then obj.ESP_Guard:Destroy() end
            end
        end)
    end
end)

CreateToggle("ESP Items", function(state)
    ESPItems = state
    if state then
        task.spawn(function()
            while ESPItems do
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("Tool") or (obj:IsA("Part") and (obj.Name:lower():find("key") or obj.Name:lower():find("card") or obj.Name:lower():find("crowbar"))) then
                        if not obj:FindFirstChild("ESP_Item") then
                            local h = Instance.new("Highlight")
                            h.Name = "ESP_Item"
                            h.FillColor = Color3.fromRGB(255, 220, 0)
                            h.OutlineColor = Color3.fromRGB(255, 255, 255)
                            h.FillTransparency = 0.3
                            h.Parent = obj
                        end
                    end
                end
                task.wait(1.5)
            end
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:FindFirstChild("ESP_Item") then obj.ESP_Item:Destroy() end
            end
        end)
    end
end)

CreateToggle("Speed Boost (x3)", function(state)
    SpeedEnabled = state
    if state then
        task.spawn(function()
            while SpeedEnabled do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid.WalkSpeed = 50
                end
                task.wait(0.2)
            end
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = 16
            end
        end)
    end
end)

CreateToggle("Noclip", function(state)
    NoclipEnabled = state
    if state then
        task.spawn(function()
            while NoclipEnabled do
                if LocalPlayer.Character then
                    for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                        if part:IsA("BasePart") then part.CanCollide = false end
                    end
                end
                task.wait(0.1)
            end
            if LocalPlayer.Character then
                for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = true end
                end
            end
        end)
    end
end)

CreateToggle("Infinite Jump", function(state)
    InfiniteJump = state
end)

UserInputService.JumpRequest:Connect(function()
    if InfiniteJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

CreateToggle("Infinite Stamina", function(state)
    InfiniteStamina = state
    if state then
        task.spawn(function()
            while InfiniteStamina do
                if LocalPlayer.Character then
                    for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                        if v:IsA("NumberValue") and v.Name:lower():find("stamina") then v.Value = 100 end
                    end
                end
                task.wait(0.3)
            end
        end)
    end
end)

CreateToggle("Infinite Sprint", function(state)
    InfiniteSprint = state
    if state then
        task.spawn(function()
            while InfiniteSprint do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid.WalkSpeed = 50
                end
                task.wait(0.2)
            end
        end)
    end
end)

CreateToggle("JumpPower Boost", function(state)
    JumpPowerBoost = state
    if state then
        task.spawn(function()
            while JumpPowerBoost do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid.JumpPower = 80
                end
                task.wait(0.3)
            end
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.JumpPower = 50
            end
        end)
    end
end)

CreateToggle("Disable Ragdoll", function(state)
    DisableRagdoll = state
    if state then
        task.spawn(function()
            while DisableRagdoll do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    local hum = LocalPlayer.Character.Humanoid
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
                end
                task.wait(0.4)
            end
        end)
    end
end)

CreateToggle("Auto Pick Item", function(state)
    AutoPickItem = state
    if state then
        task.spawn(function()
            while AutoPickItem do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = LocalPlayer.Character.HumanoidRootPart
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                            if (obj.Handle.Position - hrp.Position).Magnitude < 15 then
                                obj.Parent = LocalPlayer.Backpack
                            end
                        end
                    end
                end
                task.wait(0.8)
            end
        end)
    end
end)

CreateToggle("No Fall Damage", function(state)
    NoFallDamage = state
    if state then
        task.spawn(function()
            while NoFallDamage do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                end
                task.wait(0.5)
            end
        end)
    end
end)

CreateToggle("Hitbox Expander (Guard)", function(state)
    HitboxEnabled = state
    if state then
        task.spawn(function()
            while HitboxEnabled do
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and not Players:GetPlayerFromCharacter(obj) then
                        local root = obj:FindFirstChild("HumanoidRootPart")
                        if root then
                            root.Size = Vector3.new(12, 12, 12)
                            root.Transparency = 0.7
                            root.CanCollide = false
                        end
                    end
                end
                task.wait(1)
            end
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Model") and obj:FindFirstChild("HumanoidRootPart") then
                    local root = obj.HumanoidRootPart
                    if root.Size.X > 5 then
                        root.Size = Vector3.new(2, 2, 1)
                        root.Transparency = 0
                    end
                end
            end
        end)
    end
end)

CreateToggle("Fullbright (Sáng)", function(state)
    FullbrightEnabled = state
    if state then
        task.spawn(function()
            while FullbrightEnabled do
                Lighting.FogEnd = 100000
                Lighting.Brightness = 2
                Lighting.GlobalShadows = false
                task.wait(0.5)
            end
        end)
    else
        Lighting.FogEnd = 1000
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
    end
end)

CreateToggle("God Mode (Bất tử)", function(state)
    GodModeEnabled = state
    if state then
        task.spawn(function()
            while GodModeEnabled do
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                    local hum = LocalPlayer.Character.Humanoid
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                    if hum.Health < hum.MaxHealth then
                        hum.Health = hum.MaxHealth
                    end
                end
                task.wait(0.3)
            end
        end)
    end
end)

print("TNghiane Hub v1.4 loaded successfully!")
