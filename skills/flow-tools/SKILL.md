---
name: flow-tools
description: >-
  Discover and run Google Flow's Explore tools gallery (/project/<id>/tools: Templates,
  Community artist spotlight tools, and My Tools) and build zero-credit custom interactive
  creative mini-apps via Create tool (/project/<id>/create-tool) using Antigravity's
  built-in browser. Use for posters, multi-angle shots, resizers, visual effects, or
  custom mini-apps inside Google Flow.
---

# Flow Tools (Explore Tools & Zero-Credit Tool Builder)

Navigate and operate Google Flow's **`Explore tools`** gallery (`/project/<projectId>/tools`) and **`Create tool`** mini-app builder (`/project/<projectId>/create-tool`) via Antigravity's built-in `browser` subagent.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse an active Flow `browser` subagent via `send_message` whenever possible; otherwise open `https://flow.google.com/` (`Model: "flash"`) with Fast-Path Auth Check.
- Cost gating:
  - Browsing tools and **creating a custom mini-app in `Create tool`** currently cost **0 credits** (`"Creating tools does not currently cost credits."`) on all tiers.
  - Executing generative steps *inside* an opened tool may spend credits depending on the model invoked — verify live cost, enforce `Max Budget`, and confirm in `checkpoint` mode before running paid generations.

## Workflow A: Run an Existing Flow Tool (`Explore tools`)

### Step 1: Match Goal to Tool

Read [Tools Catalog](./references/tools-catalog.md) to pick the right tab and tool:
- **`Templates`** (`Image`, `Video`, `Prompting`, `Experimental`) — e.g., `Shot Explorer`, `Mask Magic`, `Transition Machine`, `Video Resizer`, `Stringout Creator`, `Type Overlays`, `Storyboard Studio`, `Whisk`.
- **`Community`** (`Spotlight creatives` + community gallery) — including the November 2026 storytelling drop (`Character Poster`, `Character Arc`, `Pixel Machine`, `Lucid Glass`, `Pocket Studio`) plus `CaptionCast`, `ThumbnailForge`, `SwissFlow Studio`.
- **`My Tools`** — user-built custom tools.

### Step 2: Stage Local Input Media (If Needed)

If uploading local images or clips into a tool:
1. Copy each file to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` (single-segment filename).
2. Pass only the bare `<filename>` to the `browser` subagent.

### Step 3: Launch & Operate Tool in Browser

Instruct the `browser` subagent:
1. Open **`Tools` / `Інструменти`** in the left sidebar (`/project/<projectId>/tools`).
2. Switch to the target tab (`My Tools`, `Community`, or `Templates`) and open the requested tool card.
3. Upload staged media or attach existing project assets, and set the tool's sliders/options to match the user's brief.
4. Pause before triggering any credit-consuming action in `checkpoint` mode (or if exceeding `Max Budget`); run directly in `auto` mode otherwise.
5. Visually verify the output, save it into the Flow project or download locally, and return the result.

## Workflow B: Build a Custom Mini-App (`Create tool` — 0 Credits)

Build bespoke interactive creative utilities inside Flow from a concise specification at zero credit cost:

### Step 1: Define Mini-App Spec

Outline three elements before opening the builder:
- **Inputs**: Drop zone / upload formats (image, video, audio/mic, text prompt).
- **Controls**: Sliders, style toggles, aspect ratio presets, or sidebar controls.
- **Output**: Live preview canvas/player and save/download trigger.

### Step 2: Build & Inspect in Browser

Instruct the `browser` subagent:
1. Click **`Create tool` / `Створити інструмент`** in the left sidebar (or **`Create New`** in `My Tools`) to open `/project/<projectId>/create-tool`.
2. Pick a starter preset (`Voice over`, `Time stretcher`, `Style morph`) or enter the custom spec into the bottom prompt composer.
3. Verify the zero-credit notice and click **`Start generation`**.
4. Inspect the generated interactive UI visually, report any missing controls or broken layouts, and offer to iterate on the spec or run the tool immediately on project assets.
