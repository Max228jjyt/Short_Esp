local P=game.Players
local C=game.CoreGui
local S=Instance.new("Folder",C)
S.Name="ESP"

local function ESP(p)
    local h=Instance.new("Highlight",S)
    h.Name=p.Name
    h.FillTransparency=1
    h.OutlineColor=Color3.new(1,1,1)
    h.OutlineTransparency=0
    h.DepthMode="AlwaysOnTop"
    h.FillColor=Color3.new(0,0,0)
    p.CharacterAdded:Connect(function(c) h.Adornee=c end)
    if p.Character then h.Adornee=p.Character end
end

P.PlayerAdded:Connect(ESP)
for _,p in ipairs(P:GetPlayers()) do ESP(p) end
P.PlayerRemoving:Connect(function(p) if S:FindFirstChild(p.Name) then S[p.Name]:Destroy() end end)
