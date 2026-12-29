local m=folder[bodyName]
do local p=Instance.new("Part") p.Size=Vector3.new(100,1,100) p.Anchored=true p.Name="TestFloor" p.Position=Vector3.new(0,-.5,0) p.Parent=workspace end
local h=m.Humanoid local r=m.HumanoidRootPart
r.Anchored=false r:SetNetworkOwner(nil)
task.wait(.8)
local start=r.Position
h:MoveTo(start+Vector3.new(0,0,12))
local gap=0 local high=0 local err=0 local count=0
for i=1,60 do
 if i==12 then h:ChangeState(Enum.HumanoidStateType.Jumping) end
 task.wait(.04)
 if hatName then gap=math.max(gap,(m[hatName].Handle.HatAttachment.WorldPosition-m.Head.HatAttachment.WorldPosition).Magnitude) end
 high=math.max(high,r.Position.Y-start.Y)
 count=0
 for _,j in m:GetDescendants() do if j:IsA("Motor6D") then count+=1 err=math.max(err,((j.Part0.CFrame*j.C0*j.Transform).Position-(j.Part1.CFrame*j.C1).Position).Magnitude) end end
end
return {gap=gap,start=tostring(start),finish=tostring(r.Position),jump=high,hp=h.Health,joints=count,errorStuds=err,state=tostring(h:GetState())}
