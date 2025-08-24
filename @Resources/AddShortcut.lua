function Initialize()
end

function AddShortcut(filePath)
    if filePath and filePath ~= "" then
        -- Находим первый свободный слот
        local freeSlot = nil
        for i = 1, 12 do
            local currentPath = SKIN:GetVariable('Shortcut' .. i .. 'Path')
            if not currentPath or currentPath == "" then
                freeSlot = i
                break
            end
        end
        
        if freeSlot then
            -- Извлекаем имя файла без пути
            local fileName = string.match(filePath, "[^\\]+$")
            local nameWithoutExt = string.match(fileName, "(.+)%..+$") or fileName
            
            -- Сохраняем в переменные
            SKIN:Bang('!WriteKeyValue', 'Variables', 'Shortcut' .. freeSlot .. 'Path', filePath, '#@#Variables.inc')
            SKIN:Bang('!WriteKeyValue', 'Variables', 'Shortcut' .. freeSlot .. 'Name', nameWithoutExt, '#@#Variables.inc')
            
            -- Обновляем скин
            SKIN:Bang('!Refresh')
        else
            SKIN:Bang('!Log', 'Все слоты заняты! Максимум 12 программ.')
        end
    end
end

function Update()
    return 0
end