local current_package = ... --
local path_prefix = current_package:match("(.-)avionics%.controller$") or ""

local State = require(path_prefix .. "avionics.state")

local Controller = {}
Controller.__index = Controller

function Controller:new(profile)
    local instance = setmetatable({}, self)

    instance.current_state = State:new()
    instance.desired_state = State:new()
    instance.profile = profile
    instance.last_time = nil
    instance.pids = {}

    return instance
end

function Controller:setCurrentState(newState)
    self.current_state:update(newState)
end

function Controller:setDesiredState(newState)
    self.desired_state:update(newState)
end

function Controller:getCorrections(delta_time)
    local corrections = {}

    for action_key, desired_state_value in pairs(self.desired_state:get()) do
        local actionSettings = self.profile:getActionSetting(action_key)

        if actionSettings then
            local calculateError = actionSettings.calculateError
            local current_state_value = self.current_state:get()[action_key]

            local pid = actionSettings.pid
            local current_error = calculateError and calculateError(desired_state_value, current_state_value)
                                    or (desired_state_value - current_state_value)

            corrections[action_key] = pid:step(current_error, delta_time)
        end
    end

    return corrections
end

function Controller:tick(fn)
    local current_time = os.clock()
    local delta_time = current_time - (self.last_time or current_time)
    self.last_time = current_time
    
    local corrections = self:getCorrections(delta_time)

    fn(delta_time, corrections, self.profile)
end

return Controller
