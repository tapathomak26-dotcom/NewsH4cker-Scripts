-- ============================================
-- ULTIMATE BACKDOOR SCANNER
-- ПОИСК БЭКДОРОВ В ЛЮБЫХ ИГРАХ
-- ============================================

print("🔍 ЗАПУСК СКАНЕРА БЭКДОРОВ...")

-- ============================================
-- ОСНОВНОЙ СКАНЕР
-- ============================================
local BackdoorScanner = {}

-- КЛЮЧЕВЫЕ СЛОВА ДЛЯ ПОИСКА
local keywords = {
    "admin", "backdoor", "command", "remote", "execute", 
    "run", "script", "god", "kill", "ban", "kick",
    "teleport", "tp", "give", "add", "remove", "set",
    "load", "exec", "cmd", "control", "manage", "owner",
    "developer", "test", "debug", "hidden", "secret",
    "fly", "speed", "jump", "godmode", "invisible"
}

-- ============================================
-- 1. ПОИСК В ReplicatedStorage
-- ============================================
function BackdoorScanner.scanReplicatedStorage()
    print("📁 СКАНИРУЮ ReplicatedStorage...")
    local found = {}
    local rs = game:GetService("ReplicatedStorage")
    
    for _, obj in pairs(rs:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "ReplicatedStorage",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 2. ПОИСК В ServerScriptService
-- ============================================
function BackdoorScanner.scanServerScriptService()
    print("📁 СКАНИРУЮ ServerScriptService...")
    local found = {}
    local sss = game:GetService("ServerScriptService")
    
    for _, obj in pairs(sss:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") or obj:IsA("LocalScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "ServerScriptService",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 3. ПОИСК В Workspace
-- ============================================
function BackdoorScanner.scanWorkspace()
    print("📁 СКАНИРУЮ Workspace...")
    local found = {}
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "Workspace",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 4. ПОИСК В ServerStorage
-- ============================================
function BackdoorScanner.scanServerStorage()
    print("📁 СКАНИРУЮ ServerStorage...")
    local found = {}
    local ss = game:GetService("ServerStorage")
    
    for _, obj in pairs(ss:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "ServerStorage",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 5. ПОИСК В Lighting
-- ============================================
function BackdoorScanner.scanLighting()
    print("📁 СКАНИРУЮ Lighting...")
    local found = {}
    local lighting = game:GetService("Lighting")
    
    for _, obj in pairs(lighting:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "Lighting",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 6. ПОИСК В Players
-- ============================================
function BackdoorScanner.scanPlayers()
    print("📁 СКАНИРУЮ Players...")
    local found = {}
    local players = game:GetService("Players")
    
    for _, obj in pairs(players:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") or obj:IsA("LocalScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "Players",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 7. ПОИСК В ЧАТЕ
-- ============================================
function BackdoorScanner.scanChat()
    print("📁 СКАНИРУЮ Chat...")
    local found = {}
    local chat = game:GetService("Chat")
    
    for _, obj in pairs(chat:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") then
            local name = obj.Name:lower()
            for _, keyword in pairs(keywords) do
                if name:find(keyword) then
                    table.insert(found, {
                        Name = obj.Name,
                        Class = obj.ClassName,
                        Path = "Chat",
                        Object = obj
                    })
                    break
                end
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 8. ПОИСК ПО КОДУ (СОДЕРЖАНИЕ СКРИПТОВ)
-- ============================================
function BackdoorScanner.scanScriptContent()
    print("📁 СКАНИРУЮ СОДЕРЖАНИЕ СКРИПТОВ...")
    local found = {}
    local contentKeywords = {
        "RemoteEvent", "RemoteFunction", "FireServer", "InvokeServer",
        "getfenv", "setfenv", "loadstring", "game:HttpGet",
        "pcall", "spawn", "require", "getrenv", "getgenv",
        "syn", "krnl", "script", "execute", "run"
    }
    
    for _, obj in pairs(game:GetDescendants()) do
        if obj:IsA("Script") or obj:IsA("ModuleScript") or obj:IsA("LocalScript") then
            if obj:IsA("ModuleScript") or obj:IsA("Script") or obj:IsA("LocalScript") then
                pcall(function()
                    local code = obj:GetFullName()
                    for _, keyword in pairs(contentKeywords) do
                        if code:find(keyword) then
                            table.insert(found, {
                                Name = obj.Name,
                                Class = obj.ClassName,
                                Path = "Содержит: " .. keyword,
                                Object = obj
                            })
                            break
                        end
                    end
                end)
            end
        end
    end
    
    print("✅ НАЙДЕНО: " .. #found .. " бэкдоров")
    return found
end

-- ============================================
-- 9. ПОЛНОЕ СКАНИРОВАНИЕ
-- ============================================
function BackdoorScanner.fullScan()
    print("")
    print("========================================")
    print("🔍 ПОЛНОЕ СКАНИРОВАНИЕ БЭКДОРОВ")
    print("========================================")
    print("")
    
    local allFound = {}
    
    -- Сканируем всё
    local results = {
        BackdoorScanner.scanReplicatedStorage(),
        BackdoorScanner.scanServerScriptService(),
        BackdoorScanner.scanWorkspace(),
        BackdoorScanner.scanServerStorage(),
        BackdoorScanner.scanLighting(),
        BackdoorScanner.scanPlayers(),
        BackdoorScanner.scanChat(),
        BackdoorScanner.scanScriptContent()
    }
    
    -- Объединяем результаты
    for _, result in pairs(results) do
        for _, item in pairs(result) do
            table.insert(allFound, item)
        end
    end
    
    print("")
    print("========================================")
    print("📊 РЕЗУЛЬТАТЫ СКАНИРОВАНИЯ")
    print("========================================")
    print("")
    print("🔥 ВСЕГО НАЙДЕНО: " .. #allFound)
    print("")
    
    if #allFound == 0 then
        print("⚠️ БЭКДОРОВ НЕ НАЙДЕНО!")
        print("💡 Попробуй использовать ручной поиск:")
        print("   for _, v in pairs(game:GetDescendants()) do print(v.Name) end")
    else
        -- Выводим результаты по категориям
        local categories = {}
        for _, item in pairs(allFound) do
            if not categories[item.Path] then
                categories[item.Path] = {}
            end
            table.insert(categories[item.Path], item)
        end
        
        for path, items in pairs(categories) do
            print("📁 " .. path .. ": " .. #items .. " шт.")
            for _, item in pairs(items) do
                print("   🔹 " .. item.Name .. " (" .. item.Class .. ")")
            end
            print("")
        end
        
        -- Создаем удобные функции для использования
        print("✅ СОЗДАЮ ФУНКЦИИ ДЛЯ ИСПОЛЬЗОВАНИЯ...")
        
        -- Собираем все Remote
        local remotes = {}
        for _, item in pairs(allFound) do
            if item.Object:IsA("RemoteEvent") or item.Object:IsA("RemoteFunction") then
                table.insert(remotes, item.Object)
            end
        end
        
        -- Функция для теста
        function BackdoorScanner.testAll()
            print("🧪 ТЕСТИРУЮ ВСЕ REMOTE...")
            for _, remote in pairs(remotes) do
                pcall(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer("test")
                        print("✅ " .. remote.Name .. " - РАБОТАЕТ!")
                    elseif remote:IsA("RemoteFunction") then
                        local result = remote:InvokeServer("test")
                        print("✅ " .. remote.Name .. " - РАБОТАЕТ! Ответ: " .. tostring(result))
                    end
                end)
            end
        end
        
        -- Функция для килла всех
        function BackdoorScanner.killAll()
            print("💀 УБИВАЮ ВСЕХ...")
            for _, remote in pairs(remotes) do
                pcall(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer("kill", "All")
                        remote:FireServer("killall")
                        remote:FireServer("All")
                    end
                end)
            end
        end
        
        -- Функция для телепорта всех
        function BackdoorScanner.teleportAll()
            local player = game.Players.LocalPlayer
            local char = player.Character
            if not char then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            
            print("📍 ТЕЛЕПОРТИРУЮ ВСЕХ...")
            for _, remote in pairs(remotes) do
                pcall(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer("teleport", root.CFrame)
                        remote:FireServer("tp", "All", root.CFrame)
                        remote:FireServer("All", root.CFrame)
                    end
                end)
            end
        end
        
        -- Выводим информацию
        print("")
        print("🔥 ДОСТУПНЫЕ ФУНКЦИИ:")
        print("  BackdoorScanner.testAll() - проверить все Remote")
        print("  BackdoorScanner.killAll() - убить всех")
        print("  BackdoorScanner.teleportAll() - телепортировать всех")
        print("")
        print("💡 ИЛИ ИСПОЛЬЗУЙ ВРУЧНУЮ:")
        for _, remote in pairs(remotes) do
            print("  " .. remote.ClassName .. ": " .. remote.Name)
        end
    end
    
    print("")
    print("========================================")
    print("✅ СКАНИРОВАНИЕ ЗАВЕРШЕНО!")
    print("========================================")
    
    return allFound
end

-- ============================================
-- АВТОЗАПУСК
-- ============================================
-- Добавляем в глобальное пространство
_G.BackdoorScanner = BackdoorScanner

-- ЗАПУСКАЕМ СКАНИРОВАНИЕ
local results = BackdoorScanner.fullScan()

print("")
print("🔥 ИСПОЛЬЗУЙ КОМАНДЫ:")
print("  BackdoorScanner.testAll() - протестировать")
print("  BackdoorScanner.killAll() - убить всех")
print("  BackdoorScanner.teleportAll() - телепортировать")
