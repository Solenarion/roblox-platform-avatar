local bodyId,hatId=0,0
assert(bodyId>0 and (not hatName or hatId>0),"Set development model IDs first")
local folder=Instance.new("Folder") folder.Name="READY_"..bodyName
assert(not workspace:FindFirstChild(folder.Name))
local function get(id,n,class)
 local wrap=game:GetService("AssetService"):LoadAssetAsync(id)
 local o=wrap:FindFirstChild(n) or wrap:GetChildren()[1]
 assert(o and o:IsA(class))
 for _,v in o:GetDescendants() do assert(not v:IsA("LuaSourceContainer")) end
 o.Name=n o.Parent=folder wrap:Destroy()
end
get(bodyId,bodyName,"Model")
if hatName then get(hatId,hatName,"Accessory") end
folder[bodyName]:PivotTo(CFrame.new(24,4,0))
if hatName then local p=folder[hatName].Handle p.CFrame=folder[bodyName].Head.CFrame*CFrame.new(3,0,0)*folder[bodyName].Head.HatAttachment.CFrame*p.HatAttachment.CFrame:Inverse() end
folder.Parent=workspace
game:GetService("ChangeHistoryService"):SetWaypoint(folder.Name)
return folder:GetFullName()
