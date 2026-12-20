local Cooldown = {}
Cooldown.__index = Cooldown
function Cooldown.new()
 return setmetatable({expires = {}}, Cooldown)
end
function Cooldown:Remaining(key)
 return math.max(0, (self.expires[key] or 0) - os.clock())
end
function Cooldown:Try(key, seconds)
 assert(type(seconds) == 'number' and seconds >= 0 and seconds < math.huge, 'Invalid duration')
 if self:Remaining(key) > 0 then return false end
 self.expires[key] = os.clock() + seconds
 return true
end
function Cooldown:Clear(key)
 self.expires[key] = nil
end
return Cooldown
