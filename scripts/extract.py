import bpy,sys,numpy as np
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.fbx(filepath=sys.argv[-1])
S=bpy.context.scene
S.frame_set(0)
A=S.objects['Armature']
H=S.objects['Head_Geo']
import json,mathutils
from mathutils import Matrix
R=Matrix(((-1,0,0,0),(0,0,1,0),(0,1,0,0),(0,0,0,1)))
def vals(seq):return [round(float(x),6) for x in seq]
def cf(m):return vals(m.translation)+vals(np.array(m)[:3,:3].flatten())
def mesh(o):
 m=o.data
 v=np.array([list(R@o.matrix_world@x.co) for x in m.vertices])
 c=(v.min(0)+v.max(0))/2
 u=m.uv_layers.active.data
 return dict(c=vals(c),v=[vals(x) for x in v-c],f=[[i+1 for i in t.vertices]+sum([vals([u[i].uv.x,1-u[i].uv.y]) for i in t.loops],[]) for t in m.loop_triangles])
S.frame_set(2)
D={'parts':{},'att':{},'bones':[],'poses':{}}
for b in A.pose.bones:
 n=b.name
 if n+'_Geo' in S.objects:
  g=mesh(S.objects[n+'_Geo'])
  D['parts'][n]=[g,mesh(S.objects[n+'_OuterCage']),b.parent.name,vals((R@A.matrix_world@b.matrix).translation)]
for o in S.objects:
 if o.name.endswith('_Att'):D['att'][o.name[:-4]]=vals((R@o.matrix_world).translation)
g=D['parts']['Head'][0]
M=Matrix.Translation([-x for x in g['c']])@R@A.matrix_world
bones=[A.pose.bones['Head']]+list(A.pose.bones['Head'].children_recursive)
rest={b.name:M@b.matrix for b in bones}
for b in bones:D['bones'].append([b.name,b.parent.name,cf(rest[b.name])])
w=[]
for v in H.data.vertices:
 ww=sorted([(x.weight,H.vertex_groups[x.group].name) for x in v.groups if x.weight>0],reverse=True)[:4]
 total=sum(x for x,n in ww)
 w.append([[n,x/total] for x,n in ww] or [['Head',1]])
g['w']=w
for k,name in H.items():
 if k.startswith('Frame') and name!='Neutral':
  S.frame_set(2+int(k[5:]))
  p={}
  for b in bones:
   t=M@b.matrix@rest[b.name].inverted()
   if abs(np.array(t)-np.eye(4)).max()>0.00001:p[b.name]=cf(t)
  D['poses'][name]=p
print(len(D['parts']),len(D['poses']),[k for k,v in D['poses'].items() if not v],set(n for ww in w for n,x in ww)-set(rest))
open('block.json','w').write(json.dumps(D,separators=(',',':')))

