"""Prepare the official Roblox BlockyCharacter locally with Blender and Python 3.14."""
import argparse, base64, hashlib, json, os, subprocess, tempfile, urllib.request
from compression import zstd
from pathlib import Path
URL='https://prod.docsiteassets.roblox.com/assets/avatar/dynamic-heads/reference-files/BlockyCharacter.fbx'
SHA='3bce4f161bc9b3825d4580e756c0a2da3b737cfbff1c2d41f47405aabe32803a'
root=Path(__file__).resolve().parents[1]
def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument('--blender',default='blender')
 src=p.add_mutually_exclusive_group(required=True)
 src.add_argument('--fbx',type=Path)
 src.add_argument('--download',action='store_true')
 a=p.parse_args()
 with tempfile.TemporaryDirectory() as tmp:
  dest=Path(tmp)/'BlockyCharacter.fbx'
  if a.download:
   with urllib.request.urlopen(URL,timeout=60) as res: raw=res.read(32*1024*1024)
  else:raw=a.fbx.read_bytes()
  if hashlib.sha256(raw).hexdigest()!=SHA:raise SystemExit('Unexpected FBX revision. Check the official template and rig before continuing.')
  dest.write_bytes(raw)
  subprocess.run([a.blender,'--background','--factory-startup','--python-exit-code','1','--python',str(root/'scripts/extract.py'),'--',str(dest)],cwd=tmp,check=True)
  data=(Path(tmp)/'block.json').read_bytes()
  obj=json.loads(data)
  if len(obj['parts'])!=15 or len(obj['poses'])!=113:raise SystemExit('Unexpected topology or poses')
  data=base64.b64encode(zstd.compress(data,level=12))
  target=root/'assets/block.b64'
  if target.exists() and target.read_bytes()!=data:raise SystemExit('Existing rig differs. Use a fresh checkout.')
  if not target.exists():
   with target.open('xb') as f:f.write(data)
  print('Ready:',target)
if __name__=='__main__':main()

