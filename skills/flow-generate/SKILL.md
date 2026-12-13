---
name: flow-generate
description: >-
  Generate single or batch video shots in Google Flow (Video -> Ingredients or
  Video -> Frames) via Antigravity's built-in browser with tier-aware credit and budget
  guards, resumable storyboard.md state tracking, visual quality checks, and safe
  tier-appropriate downloads (1080p default; Ultra-gated 4K). Use when rendering video
  shots or resuming a Google Flow batch production.
---

# Flow Generate (Resumable Shot Rendering, QC & Tier-Safe Export)

Execute single video shots or resumable multi-shot batches from `storyboard.md` inside **Google Flow** (`https://flow.google.com`) using Antigravity's built-in `browser` subagent.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse the open Flow `browser` subagent (`send_message`); otherwise open `https://flow.google.com/` (`Model: "flash"`) with Fast-Path Auth + Tier Detection.
- Respect `checkpoint` vs. `auto` mode **and** enforce any `Max Budget` credit cap in both modes.
- Enforce **4K Ultra-only protection**: default export is `1080p Upscaled` (or `720p Original size` on Free); never attempt `4K Upscaled` on Free/Plus/Pro without warning and offering `1080p`.
- Pause immediately on Google Sign-In, CAPTCHA, or `PAYMENT_REQUIRED`.

## Workflow

### Step 1: Resolve Shots, Resume State & Budget

Determine the execution scope:
- **From `storyboard.md` (Resumable Batch)**: Read `Detected / Target Tier`, `Max Budget`, `Spent Credits`, `Export Tier`, and the Shot List. **Skip shots already marked `favorited`, `added-to-scene`, or `downloaded`** unless the user explicitly asks to re-roll them; process `pending` and `needs-retry` shots in order.
- **Single Shot**: Extract prompt, `Video type` (`Ingredients` or `Frames`), `@handles` / keyframes, aspect ratio (`16:9` or `9:16`), model, resolution/duration, output count (`x1`–`x4`), and desired download tier.
- **Autonomy Mode**: Check prompt and `storyboard.md` header for multilingual `auto` cues (`"авто-режим"`, `"в авто-режиме"`, `"auto mode"`, `"full-auto"`, etc.); default to `checkpoint`.

### Step 2: Stage Local Keyframes (If Using `Video -> Frames`)

For any shot using local `Start` or `End` keyframes:
1. Copy each file to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` (single-segment filename).
2. Pass only the bare `<filename>` to the `browser` subagent.

### Step 3: Configure Manual Mode & Read Live Credit Cost

Instruct the `browser` subagent to configure the shot composer (without clicking `Start generation` yet in `checkpoint` mode):
1. Ensure the target Flow project is open and **`Flow Agent` is OFF** (`aria-pressed="false"`).
2. Click **`Settings trigger`** (bottom composer settings pill, e.g., `Video · 720p · 15s · x1` / `Відео · 720p · 15 с · x1`) and configure:
   - **`Mode`**: `Video` / `Відео`
   - **`Video type`**:
     - `Ingredients` / `Інгредієнти` (Text-to-Video with no attachments, or Ingredients-to-Video via `+` / `@` tabs -> `Add to prompt`)
     - `Frames` / `Кадри` (`Start` / `Початок`, swap `⇄`, and `End` / `Кінець` keyframe slots)
   - **Aspect ratio**: `16:9` or `9:16`
   - **Model (`Select model family`)**: e.g., `Omni 1.2 Flash`, `Veo 3.1 - Lite`, or `Veo 3.1 - Lite [Lower Priority]` (**Ultra-only** — not listed on Pro). Flag any model showing a `Leaving <Date>` / `Буде вилучено <дата>` deprecation badge (such as `Omni 1.1 Flash`, `Veo 3.1 - Fast`, `Veo 3.1 - Quality` retiring Dec 5).
   - **Resolution & Duration (`Length` / `Довжина`)**:
     - For **`Omni 1.2 Flash`**: `360p` (draft — **20 cr** for 15s `x1`) or `720p` (hero — **60 cr** for 15s `x1`), and `Length` / `Довжина` slider in 1-second increments — **`3s–15s`** on Google AI Plus/Pro/Ultra (**`3s–10s`** on Free). If a shot needs to exceed 15 seconds, render the initial base segment (up to 15s) here and hand off to `flow-scene-builder` for up to 2 **`+3s`–`+10s` `Extend` (`Подовжити`)** hops (~35s max per clip).
     - For **`Veo 3.1`**: `4s` / `6s` / `8s`.
   - **Output count**: `x1`–`x4` (prefer `x1`–`x2` on Pro/Plus/Free to preserve credits)
3. Read the exact live credit readout: **`Generating will use <N> credits`** (or Ukrainian **`Для створення буде використано стільки кредитів: <N>`**). **Re-verify mode, aspect ratio, attachments, and prompt if you switched models**, as Flow can reset composer controls on model changes.

### Step 4: Pre-Flight Budget & Checkpoint Confirmation

1. **Hard Budget Cap Check (Both Modes)**: Compare `Spent Credits + pending_committed + live_cost` against `Max Budget` (for multi-shot batches, run `python skills/flow-budget/scripts/budget.py <cap> <committed> <available> <quotes...>` to verify both cap and live balance). If `OVER`, **pause immediately**, report spent vs. remaining budget, and ask whether to raise the cap, reduce resolution/output count, or stop.
2. **In `checkpoint` mode**: Display a compact pre-flight table (Shot ID, Video Type, Model, Resolution/Duration, Output Count, **Exact Live Credit Cost**, Cumulative Spend / Cap, Ingredients/Frames, Prompt summary) and ask for confirmation before clicking **`Start generation`**. Remind the user they can switch to `auto` mode at any time.
3. **In `auto` mode**: If within `Max Budget`, proceed straight to Step 5.

### Step 5: Execute Generation & Track Progress

For each shot:
1. Attach required Ingredients (`+` / `@`) or upload staged `Start` / `End` frames.
2. Fill `"What do you want to create?"` (or `"Що ви хочете створити?"`) and click **`Start generation`** (`→`) **once** (Submit-Once rule).
3. Record the active job card, live quote, and pending state. Wait patiently for rendering to finish (typically 30 seconds to several minutes — do not reload or double-submit; if a timeout occurs, inspect project history first before considering a retry).
4. Reconcile and record the shot's live credit cost into `Spent Credits` in `storyboard.md` once generation completes.

### Step 6: Visual QC, Recovery & Tier-Safe Download

Inspect rendered video cards in `All media` / `Videos`:

- **Visual Quality Checklist**: Check for (a) character/object identity drift, (b) anatomy/hand distortion, (c) unexpected text artifacts, (d) frozen/static frames or jarring jump cuts, (e) policy refusal or error banners.
- **Error Recovery**:
  - *Transient error*: Retry once automatically (re-verifying credit budget first).
  - *Safety/policy block*: Soften sensitive phrasing slightly once in `auto` mode (or report and ask in `checkpoint` mode); never try to bypass safety policies.
  - *Continuity defect*: Suggest extracting a **`Save frame`** from the prior shot and re-rendering in `Frames` mode, or reducing attached Ingredients to 1–2.
- **Card Actions & Tier-Safe Download (`More options` -> `Download`)**:
  - `270p Animated GIF` (0 credits — quick previews)
  - `720p Original size` (0 credits — available on all plans)
  - **`1080p Upscaled`** (**recommended default** on Plus/Pro/Ultra — 0 credits for standard 1–10s clips; for clips longer than 10s, read the live credit tag next to `1080p Upscaled` in the Download submenu and confirm if >0 credits in `checkpoint` mode / check `Max Budget`)
  - **`4K Upscaled · 50+ credits`** (**Google AI Ultra ONLY** — 50 credits for 1–10s clips, +5 credits per extra second beyond 10s):
    - If detected tier is **Free / Plus / Pro**: Do **not** click `4K Upscaled`. Inform the user it requires Google AI Ultra and offer **`1080p Upscaled`** instead.
    - If detected tier is **Ultra**: Read the exact live credit badge (especially for 11–15s+ clips), confirm in `checkpoint` mode, and check `Max Budget` in both modes before selecting.

### Step 7: Persist Resumable State & Organize Local Files

- Update each shot's `Status` (`generated`, `favorited`, `needs-retry`, `added-to-scene`, `downloaded`), `Spent Credits`, and local filename inside `storyboard.md`.
- Copy downloaded clips from the browser download directory into `./outputs/shots/<ShotID>.mp4` (or user-specified path) so assets are safely archived locally.
- Hand off to `flow-scene-builder` when the user is ready to sequence, extend, edit, and export the complete scene.
