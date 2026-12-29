# Roblox Platform Avatar

A Solenarion skill for Codex and Claude Code. Turn your own reference sheet into a custom blocky R15 character with an animated face and an optional separate Hat. Inspect it in Roblox Studio before deciding whether to submit anything.

## Install

Paste the repository URL into your agent with this request:

> Install this skill for me. Check Python 3.14 and Blender first. Prepare the official Roblox BlockyCharacter locally using scripts/setup_base.py. Build a local preview only. Do not upload anything or spend Robux.

Or clone this repository as a folder named `roblox-platform-avatar` under `~/.agents/skills/` for Codex or `~/.claude/skills/` for Claude Code. Open a terminal in the cloned folder. Use a fresh folder if a copy already exists.

### Prepare the rig once

Use Python 3.14 and Blender (tested with Blender 5.3). Run the following in a terminal, outside the Blender UI. The installer uses a temporary folder, checks the official FBX revision and creates the local rig. It uses only Python's standard library and Blender.

```sh
python scripts/setup_base.py --download
python scripts/build.py assets/voorbeeld.json ../vesper-preview
```

If Blender isn't on PATH, append `--blender "path/to/blender"` to the first command. For offline setup, get [BlockyCharacter.fbx from Roblox](https://create.roblox.com/docs/avatar/character-bodies/project-files) and replace `--download` with `--fbx "path/to/BlockyCharacter.fbx"`. Use the original FBX. Follow Roblox's terms for its assets. The template is not distributed in this repository.

## Use

Reopen your agent and connect it to Roblox Studio through MCP. Start in an empty test place you own. In Codex invoke `$roblox-platform-avatar`. In Claude Code use `/roblox-platform-avatar`. Attach your own image, then try this prompt:

> Build an original Roblox R15 avatar from the attached image. Match the face, palette and silhouette. Keep the head accessory separate. Show front, side and back views and test blinking, walking and jumping. Stop before any upload, publishing or payment.

The bundled sample is Vesper. For the Eclipse video, the agent customized the texture logic and built a new halo. The skill provides the starting rig and workflow. Renaming a preset alone will not reproduce a reference. The agent instructions are written in Dutch and ask the agent to work in your language.

## Checks and submission

Review the generated Luau before running it. Use a new output directory for each revision. Never run extract.py in an open Blender project. The setup command runs it in a separate background process.

Studio validation, saving development assets, paid Marketplace submission and moderation are separate steps. Check current fees and account eligibility in Roblox. A passing local check does not guarantee acceptance. Confirm your own uploads and purchases yourself.

[Build guide](references/bouwen.md) · [Upload guide](references/indienen.md)

