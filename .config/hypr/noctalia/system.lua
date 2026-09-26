local function noctalia_nightlight_enabled(path)
    path = path or (os.getenv("HOME") .. "/.local/state/noctalia/settings.toml")

    local file, err = io.open(path, "r")
    if not file then
        return nil, err
    end

    local section
    local enabled

    for line in file:lines() do
        -- Remove simple TOML comments.
        local gsubline = line:gsub("%s*#.*$", "")

        -- Track the current TOML table.
        local new_section = gsubline:match("^%s*%[([^%]]+)%]%s*$")
        if new_section then
            section = new_section
        elseif section == "nightlight" then
            local key, value = gsubline:match("^%s*([%w_%-]+)%s*=%s*(.-)%s*$")

            if key == "enabled" then
                value = value:lower()

                if value == "true" then
                    enabled = true
                elseif value == "false" then
                    enabled = false
                end
            end
        end
    end

    file:close()

    if enabled == nil then
        return nil, "nightlight.enabled was not found"
    end

    return enabled
end

return {
    nightlight_enabled = noctalia_nightlight_enabled
}