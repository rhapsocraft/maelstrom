local ControlUtils = {}

function ControlUtils.deadband(value, deadband)
    if value < deadband and value > -deadband then
        return 0
    else
        return value
    end
end

function ControlUtils.sign(num)
    return num > 0 and 1 or (num < 0 and -1 or 0)
end

function ControlUtils.pwm(value, clamp, current_time, _period)
    local period = _period or 0.1
    local time_in_period = current_time % period

    local magnitude = math.abs(value)
    magnitude = math.min(magnitude, clamp)
    local duty_cycle = magnitude /clamp

    local time_on = duty_cycle * period
    return time_in_period < time_on
end

return ControlUtils
