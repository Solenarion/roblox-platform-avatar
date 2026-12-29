-- Intentional manual gate. Only fill in after consent for this exact development asset.
local approvedCreator,approvedUniverse=0,0
local targetName=""
local user=game:GetService("StudioService"):GetUserId()
assert(approvedCreator>0 and user==approvedCreator and approvedUniverse>0 and game.GameId==approvedUniverse)
assert(game.CreatorType==Enum.CreatorType.User and game.CreatorId==user,"Use a user-owned test experience")
assert(targetName==bodyName or targetName==hatName)
local target=folder[targetName]
assert(target:IsA("Model") or target:IsA("Accessory"))
for _,o in target:GetDescendants() do assert(not o:IsA("LuaSourceContainer")) end
local c=game:GetService("AssetService"):CreatePlatformContentAsync(target,Enum.AssetType.Model,{Name=targetName,CreatorId=user,CreatorType=Enum.AssetCreatorType.User,IsPackage=false})
print("Development asset",targetName,c.Uri)
return c.Uri
