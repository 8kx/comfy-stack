# KidsBooks ↔ Comfy Stack

## Role

Generate page illustrations from story prompts. KidsBooks stores prompts as markdown in each story's `assets/prompts/`; generated images land in `assets/illustrations/` (Git LFS).

## Paths

| What | Where |
|------|-------|
| Comfy stack | `D:\GitHub\comfy-stack` |
| Workflows | `comfy-stack/workflows/kidsbooks/` |
| Story prompts | `KidsBooks/content/.../assets/prompts/` |
| Output art | `KidsBooks/content/.../assets/illustrations/` |

## Current blocker

Build a style workflow you're happy with (model, LoRA, resolution, prompt template) in ComfyUI UI, then export API JSON to `workflows/kidsbooks/`.

## Automation (next step)

1. Start API: `comfy-stack/scripts/run-api.ps1`
2. Load workflow JSON, override prompt node inputs from story prompt markdown
3. Save ComfyUI output to the story's `assets/illustrations/` with a naming convention matching `pages.md`

KidsBooks tracker item: bridge story → prompt → images via ComfyUI API.
