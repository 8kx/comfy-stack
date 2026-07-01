# Color ↔ Comfy Stack

## Role

Generate visual pose references for animation authoring. Color already maintains comparison-sheet prompts in:

`D:\GitHub\Color\Blender\Clip\stance_pose_image_prompts.md`

## Paths

| What | Where |
|------|-------|
| Comfy stack | `D:\GitHub\comfy-stack` |
| Workflows | `comfy-stack/workflows/color/` |
| Source prompts | `Color/Blender/Clip/stance_pose_image_prompts.md` |
| Output (suggested) | `Color/Blender/Clip/reference/` or project-specific art folder |

## Workflow shape

Side-by-side neutral vs stance comparison sheets — chest-up, studio lighting, consistent character look. Export the dialed-in graph to `workflows/color/stance-comparison.json` (name TBD).

## Batch generation (future)

Script reads prompt blocks from `stance_pose_image_prompts.md`, queues API jobs, writes numbered PNGs for Blender/Cascadeur reference.
