# MCP setup (Cursor)

Two MCP servers connect Cursor to ComfyUI — use one or both.

## Comfy Cloud MCP (`comfy-cloud`)

Hosted at `https://cloud.comfy.org/mcp`. Runs workflows on Comfy Cloud GPUs — no local models needed.

**Docs:** https://docs.comfy.org/agent-tools/cloud

### One-time setup

1. Create a Comfy account at https://cloud.comfy.org
2. Create an API key at https://platform.comfy.org/profile/api-keys (starts with `comfyui-`)
3. Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.cursor\scripts\Setup-ComfyCloudMcp.ps1"
```

4. Restart Cursor
5. Enable **comfy-cloud** in Customize → MCP

Config lives in `%USERPROFILE%\.cursor\mcp.json`. The key is read from user env var `COMFY_CLOUD_API_KEY` (not committed to git).

### What you can ask

- "Generate a children's book illustration of a fox in a forest"
- "Search Comfy templates for Flux image generation"
- "Upscale this image" (with upload via MCP)
- "Find a workflow for consistent character poses"

Outputs download via signed URLs — the agent runs the returned `curl` command.

## Local ComfyUI MCP (`comfyui-local`)

Talks to your local instance at `http://127.0.0.1:8188` via [comfyui-mcp](https://www.npmjs.com/package/comfyui-mcp).

**Requires:** local ComfyUI running (`.\scripts\run.ps1` or `run-api.ps1`).

Uses your local models in `D:\Models\comfy` and workflows in `workflows/`. Better for KidsBooks/Color style stacks once you have custom workflows and LoRAs locally.

## Which to use?

| Need | Use |
|------|-----|
| Quick experiments, latest cloud models, no local setup | **comfy-cloud** |
| Your own LoRAs, custom workflows, KidsBooks pipeline | **comfyui-local** (+ local ComfyUI) |
| Both | Enable both in Customize → MCP |

## Troubleshooting

- **comfy-cloud red / auth error:** Re-run `Setup-ComfyCloudMcp.ps1`, restart Cursor
- **comfyui-local fails:** Start local ComfyUI first (`.\scripts\run.ps1`)
- **MCP logs:** Cursor → Output panel → MCP Logs

## Related

- [Comfy Skills](https://github.com/Comfy-Org/comfy-skills) — community workflow skills
- [projects/kidsbooks.md](projects/kidsbooks.md) — KidsBooks integration
- [projects/color.md](projects/color.md) — Color pose reference integration
