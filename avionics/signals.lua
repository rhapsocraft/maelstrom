local Signals = {}
Signals.__index = Signals

function Signals:new(rlink_bridge)
    local instance = setmetatable({}, self)
    
    instance.frequencies = {}
    instance.rlink_bridge = rlink_bridge

    return instance
end

function Signals:registerActionFrequencies(action, item1, item2)
    self.frequencies[action] = {item1, item2}
end

function Signals:emit(action, _strength)
    local strength = _strength or 15
    local freqs = self.frequencies[action]

    self.rlink_bridge.sendLinkSignal(freqs[1], freqs[2], strength)
end

function Signals:clear()
    for action, _ in pairs(self.frequencies)do
        self:emit(action, 0)
    end
end

return Signals