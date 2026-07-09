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

return ControlUtils
