# Comfy Stack

Shared ComfyUI workspace for **KidsBooks**, **Color**, and other projects.

This repo holds **workflows, config, and install scripts** — not the ComfyUI application itself (cloned into `app/` on install) and not model weights (stored under `COMFY_MODELS_PATH`).

## Quick start

```powershell
cd D:\GitHub\comfy-stack
Copy-Item .env.example .env
# Edit .env — set COMFY_MODELS_PATH to where you keep checkpoints/LoRAs

.\scripts\install.ps1   # clone ComfyUI, venv, custom nodes
.\scripts\run.ps1       # interactive UI at http://127.0.0.1:8188
.\scripts\run-api.ps1   # headless API (for automation)
```

## Layout

```
comfy-stack/
├── app/                  # upstream ComfyUI (gitignored, created by install)
├── config/               # extra_model_paths, custom node list
├── workflows/
│   ├── shared/           # reusable patterns
│   ├── kidsbooks/        # picture-book illustration
│   └── color/            # character / pose reference images
├── projects/             # per-project integration notes
└── scripts/              # install, run, run-api
```

## Workflows

Export from ComfyUI UI → **Save (API Format)** → commit JSON under the project folder:

| Project | Folder | Use case |
|---------|--------|----------|
| KidsBooks | `workflows/kidsbooks/` | Story page illustrations, style LoRA stack |
| Color | `workflows/color/` | Stance/pose reference sheets (see Color `stance_pose_image_prompts.md`) |
| Shared | `workflows/shared/` | Base txt2img, upscaling, common subflows |

## Consumer projects

| Project | Integration doc |
|---------|-----------------|
| KidsBooks | [projects/kidsbooks.md](projects/kidsbooks.md) |
| Color | [projects/color.md](projects/color.md) |

## MCP (Cursor agents)

Connect Cursor to Comfy via **Comfy Cloud MCP** and/or **local ComfyUI MCP**. See [docs/mcp.md](docs/mcp.md).

Quick setup for cloud:

```powershell
powershell -File "$env:USERPROFILE\.cursor\scripts\Setup-ComfyCloudMcp.ps1"
```

Then restart Cursor and enable **comfy-cloud** in Customize → MCP.

## Models

Put weights in `COMFY_MODELS_PATH` (default `D:\Models\comfy`). Folder names match ComfyUI conventions (`checkpoints/`, `loras/`, etc.). Can share storage with [ai-toolkit](https://github.com/ostris/ai-toolkit) via the same root path.

## Headless automation (roadmap)

KidsBooks goal: story outline → prompt markdown → ComfyUI API → images into `content/.../assets/`. Requires a stable workflow JSON in `workflows/kidsbooks/` first.

API endpoint: `POST http://127.0.0.1:8188/prompt` with exported workflow + prompt overrides.
