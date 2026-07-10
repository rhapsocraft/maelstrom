local current_package = ... --
local path_prefix = current_package:match("(.-)avionics%.profile$") or ""

local PID = require(path_prefix .. "modules.advanced_math.pid")

local Profile = {}
Profile.__index = Profile

local function validateProfile(profile_to_validate)
    assert(profile_to_validate.actions ~= nil, "Profile has no action settings" )

    for action_k, _ in pairs(profile_to_validate.actions) do
        assert(profile_to_validate.actions[action_k].pid ~= nil, "Action `".. action_k .."` has no `pid` values")
    end
end

local function parseProfile(profile_to_parse)
    local ret = {
        actions = {}
    }

    -- Parse actions
    for k, action_settings in pairs(profile_to_parse.actions) do
        local new_pid = PID.new(action_settings.pid_target or 0,
            action_settings.pid[1], action_settings.pid[2], action_settings.pid[3])

        new_pid:limitIntegral(-action_settings.pid.i_limit, action_settings.pid.i_limit)

        ret.actions[k] = {
            pid = new_pid,
            pwm = action_settings.pwm
        }
    end

    return ret
end

function Profile:new(new_profile)
    validateProfile(new_profile)

    local parsed_profile = parseProfile(new_profile)
    local instance = setmetatable({}, self)

    instance.profile = parsed_profile

    return instance
end

function Profile:getActionSetting(key)
    return self.profile.actions[key]
end

return Profile