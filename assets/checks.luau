assert(folder,"Missing test folder")
local body=folder[bodyName]
local hat=hatName and folder[hatName]
assert(body:IsA("Model") and body.Humanoid:IsA("Humanoid") and body.Humanoid.RigType==Enum.HumanoidRigType.R15)
assert(body:FindFirstChildOfClass("BodyColors") and body.Head.AvatarPartScaleType.Value=="Classic")
assert(not body:FindFirstChildOfClass("Accessory") and body.Head:FindFirstChildOfClass("FaceControls"))
if hatName then assert(hat:IsA("Accessory") and hat.AccessoryType==Enum.AccessoryType.Hat and hat.Handle.HatAttachment) end
for n,v in {BodyHeightScale=1,BodyWidthScale=1,HeadScale=1,BodyTypeScale=0,BodyProportionScale=0} do local o=body.Humanoid:FindFirstChild(n) assert(not o or o.Value==v,n) end
local meshes,cages,joints,ids=0,0,0,0
local function uri(s)
 if s:match("^rbxassetid://[1-9]%d*") then ids+=1 elseif online then error("Missing permanent content ID "..s) end
end
for _,o in folder:GetDescendants() do
 assert(not o:IsA("LuaSourceContainer"))
 if o:IsA("BasePart") then assert(not o.Anchored,o.Name) end
 if o:IsA("MeshPart") then meshes+=1 uri(o.MeshId) uri(o.TextureID)
 elseif o:IsA("WrapTarget") then cages+=1 uri(o.CageMeshId)
 elseif o:IsA("Motor6D") then assert(o.Part0.Parent==body and o.Part1.Parent==body) joints+=1 end
end
assert(meshes==(hat and 16 or 15) and cages==15 and joints==15)
local function full()
__BODY__
end
local function head()
__HEAD__
end
local r={parts=15,cages=cages,joints=joints,ids=ids,body=full(),head=head()}
if hat then
 local svc=game:GetService("AvatarCreationService")
 local ok,pass,errors=pcall(svc.ValidateUGCAccessoryAsync,svc,nil,hat,hat.AccessoryType)
 r.hat=if not ok then "ERROR "..tostring(pass) elseif pass then "PASSED" else "FAILED "..table.concat(errors," / ")
end
r.passed=r.body=="PASSED" and r.head=="PASSED" and (not hat or r.hat=="PASSED")
return r
