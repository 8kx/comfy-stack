# Active State

← [README](../README.md)

> Shared ComfyUI stack for KidsBooks, Color, and other projects.

## Current Focus
Local ComfyUI installed and running — Comfy Cloud MCP wired in Cursor but not authenticated yet.

## Active Goals
- [x] Scaffold comfy-stack repo (workflows, install scripts, project integration docs)
- [x] Install local ComfyUI (`app/`, venv, CUDA torch, `D:\Models\comfy`)
- [x] Add comfy-cloud + comfyui-local to `~/.cursor/mcp.json`
- [ ] **Run `Setup-ComfyCloudMcp.ps1` with API key** → restart Cursor → enable comfy-cloud in Customize → MCP
- [ ] Build first style workflow in UI → export API JSON to `workflows/kidsbooks/` or `workflows/color/`
- [ ] Test comfyui-local MCP against running local instance (`.\scripts\run.ps1`)

## Blockers / Dependencies
- Comfy Cloud MCP needs API key from https://platform.comfy.org/profile/api-keys
- KidsBooks/Color automation blocked until a style workflow exists locally

## Last 3 Actions
- [2026-06-30] Wired Comfy Cloud + local MCP in Cursor; added setup script + docs/mcp.md
- [2026-06-30] Installed local ComfyUI (CUDA), server runs at http://127.0.0.1:8188
- [2026-06-30] Initial comfy-stack scaffold
