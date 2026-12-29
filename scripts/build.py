"""Generate local Luau tools. Never connects to Roblox."""
import argparse, base64, json, re, shutil
from pathlib import Path
RES=Path(__file__).resolve().parents[1]/'assets'
def read(name): return (RES/name).read_text(encoding="utf-8-sig")
def name(s):
    if not isinstance(s,str) or not re.fullmatch(r"[A-Za-z][A-Za-z0-9 _-]{0,48}",s) or s!=s.strip():
        raise ValueError("Use a short name with letters, spaces, digits, _ or -")
    return json.dumps(s)
def color(s):
    if not re.fullmatch("#[0-9a-fA-F]{6}",s): raise ValueError(s)
    return 'Color3.fromRGB('+','.join(str(i) for i in bytes.fromhex(s[1:]))+')'
def build(config,out,custom=None):
    spec=json.loads(Path(config).read_text(encoding='utf-8-sig'))
    b=name(spec['body'])
    h=name(spec['hat']) if spec.get('hat') else 'nil'
    if b==h: raise ValueError('Two distinct names required')
    motif=spec['motif']
    if motif not in ('snow','diamond','none'): raise ValueError(motif)
    cfg=f'local bodyName,hatName,motif={b},{h},"{motif}"\n'
    cfg+='local darkColor,lightColor,detail,iris='+','.join(color(spec[k]) for k in ('dark','light','detail','iris'))+'\n'
    data=read('block.b64').strip()
    if not base64.b64decode(data,validate=True).startswith(bytes.fromhex('28b52ffd')): raise ValueError("Invalid rig")
    chunks=','.join(json.dumps(data[i:i+12000]) for i in range(0,len(data),12000))
    rig=Path(custom).read_text(encoding="utf-8-sig") if custom else read("rig.luau")
    if rig.count('__DATA__')!=1: raise ValueError("Expected one rig data slot")
    engine='local function make(preview)\nlocal folder=Instance.new("Folder")\n'+rig.replace('__DATA__',chunks)+'\nend\n'
    checks=read('checks.luau')
    for key in ('body','head'):
        checks=checks.replace('__'+key.upper()+'__',read(key+'.luau'))
    local='local folder=workspace:FindFirstChild("LOCAL_"..bodyName)\n'
    ready='local folder=workspace:FindFirstChild("READY_"..bodyName)\n'
    preview='local folder=workspace:FindFirstChild("PREVIEW_"..bodyName)\n'
    files={}
    for mode in ('LOCAL','PREVIEW'):
        files[mode.lower()]=cfg+engine+f'local key="{mode}_"..bodyName\nassert(not workspace:FindFirstChild(key),key.." already exists")\nlocal folder=make({str(mode=="PREVIEW").lower()})\nfolder.Name=key\n'+'folder.Parent=workspace\ngame:GetService("ChangeHistoryService"):SetWaypoint(key)\nreturn folder:GetFullName()'
    files['local']=files['local'].replace('folder.Parent=workspace','for _,obj in folder:GetChildren() do if obj:IsA("Model") then obj:PivotTo(obj:GetPivot()+Vector3.new(12,0,0)) else obj.Handle.CFrame+=Vector3.new(12,0,0) end end\nfolder.Parent=workspace')
    files['motion']=cfg+preview+read('motion.luau')
    files['check-local']=cfg+local+'local online=false\n'+checks
    files['check-ready']=cfg+ready+'local online=true\n'+checks
    files['smoke']=cfg+engine+'local folder=make(false)\nlocal online=false\nlocal function test()\n'+checks+'\nend\nlocal ok,r=pcall(test) folder:Destroy() assert(ok,tostring(r)) return r'
    files['development-after-consent']=cfg+local+read('development.luau')
    files['reload']=cfg+read('reload.luau')
    files['blink']=cfg+preview+'local f=folder[bodyName].Head.FaceControls\nlocal v=1-f.LeftEyeClosed f.LeftEyeClosed=v f.RightEyeClosed=v f.JawDrop=v\ngame:GetService("ChangeHistoryService"):SetWaypoint("Face test") return v'
    out=Path(out)
    out.mkdir(parents=True,exist_ok=False)
    for k,v in files.items(): (out/(k+'.luau')).write_text(v,encoding="utf-8")
    (out/'design.json').write_text(json.dumps(spec,indent=2),encoding="utf-8")
    if not custom: shutil.copyfile(RES/'rig.luau',out/'design.luau')
    else: shutil.copyfile(custom,out/'design.luau')
    print(out.resolve())
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('config')
    p.add_argument('out')
    p.add_argument('--design')
    a=p.parse_args()
    build(a.config,a.out,a.design)

