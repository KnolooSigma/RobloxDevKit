local TweenService = game:GetService('TweenService')
local UIAnimator = {}
function UIAnimator.Tween(object, properties, duration)
 local tween = TweenService:Create(object, TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
 tween:Play()
 return tween
end
function UIAnimator.Scale(gui, scale, duration)
 local component = gui:FindFirstChildOfClass('UIScale')
 if not component then
  component = Instance.new('UIScale')
  component.Parent = gui
 end
 return UIAnimator.Tween(component, {Scale = scale}, duration)
end
return UIAnimator
