local PlayerStats = {}
function PlayerStats.Create(player, defaults)
 local folder = player:FindFirstChild('leaderstats')
 if not folder then
  folder = Instance.new('Folder')
  folder.Name = 'leaderstats'
  folder.Parent = player
 end
 for name, value in pairs(defaults) do
  assert(type(value) == 'number' and value % 1 == 0, 'Expected integer')
  if not folder:FindFirstChild(name) then
   local stat = Instance.new('IntValue')
   stat.Name = name
   stat.Value = value
   stat.Parent = folder
  end
 end
 return folder
end
function PlayerStats.Add(player, name, amount)
 local folder = player:FindFirstChild('leaderstats')
 local stat = folder and folder:FindFirstChild(name)
 assert(stat and stat:IsA('IntValue'), 'Unknown stat')
 assert(type(amount) == 'number' and amount % 1 == 0, 'Expected integer')
 stat.Value += amount
 return stat.Value
end
return PlayerStats
