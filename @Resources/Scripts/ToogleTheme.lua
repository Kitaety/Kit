function Initialize()
end

function ToogleTheme()
    local configPath = SKIN:GetVariable('@') .. 'Common\\UserVariables.inc'
    local currentTheme = SKIN:GetVariable('Theme')
    
    local nextTheme = "Dark"
    if string.lower(currentTheme) == "dark" then
        nextTheme = "Light"
    end

    print('pathToConfig' .. configPath)
    SKIN:Bang("!WriteKeyValue", "Variables", "Theme", nextTheme, configPath)
    SKIN:Bang("!Refresh", "*")
end