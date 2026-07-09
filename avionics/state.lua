local State = {}
State.__index = State

function State:new()
    local instance = setmetatable({}, self)

    instance.state = {}

    return instance
end

function State:update(newState)
    for k, v in pairs(newState) do
        self.state[k] = v
    end
end

function State:get()
    return self.state
end

return State