---
name: flow-image
description: >-
  Generate standalone images, website hero/responsive assets, illustrations, product
  photography, posters, thumbnails, transparent PNGs, depth layers, SVG/local edits,
  and reference-guided visuals in Google Flow's Image mode (Зображення) using
  Nano Banana 3, Nano Banana 2.1 (Thinking level: Low/Medium/High), Nano Banana Pro,
  or Nano Banana 2 Lite via Antigravity's built-in browser. Supports 5 aspect ratios,
  zero-credit x4 checks on Pro/Ultra, Ukrainian/English typography, visual QC, and
  local download. Use whenever creating or editing still images or web assets in Flow.
---

# Flow Image (Standalone AI Image, `Nano Banana 3` & Web Asset Studio)

Generate, edit, visually inspect, and download standalone images and website assets inside **Google Flow** (`https://flow.google.com`) using **`Image` / `Зображення`** mode through Antigravity's built-in `browser` subagent.

Load only the relevant reference guide(s) for the task:
- For **`Nano Banana 3`** prompts, local edits, transparent PNGs, **pixel-locked depth/parallax layers**, **outpainting**, **Day-to-Night / targeted relighting**, editable SVGs, HEX brand fidelity, and 1K/2K/8K workflows: read [Nano Banana 3 Guide](./references/nano-banana-3.md). *(Also apply its scene-first composition rules when the image model is undecided.)*
- For **website hero/mobile slots, 1-sentence Style Anchors, cover-crop math, HTML overlay quiet zones, and frontend asset verification**: read [Website Assets Guide](./references/web-assets.md).
- For **`Nano Banana 2.1`, `Pro`, or `2 Lite`** baseline prompt formulas and Ukrainian typography: read [Image Prompt Craft Guide](./references/image-prompt-guide.md).
- For **full multi-card e-commerce product sets** (hero + Shared Style Line + packshot + lifestyle + variants + multi-ratio ads): hand off to **`flow-ecom-kit`**.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse an active Flow `browser` subagent via `send_message` whenever open; otherwise open `https://flow.google.com/` (`Model: "flash"`) with the Fast-Path Auth & Tier Check.
- Always switch **`Flow Agent` OFF** (Manual Mode) before configuring image settings.
- Always verify the live credit readout (**`Generating will use <N> credits`** / **`Для створення буде використано стільки кредитів: <N>`**).
  - **Live-calibrated Pro/Ultra advantage**: All three `Nano Banana` image models (`2.1`, `Pro`, `2 Lite`) currently show **`0 credits`** on **Pro** (even at `x4` and `Високий рівень` / `High`). When live cost is **`0 credits`**, prefer **`x4`** outputs to give the user 4 candidates at once, and proceed directly without halting for credit confirmation.
  - If live cost is **`> 0 credits`** (e.g., on Free or if pricing changes), enforce `Max Budget` and ask for confirmation in `checkpoint` mode before clicking `Start generation`.

## Workflow

### Step 1: Resolve Image Brief, Model & Parameters

Clarify or infer from the user's request:
- **Purpose & Visual Style**: Product photo, editorial portrait, YouTube thumbnail, poster, concept art, UI visual, social post, or keyframe.
- **Aspect Ratio** (5 supported options):
  - `16:9` — widescreen banners, YouTube thumbnails, landscape keyframes
  - `4:3` — classic editorial, slides, presentations
  - `1:1` — square posts, avatars, product cards, app icons
  - `3:4` — vertical posters, portraits, book/magazine covers
  - `9:16` — Stories, Reels, Shorts, phone wallpapers, vertical video keyframes
- **Model Selection (Check Live Picker Availability First)**:
  - **`🍌 Nano Banana 3`** *(when available in the live picker)* — newest model supporting local targeted edits, transparent PNGs, depth layers, editable SVGs, strict HEX brand mapping, and 1K/2K/8K workflows (see [Nano Banana 3 Guide](./references/nano-banana-3.md)). If a requested model is unavailable in the live picker, report that before switching.
  - **`🍌 Nano Banana 2.1`** *(has `Thinking level` / `Рівень міркування`)*:
    - `Low` / **`Низький рівень`** — rapid rough ideation
    - `Medium` / **`Середній рівень`** — balanced everyday renders
    - `High` / **`Високий рівень`** (*`Дуже ретельно`*) — best for complex scenes, multi-object layouts, strict prompt adherence, and crisp embedded text (recommended default when live cost is `0 credits`)
  - **`🍌 Nano Banana Pro`** *(no Thinking level control)* — strong photographic texture, lighting polish, editorial posters, and brand art direction
  - **`🍌 Nano Banana 2 Lite`** *(no Thinking level control)* — ultra-fast lightweight drafts
- **Output Count**: `x4` when live cost is `0 credits` (recommended so the user gets 4 takes for free); `x1`–`x2` if live cost > 0.
- **Local Reference Images (Optional)**: For style transfer, product compositing, or character consistency.

### Step 2: Stage Local Reference Images (If Any)

If the user provides local files to guide the image generation:
1. Copy each file (`.png`, `.jpg`, `.jpeg`, `.webp`) to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` (single-segment filename).
2. Pass only the bare `<filename>` to the `browser` subagent to upload via `+` -> `Upload media`.

### Step 3: Configure `Image` (`Зображення`) Mode & Verify Live Credits

Instruct the `browser` subagent:
1. Open an existing project (or create a fresh one via `+ New project` and name it cleanly).
2. Verify **`Flow Agent` is OFF** (Manual Mode).
3. Click **`Settings trigger`** (bottom composer pill, e.g., `🍌 Nano Banana 2.1 ▭ x4`) and configure:
   - **Mode**: **`Image` / `Зображення`**
   - **Aspect ratio**: `16:9`, `4:3`, `1:1`, `3:4`, or `9:16`
   - **Model**: `Nano Banana 3` (if exposed), `Nano Banana 2.1`, `Nano Banana Pro`, or `Nano Banana 2 Lite`. **Re-verify aspect ratio, mode, and prompt after switching models** since UI settings can reset.
   - **`Thinking level` / `Рівень міркування`** *(select ONLY when exposed by the active model, such as `Nano Banana 2.1` or `3`; skip for `Pro` and `2 Lite`)*: `Low` / `Низький рівень`, `Medium` / `Середній рівень`, or `High` / `Високий рівень`
   - **Output count**: `x1`, `x2`, `x3`, or `x4`
4. Read the exact live credit indicator: **`Generating will use <N> credits`** / **`Для створення буде використано стільки кредитів: <N>`**.
   - If `0 credits`: proceed directly to Step 4.
   - If `> 0 credits`: check `Max Budget` and confirm in `checkpoint` mode before generating.

### Step 4: Generate & Visually Inspect Candidates

Instruct the `browser` subagent:
1. Attach any uploaded/project visual references via `+` or `@` (if reference-guided).
2. Enter the crafted prompt into `"What do you want to create?"` / `"Що ви хочете створити?"` and click **`Start generation`** (`→`).
3. Wait for all generated cards (`x1`–`x4`) to render under `All media` / `Усі медіафайли` or `Images` / `Зображення`.
4. **Visual Quality Checklist**: Inspect all candidates and check for:
   - Exact subject/product fidelity and clean anatomy/hands
   - Spelling accuracy on any embedded Ukrainian or English text (check every Cyrillic letter carefully!)
   - Clean framing without unwanted cropping, borders, or stray text artifacts
   - Lighting, color harmony, and negative space matching the brief

### Step 5: Pick Winners, Iterate, or Download Locally

- **`Favorite`** the strongest candidate(s) and optionally **`Rename`** them cleanly if they will also be reused as `@` Ingredients or video `Frames` (`Кадри`).
- If defects appear (e.g., garbled text or weak composition): refine the prompt (or switch between `Nano Banana 2.1 · Високий рівень` and `Nano Banana Pro`) and re-run — at `0 credits` on Pro/Ultra, iterating is fast and budget-free!
- **Download**: Click the card's `Download` (`↓`) action (respecting tier rules — avoid Ultra-only `4K` locks on Pro/Plus/Free if an upscale submenu appears), copy saved file(s) into the user's workspace (e.g., `./outputs/images/<name>.png`), and return clickable links plus a concise summary of the winning take.
