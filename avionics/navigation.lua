local Navigation = {}
Navigation.__index = Navigation

function Navigation:new(profile)
    local instance = setmetatable({}, self)

    instance.heading = quaternion:new()
    instance.target_bearing = {}
    instance.profile = profile

    return instance
end

function Navigation:getTargetHeading()

end

return Navigation