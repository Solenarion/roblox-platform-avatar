local A=game:GetService("AssetService")
local E=game:GetService("EncodingService")
local function data(key)
 local t={__DATA__}
 return E:DecompressBuffer(E:Base64Decode(buffer.fromstring(table.concat(t))),Enum.CompressionAlgorithm.Zstd)
end
local D=game.HttpService:JSONDecode(buffer.tostring(data("block")))
D=game.HttpService:JSONDecode(string.gsub(game.HttpService:JSONEncode(D),"DynamicHead","FaceBase"))
for n,d in D.parts do
 local v=d[2].v
 if n=="UpperTorso" then for _,i in {85,135} do v[i][3]+=.002 end
 elseif n:find("Foot") then v[64][3]-=.002
 elseif n=="Head" then v[20][3]-=.025 v[22][2]-=.005 v[24][2]+=.005 end
end
local function vec(t) return Vector3.new(unpack(t)) end
local function mesh(g,name)
 local a=A:CreateEditableMesh()
 local v,u={},{}
 for i,x in g.v do v[i]=a:AddVertex(vec(x)) end
 local extent=a:GetSize()
 for _,f in g.f do
  local id=a:AddTriangle(v[f[1]],v[f[2]],v[f[3]])
  local ids={}
  if name then
   local x,y,z=vec(g.v[f[1]]),vec(g.v[f[2]]),vec(g.v[f[3]])
   local norm=(y-x):Cross(z-x)
   local side=math.abs(norm.X)>math.abs(norm.Z)
   local lo,hi=-extent/2,extent/2
   for k=1,3 do
    local i=f[k] local q=vec(g.v[i])
    local p=Vector2.new(.02+.96*((side and q.Z or q.X)/(side and (hi.Z-lo.Z) or (hi.X-lo.X))+.5),.02+.96*(.5-q.Y/(hi.Y-lo.Y)))
    if g.w then
     p=Vector2.new((x.Z+y.Z+z.Z < -1.14) and .5+q.X*.74 or .965+q.X*.02,.60-q.Y*.60)
     if i>=1115 and i<=1236 then
      local t=(math.abs(q.X)-.1125)/.08
      p=Vector2.new(.87+.085*t,.102-(q.Y-.137)*.92)
     elseif math.abs((x.X+y.X+z.X)/3)<.19 and math.abs((x.Y+y.Y+z.Y)/3+.245)<.021 and (x.Z+y.Z+z.Z)/3<-.52 then p=Vector2.new(.02+.01*p.X,.02+.01*p.Y)
     end
    end
    u[p]=u[p] or a:AddUV(p) table.insert(ids,u[p])
   end
  else
   for j=4,8,2 do local p=Vector2.new(f[j],f[j+1]) u[p]=u[p] or a:AddUV(p) table.insert(ids,u[p]) end
  end
  a:SetFaceUVs(id,ids)
 end
 if name and not g.w then
  local id=a:AddBone({Name=name,CFrame=CFrame.identity,Virtual=false})
  for _,i in v do a:SetVertexBones(i,{id}) a:SetVertexBoneWeights(i,{1}) end
 end
 if g.w then
  local bones={}
  for _,b in D.bones do
   bones[b[1]]=a:AddBone({Name=b[1],ParentId=bones[b[2]],Virtual=b[1]~="Head",CFrame=CFrame.new(unpack(b[3]))})
  end
  for i,ww in g.w do
   local ids,weights={},{}
   for _,w in ww do table.insert(ids,bones[w[1]]) table.insert(weights,w[2]) end
   a:SetVertexBones(v[i],ids) a:SetVertexBoneWeights(v[i],weights)
  end
  for name,p in D.poses do
   local actions,ids,frames={},{},{}
   for _,n in string.split(name,"_") do table.insert(actions,Enum.FacsActionUnit[n]) end
   for n,t in p do table.insert(ids,bones[n]) table.insert(frames,CFrame.identity:Lerp(CFrame.new(unpack(t)),name=="Pucker" and 1 or .52)) end
   if #actions==1 then a:SetFacsPose(actions[1],ids,frames) else a:SetFacsCorrectivePose(actions,ids,frames) end
  end
 end
 return a
end
local m=Instance.new("Model") m.Name=bodyName
local function new(c,n,p) local o=Instance.new(c) o.Name=n o.Parent=p return o end
local function att(p,n,pos) local a=new("Attachment",n.."Attachment",p) a.Position=pos-p.Position return a end
local root=new("Part","HumanoidRootPart",m) root.Size=Vector3.new(2,2,1) root.Transparency=1 root.Anchored=true root.CanCollide=false m.PrimaryPart=root
for n,d in D.parts do
 local a=mesh(d[1],n)
 local p=A:CreateMeshPartAsync(Content.fromObject(a))
 p.Name=n p.CFrame=CFrame.new(vec(d[1].c)) p.Parent=m p.CanCollide=(n=="Head" or n=="UpperTorso" or n=="LowerTorso")
 local cage=new("WrapTarget",n.."WrapTarget",p)
 cage.CageMeshContent=Content.fromObject(mesh(d[2]))
 cage.CageOrigin=CFrame.new(vec(d[2].c)-p.Position)
 local im=A:CreateEditableImage({Size=Vector2.new(512,512)})
 local V=Vector2.new local C=Color3.fromRGB local O=Enum.ImageCombineType.Overwrite
 local function rect(x,y,w,h,c) im:DrawRectangle(V(x,y),V(w,h),c,0,O) end
 local function line(a,b,c,r)
  for i=-r,r do for j=-r,r do im:DrawLine(a+V(i,j),b+V(i,j),c,0,O) end end
 end
 local function star(x,y,r,angle,col)
  if motif=="none" then return end
  local p=V(x,y)
  if motif=="diamond" then
   local q={V(0,-r),V(.7*r,0),V(0,r),V(-.7*r,0)}
   for i=1,4 do line(p+q[i],p+q[i%4+1],col,2) end
   line(p+V(0,-r*.55),p+V(0,r*.55),col,2)
   return
  end
  for i=0,5 do
   local t=angle+math.pi*i/3 local v=V(math.cos(t),math.sin(t))*r local k=V(-v.Y,v.X)
   line(p,p+v,col,n=="Head" and 1 or 2)
   for _,s in {-1,1} do
    line(p+v*.54,p+v*.76+k*.18*s,col,n=="Head" and 1 or 2)
    line(p+v*.76,p+v*.88+k*.11*s,col,0)
    line(p+v*.24,p+v*.32+k*.16*s,col,0)
   end
  end
 end
 local pale=detail local shadow=detail:Lerp(darkColor,.35)
 if n=="Head" then
  local function skin(row)
   local t=math.clamp((row/512-.24)/.72,0,1)
   return darkColor:Lerp(lightColor,t^1.45)
  end
  for i=0,511 do rect(0,i,512,1,skin(i)) end
  star(382,288,18,.22,pale)
  star(131,341,14,.4,shadow)
  rect(0,0,25,25,pale)
  rect(382,1,126,107,pale)
  local function dot(x,y,r,c) for i=-math.floor(.66*r),math.floor(.66*r) do local w=math.sqrt(r*r-(i/.66)^2)*.31 rect(math.floor(449+(x-256)*.31-w),math.floor(53+(y-87)*.66+i),math.max(1,math.floor(w*2)),1,c) end end
  dot(244,87,54,C(26,3,18)) dot(244,91,46,iris) dot(242,100,33,iris:Lerp(detail,.3)) dot(244,86,24,C(28,2,20)) dot(227,65,13,pale) dot(267,111,6,pale)
  for i=382,506 do
   local y=math.floor(37-(i-445)*.35)
   rect(i,1,1,y,skin(254))
   rect(i,y,1,5,C(20,5,21))
   rect(i,82,1,27,skin(284))
  end
  for _,s in {-1,1} do
   line(V(256+s*14,245),V(256+s*96,207),lightColor,5)
   line(V(256+s*14,245),V(256+s*78,215),pale,2)
  end
 else
  local torso=n:find("Torso")
  local start= n=="LowerTorso" and .8 or n:find("LowerArm") and .4 or n:find("Hand") and .8 or n:find("LowerLeg") and .425 or n:find("Foot") and .85 or 0
  local span=torso and (start==0 and .8 or .2) or (n:find("Arm") and .4 or n:find("Leg") and .425 or 1-start)
  local first,last=10,-10
  local family=torso and "Torso" or n:sub(1,1)..((n:find("Hand") or n:find("Arm")) and "Arm" or "Leg")
  for nn,dd in D.parts do
   if nn:find("Torso") and family=="Torso" or nn~="Head" and not nn:find("Torso") and family==nn:sub(1,1)..((nn:find("Hand") or nn:find("Arm")) and "Arm" or "Leg") then
    for _,q in dd[1].v do first=math.min(first,q[2]+dd[1].c[2]) last=math.max(last,q[2]+dd[1].c[2]) end
   end
  end
  start=(last-d[1].c[2]-p.Size.Y/2)/(last-first) span=p.Size.Y/(last-first)
  for i=0,511 do
   local t=math.clamp(start+span*(i/512-.02)/.96,0,1)
   rect(0,i,512,1,darkColor:Lerp(lightColor,t^1.45))
  end
  for _,x in {10,498} do rect(x,0,4,512,lightColor) end
  if n=="UpperTorso" then star(318,160,103,.13,pale) star(140,310,55,.52,shadow) star(434,308,34,.24,pale) star(201,404,26,.17,pale)
  elseif n:find("Upper") then local l=n:find("Left") star(l and 307 or 200,211,114,l and .18 or -.18,pale) star(l and 105 or 402,389,39,.32,shadow)
  elseif n:find("Lower") and not torso then star(n:find("Left") and 141 or 371,240,74,.32,pale) star(n:find("Left") and 370 or 120,125,30,.12,shadow) end
 end
 p.TextureContent=Content.fromObject(im)
 new("StringValue","AvatarPartScaleType",p).Value="Classic"
 new("Vector3Value","OriginalSize",p).Value=p.Size
end
new("FaceControls","FaceControls",m.Head)
local joints={Head="Neck",UpperTorso="Waist",LowerTorso="Root"}
local owners={Root="LowerTorso",Hat="Head",Hair="Head",FaceCenter="Head",FaceFront="Head"}
for _,side in {"Left","Right"} do
 for part,j in {UpperArm="Shoulder",LowerArm="Elbow",Hand="Wrist",UpperLeg="Hip",LowerLeg="Knee",Foot="Ankle"} do joints[side..part]=side..j end
 owners[side.."Shoulder"]=side.."UpperArm" owners[side.."Grip"]=side.."Hand" owners[side.."Foot"]=side.."Foot"
end
for n,d in D.parts do
 local p=m[n] local q=m:FindFirstChild(d[3]) or root
 local j=joints[n] local pos=vec(d[4])
 local x=att(q,j.."Rig",pos) local y=att(p,j.."Rig",pos)
 local motor=new("Motor6D",j,p) motor.Part0=q motor.Part1=p motor.C0=x.CFrame motor.C1=y.CFrame
end
for n,t in D.att do if n=="Root" then continue end local a=att(m[owners[n] or (n:find("Waist") and "LowerTorso" or "UpperTorso")],n,vec(t)) if n:find("Grip") then a.Orientation=Vector3.new(-90,0,0) end end
local h=new("Humanoid","Humanoid",m) h.RigType=Enum.HumanoidRigType.R15 h.HipHeight=1.0035
new("Animator","Animator",h)
new("BodyColors","Body Colors",m)
m:PivotTo(CFrame.new(0,4,0))
m.Parent=folder
if hatName then
local A=game:GetService("AssetService")
local a=A:CreateEditableMesh()
local im=A:CreateEditableImage({Size=Vector2.new(256,256)})
local rgb=Color3.fromRGB
local colors={darkColor,darkColor:Lerp(lightColor,.12),darkColor:Lerp(lightColor,.4),darkColor:Lerp(lightColor,.75),lightColor,lightColor:Lerp(detail,.3),detail,darkColor:Lerp(detail,.14)}
for i,c in colors do im:DrawRectangle(Vector2.new(0,(i-1)*32),Vector2.new(256,32),c,0,Enum.ImageCombineType.Overwrite) end
local function tri(x,y,z,c)
 local f=a:AddTriangle(x,y,z)
 local t=(c-.5)/8
 a:SetFaceUVs(f,{a:AddUV(Vector2.new(.2,t-.02)),a:AddUV(Vector2.new(.8,t-.02)),a:AddUV(Vector2.new(.5,t+.02))})
end
local N=32
local function shell(rows)
 local prev={}
 for l,row in rows do
  local ring={}
  for i=1,N do
   local t=(i-1)*math.pi*2/N local s=math.sin(t) local h=math.cos(t)
   local f=math.max(h,0)^4
   local r=row[1] local y=row[2]+row[3]*f+(row[5] or 0)*s
   ring[i]=a:AddVertex(Vector3.new(r*s,y,-r*h-(row[6] or 0)*f))
  end
  if l==1 or l==#rows then
   local center=a:AddVertex(Vector3.new(0,row[2],0))
   for i,x in ring do local j=i%N+1
    if l==1 then tri(center,x,ring[j],1) else tri(center,ring[j],x,row[4]) end
   end
  end
  if l>1 then
   for i,x in ring do local j=i%N+1
    tri(prev[i],x,ring[j],row[4]) tri(prev[i],ring[j],prev[j],row[4])
   end
  end
  prev=ring
 end
end
shell({{.59,.08,.157,1},{.654,.092,.16,1},{.68,.125,.144,4},{.696,.154,.132,5},{.702,.29,.12,3},{.688,.321,.112,6},{.667,.33,.111,4},{.661,.43,.027,1},{.591,.553,.01,8},{.483,.622,0,1},{.33,.68,0,3},{.155,.707,0,4},{.08,.712,0,5}})
shell({{.485,-.54,-.055,1},{.56,-.49,-.091,1},{.621,-.42,-.108,3,0,.03},{.667,-.34,-.099,4,.028,.041},{.642,-.31,-.082,2,.022,.041},{.677,-.205,-.103,4,-.038,.052},{.682,-.158,-.104,5,-.048,.053},{.651,-.131,-.098,3,-.05,.05},{.669,-.062,-.06,4,0,.065},{.681,-.048,.003,5,0,.072},{.658,-.03,.004,6,0,.065},{.58,-.021,.001,2}})
local function gem(w,h,y,z)
 local x={}
 for i,v in {Vector3.new(0,y+h,z),Vector3.new(w,y,z),Vector3.new(0,y-h,z),Vector3.new(-w,y,z),Vector3.new(0,y,z-.045),Vector3.new(0,y,z+.055)} do x[i]=a:AddVertex(v) end
 for i=1,4 do tri(x[i],x[i%4+1],x[5],i==1 and 7 or i==4 and 6 or 5) tri(x[i%4+1],x[i],x[6],2) end
end
gem(.095,.116,.37,-.706)
local center=a:GetCenter()
for _,i in a:GetVertices() do a:SetPosition(i,a:GetPosition(i)-center) end
local acc=Instance.new("Accessory") acc.Name=hatName acc.AccessoryType=Enum.AccessoryType.Hat
local p=A:CreateMeshPartAsync(Content.fromObject(a)) p.TextureContent=Content.fromObject(im) p.Name="Handle" p.CanCollide=false p.Massless=false p.CFrame=m.Head.CFrame*CFrame.new(center) p.Parent=acc
local at=Instance.new("Attachment") at.Name="HatAttachment" at.CFrame=p.CFrame:ToObjectSpace(m.Head.HatAttachment.WorldCFrame) at.Parent=p
if preview then
 acc.Parent=m
 local weld=Instance.new("Weld") weld.Name="AccessoryWeld" weld.Part0=p weld.Part1=m.Head weld.C0=at.CFrame weld.C1=m.Head.HatAttachment.CFrame weld.Parent=p
else
 p.CFrame+=Vector3.new(3,0,0)
 acc.Parent=folder
end
end
root.Anchored=preview
return folder
