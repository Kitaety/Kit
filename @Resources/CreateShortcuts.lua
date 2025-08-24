function Initialize()
    shortcutCount = 0
end

function Update()
    local skin = SKIN:GetMeter('Background')
    local width = tonumber(skin:GetOption('W'))
    
    for i = 1, 12 do
        local path = SKIN:GetVariable('Shortcut'..i..'Path')
        local name = SKIN:GetVariable('Shortcut'..i..'Name')
        
        if path and path ~= '' then
            shortcutCount = shortcutCount + 1
            
            -- Создаем иконку
            SKIN:Bang('!SetOption', 'Icon'..i, 'Meter', 'Image')
            SKIN:Bang('!SetOption', 'Icon'..i, 'ImageName', path)
            SKIN:Bang('!SetOption', 'Icon'..i, 'X', 20)
            SKIN:Bang('!SetOption', 'Icon'..i, 'Y', 60 + (80 * (i-1)))
            SKIN:Bang('!SetOption', 'Icon'..i, 'W', 32)
            SKIN:Bang('!SetOption', 'Icon'..i, 'H', 32)
            SKIN:Bang('!SetOption', 'Icon'..i, 'LeftMouseUpAction', '["'..path..'"]')
            SKIN:Bang('!SetOption', 'Icon'..i, 'Hidden', 0)
            
            -- Создаем текст
            local displayName = name
            if not displayName or displayName == '' then
                displayName = 'Программа '..i
            end
            
            SKIN:Bang('!SetOption', 'Text'..i, 'Meter', 'String')
            SKIN:Bang('!SetOption', 'Text'..i, 'Text', displayName)
            SKIN:Bang('!SetOption', 'Text'..i, 'X', 60)
            SKIN:Bang('!SetOption', 'Text'..i, 'Y', 65 + (80 * (i-1)))
            SKIN:Bang('!SetOption', 'Text'..i, 'FontFace', 'Segoe UI')
            SKIN:Bang('!SetOption', 'Text'..i, 'FontSize', '10')
            SKIN:Bang('!SetOption', 'Text'..i, 'FontColor', '255,255,255,225')
            SKIN:Bang('!SetOption', 'Text'..i, 'AntiAlias', '1')
            SKIN:Bang('!SetOption', 'Text'..i, 'LeftMouseUpAction', '["'..path..'"]')
            SKIN:Bang('!SetOption', 'Text'..i, 'Hidden', 0)
        else
            SKIN:Bang('!SetOption', 'Icon'..i, 'Hidden', 1)
            SKIN:Bang('!SetOption', 'Text'..i, 'Hidden', 1)
        end
    end
    
    return shortcutCount
end