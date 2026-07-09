local current_package = ... --
local path_prefix = current_package:match("(.-)avionics%.controller$") or ""

local PID = require(path_prefix .. "modules.advanced_math.pid")

local Settings = {}
Settings.__index = Settings

local function validateSettings(settings_to_validate)
    assert(settings_to_validate.actions ~= nil, "Settings have no actions" )

    for action_k, _ in pairs(settings_to_validate.actions) do
        assert(settings_to_validate.actions[action_k].pid ~= nil, "Action `".. action_k .."` has no `pid` values")
    end
end

local function parseSettings(settings_to_parse)
    local ret = {
        actions = {}
    }

    -- Parse actions
    for k, action_settings in pairs(settings_to_parse.actions) do
        ret.actions[k] = { pid = PID:new(action_settings.pid_target or 0,
            action_settings.pid[1], action_settings.pid[2], action_settings.pid[3]
        )}
    end

    return ret
end

function Settings:new(new_settings)
    validateSettings(new_settings)

    local parsed_settings = parseSettings(new_settings)

    local instance = setmetatable({}, self)

    instance.settings = parsed_settings

    return instance
end

function Settings:getSetting(name)
    return self.settings[name]
end