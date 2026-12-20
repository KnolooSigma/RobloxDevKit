local Inventory = {}
Inventory.__index = Inventory
function Inventory.new()
 return setmetatable({items = {}}, Inventory)
end
local function validate(item, amount)
 assert(type(item) == 'string' and #item > 0, 'Invalid item')
 assert(type(amount) == 'number' and amount > 0 and amount % 1 == 0, 'Invalid amount')
end
function Inventory:Count(item)
 return self.items[item] or 0
end
function Inventory:Add(item, amount)
 validate(item, amount)
 self.items[item] = self:Count(item) + amount
end
function Inventory:Remove(item, amount)
 validate(item, amount)
 local count = self:Count(item)
 if count < amount then return false end
 self.items[item] = if count == amount then nil else count - amount
 return true
end
function Inventory:Snapshot()
 return table.clone(self.items)
end
return Inventory
