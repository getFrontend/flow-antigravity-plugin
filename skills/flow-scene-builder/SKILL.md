---
name: flow-scene-builder
description: >-
  Sequence generated Google Flow clips in the Scenes view and Clip/Scene Editor
  (/project/<id>/edit/<clipId>), extract continuity frames (Save frame), run Omni
  Extend or inline video edits, and export finished videos safely for the user's plan
  tier (1080p default; Ultra-gated 4K). Use when assembling or editing a multi-shot film.
---

# Flow Scene Builder (Scenes, Timeline Editor & Local Archival)

Assemble generated shots into a finished multi-shot video inside **Google Flow's `Scenes` view** and **Clip/Scene Editor** (`/project/<projectId>/edit/<clipId>`) via Antigravity's built-in `browser` subagent.

> **UI note**: Flow does not have a tab literally named `"Scene Builder"`. Manage scenes through left sidebar **`Scenes`**, top-right `+` -> **`New scene`**, clip card `More options` -> **`Add to scene`**, and clicking a clip/scene to enter `/project/<projectId>/edit/<clipId>`.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse the active Flow `browser` subagent via `send_message`.
- Credit gating:
  - **0 credits (safe in both modes)**: Creating a scene, `Add to scene` / `Add clip`, reordering timeline clips, `Save frame`, `Download media` (`720p` / `1080p`), and `Download project`.
  - **Consumes credits (check `Max Budget` + confirm in `checkpoint` mode)**: **`Extend`** (`Omni Extend`), inline video edits (`"Describe how to edit this video..."`), and Ultra-only **`4K Upscaled`** exports.

## Workflow

### Step 1: Confirm Timeline Plan & Export Tier

From `storyboard.md` or the user's instructions, confirm:
- Clip sequence (`S01` -> `S02` -> ...)
- Any **`Save frame`** extractions needed for `Frames` continuity
- Any **`Extend`** segments (plus continuation prompts and optional image references)
- Any inline video-to-video edits (`"Describe how to edit this video..."`)
- Export resolution (default **`1080p Upscaled`**; gate `4K Upscaled` strictly to **Ultra** accounts) and local output directory (e.g., `./outputs/final/<project-slug>.mp4`)

### Step 2: Assemble Clips into a Scene

Instruct the `browser` subagent:
1. Inside the active Flow project:
   - Either hover each approved clip card in storyboard order -> `More options` -> **`Add to scene`**, OR
   - Create a scene via top-right `+` (`Add media menu`) -> **`New scene`** (or open an existing one in left sidebar **`Scenes` / `Сцени`**) and insert clips through the timeline **`Add clip` / `Додати кліп`** control.
2. Open the **Clip/Scene Editor** (`/project/<projectId>/edit/<clipId>`).
3. Use `Zoom out` / `Zoom in` to confirm every shot sits in the exact target order.

### Step 3: Continuity Frames, Extensions & Inline Edits

- **`Save frame` (0 credits)**: Scrub the playhead to the exact target frame and click **`Save frame`** to save a clean still back into the project library for `Video -> Frames` (`Кадри`).
- **Inline Video Edit — MUST Run BEFORE Extending Past 15s (consumes credits)**:
  - **Hard Flow Limit**: Inline video editing is **disabled on clips longer than 15 seconds** (Flow shows `"Не можна редагувати відео тривалістю понад 15 с. Щоб працювати із цим відео, обріжте його до 15 с."` with an `Auto-trim` / `Обрізати автоматично` button).
  - **Never click `Auto-trim` / `Обрізати автоматично`** unless the user explicitly agrees to discard footage past 15s!
  - On any `≤15s` clip, use the editor bottom composer (`"Describe how to edit this video..."`), attach optional `+` Ingredients, verify `Omni 1.2 Flash`, live credit cost, and `Max Budget`, confirm in `checkpoint` mode, and click **`Start generation`**.
- **`Extend` / `Подовжити` (`+3s` to `+10s` per hop, MAX 2 hops / ~35s per clip — consumes credits per hop)**:
  - Each `Extend` / `Подовжити` step adds **`3s–10s`** (`10s = 30 credits` observed) to the clip tail. After **2 extensions** (`15s + 10s + 10s = 35s`, `120 credits` total at `720p`), **`Extend` / `Подовжити` becomes disabled (greyed out)** in the `+` menu while **`+ Add clip` / `+ Додати кліп`** remains active.
  - **Per-hop execution loop** (for up to 2 extensions `E01`, `E02` per clip):
    1. Click `+` at the clip tail -> **`Extend` / `Подовжити`**, set duration slider (`3s–10s`), enter the continuation prompt (describing only what happens next), and optionally attach an Ingredient / reference image via `+`.
    2. Read the exact live credit cost (`Generating will use <N> credits` / `Для створення буде використано стільки кредитів: <N>`) and check `Spent Credits + live_cost <= Max Budget` (hard stop even in `auto` mode if over cap).
    3. In `checkpoint` mode: Confirm continuation prompt, duration (`+Ns`), live credit cost, and cumulative clip length before clicking `Start generation` (`→`).
    4. Wait for completion, visually inspect the seam (use **`Retry` / `Повторити`** on the extended segment if a defect appears — noting it re-spends credits), update `E0k` status and `Spent Credits` in `storyboard.md`, and proceed to `E02` if planned.
  - **Continuing a Scene Past ~35s (When `Extend` / `Подовжити` Is Disabled)**:
    1. Scrub to the final clean frame of the 35s clip and click **`Save frame`**.
    2. Use `flow-generate` in **`Video -> Frames` (`Відео -> Кадри`)** with that frame in the `Start` slot to render a new base clip (up to 15s, with up to 2 fresh extensions if needed).
    3. Return to the Scene timeline and append the new clip via **`+ Add clip` / `+ Додати кліп`**.

### Step 4: Preview & Tier-Safe Export

Instruct the `browser` subagent:
1. Review playback using `Play`, `Skip to previous clip`, and `Skip to next clip` to verify transitions and check for visual glitches or error badges.
2. Export via:
   - Top-bar **`Download media`** inside the editor, OR
   - Click **`Done editing scene`** / **`Done`**, then on the card choose `More options` -> **`Download`**:
     - `270p Animated GIF` (0 credits)
     - `720p Original size` (0 credits)
     - **`1080p Upscaled`** (default on Plus/Pro/Ultra — 0 credits for 1–10s clips; for longer 15s or multi-hop extended scenes, verify the live credit label next to `1080p Upscaled` and enforce `Max Budget` / `checkpoint` confirmation if >0 credits)
     - **`4K Upscaled · 50+ credits`** (**Ultra only** — 50 credits for 1–10s + 5 credits/sec beyond 10s, so a 35s extended scene scales significantly; warn and fall back to `1080p` on Free/Plus/Pro; always confirm exact live cost on Ultra)
   - For full project backup (recommended given Flow's rolling cloud retention policies): top-right project `More options` -> **`Download project`**.
3. Wait for download completion and return the downloaded file path.

### Step 5: Archive Locally & Summarize

- Copy the exported video into the user's workspace (e.g., `./outputs/final/<project-slug>.mp4`) and update `storyboard.md` status/spent credits.
- Present a concise delivery report with clickable links to the local video file(s), scene URL, total credits spent, and any shots worth manual polishing in the browser pane.
