-- Server only. No session locking; use atomic updates for shared records.
local Service = game:GetService('DataStoreService')
local DataStore = {}
DataStore.__index = DataStore
function DataStore.new(name)
 return setmetatable({store = Service:GetDataStore(name)}, DataStore)
end
function DataStore:Load(userId)
 return pcall(function()
  return self.store:GetAsync(tostring(userId))
 end)
end
function DataStore:Update(userId, transform)
 return pcall(function()
  return self.store:UpdateAsync(tostring(userId), transform)
 end)
end
function DataStore:Save(userId, data)
 return self:Update(userId, function() return data end)
end
return DataStore
