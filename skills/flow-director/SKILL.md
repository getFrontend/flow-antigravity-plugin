---
name: flow-director
description: >-
  Plan a Google Flow AI video production: turn an idea, brief, or script (in Ukrainian,
  Russian, English, or any language) into a resumable storyboard.md with consistent
  Ingredients, tier-aware model choices (Omni 1.2 Flash, Veo 3.1, Nano Banana 2.1),
  in-prompt camera choreography, native audio/dialogue cues, and a credit budget cap.
  Use when the user wants to plan a video, build a shot list, or craft Flow prompts.
---

# Flow Director (Tier-Aware Storyboard & Prompt Planner)

Transform a story concept, ad brief, or script into a structured, execution-ready **Google Flow Production Plan** (`storyboard.md`) at **zero credit cost**.

## When to Use

- Planning a short film, commercial, explainer, music video, or social clip series for Google Flow.
- Translating rough briefs (including Ukrainian or Russian requests) into high-adherence Flow prompts while preserving native spoken dialogue in the user's chosen language.
- Creating a resumable `storyboard.md` with an explicit subscription tier target, export tier, and credit budget cap for `flow-ingredients`, `flow-generate`, and `flow-scene-builder`.

## Workflow

### Step 1: Capture Creative Brief, Tier & Budget

Extract parameters from the user's request (ask concise clarifying questions only when essential details are missing):

- **Concept & Format**: Story premise, visual style, mood, target duration, and pacing.
- **Aspect Ratio**: `16:9` (widescreen, default) or `9:16` (vertical/Reels/Shorts) for video; `16:9`, `4:3`, `1:1`, `3:4`, or `9:16` for Image Ingredients.
- **Account Tier & Credit Budget**:
  - Note the user's Google Flow tier (`Free` / `Plus` / `Pro` / `Ultra`, or `unknown — detect via flow-budget`).
  - Record an optional **`Max Budget`** cap (e.g., `150 credits`) if the user wants strict spend protection.
  - Set **`Export Tier`** safely: **`1080p Upscaled`** by default (works on Plus/Pro/Ultra at 0 credits for 1–10s); allow `4K Upscaled` **only** when the user confirms an **Ultra** subscription.
- **Model & Duration Strategy (Avoid Retiring Legacy Models)**:
  - **Fast blocking / drafts**: `Omni 1.2 Flash` (`360p`, `x1` — **20 credits** for 15s, 3× cheaper than 720p!) or `Veo 3.1 - Lite` (`x1`, or `[Lower Priority]` if available on the user's tier).
  - **Hero video shots**: `Omni 1.2 Flash` (`720p`, **`3s–15s`** in 1-second increments on Plus/Pro/Ultra — **60 credits** for 15s `x1`; **`3s–10s`** on Free; `x1`–`x2` on Pro/Plus, up to `x4` on Ultra).
  - **Long continuous takes (Max 2 `Omni Extend` Hops per Clip)**:
    - Plan a **base clip up to `15s`** (60 cr at 720p), followed by **at most 2 `Extend` (`Подовжити`) hops of `3s–10s` each** (`+10s = 30 cr` each, max **~35s / 120 cr** per clip). After 2 extensions, `Extend` becomes disabled.
    - If a continuous sequence must exceed **35 seconds**, split it into a **Part A** (≤35s) and **Part B** linked via **`Save frame` -> new `Frames` (`Кадри`) clip -> `+ Add clip` (`+ Додати кліп`)** in the Scene timeline.
    - **Inline-Edit Rule**: Schedule any inline video edit on a clip **before** extending it past 15s (Flow disables inline editing on clips >15s).
  - **Image & Keyframe Assets**: `Nano Banana 3` (when available — best for targeted edits, transparent PNGs, depth parallax layers, and HEX brand fidelity), `Nano Banana 2.1` (`Thinking level: High` recommended when `0 credits`), `Nano Banana Pro` (photorealism/posters), or `Nano Banana 2 Lite` (fast drafts). For website hero/mobile slots, consult [Website Assets Guide](../flow-image/references/web-assets.md).
  - Avoid defaulting to models flagged `Leaving <Date>` in Flow's model picker.
- **Local Reference Files**: Any character art, product photos, logos, or start/end frames already on disk.
- **Autonomy Mode**: Detect `auto` mode cues in any language (Ukrainian, Russian, English, etc.) or default to `checkpoint`.

### Step 2: Design Consistent Ingredients

Identify recurring anchors matching Flow's asset library (`Characters`, `Images`, `Videos`, `Voices`, `Avatars`, `Uploads`):

- **Characters** (e.g., `@taras_courier`, `@maya_architect`) — built via Flow's `Create character` studio, generated as neutral-lit Image Ingredients, or uploaded from disk.
- **Props, Products & Style Anchors** (e.g., `@ceramic_cup`, `@kyiv_twilight_palette`).

For every Ingredient, define:
- Handle (`@slug`, lowercase ASCII with underscores)
- Category (`Characters`, `Images`, `Uploads`, `Voices`)
- Source (`upload` with local path, `character-builder`, or `generate` with a crisp `Nano Banana 2.1` prompt)
- Invariant traits (wardrobe, age, silhouette, color palette, material texture)

### Step 3: Craft Cinematic Prompts & Continuity Plan

Read [Prompt Craft Guide](./references/prompt-craft-guide.md) before drafting shot prompts.

Key rules:
1. **No separate Camera Control UI**: Always encode framing, lens, and camera movement directly inside the shot prompt.
2. **Audio Track Routing (Use Specialized Audio Skills)**:
   - **Professional Voiceover / Narrator** -> apply **`flow-audio-voiceover`** (locks a reusable studio Voice Profile, adds off-screen silence guards so actors don't move lips, ducks music/SFX, and calibrates word count to clip length).
   - **Strictly Zero-Voiceover / Pure SFX** -> apply **`flow-audio-sfx-only`** (enforces hard Zero-Speech Lock + 3-layer pure Foley/ambience soundscape so `Omni 1.2 Flash` never hallucinates chatter or narration).
   - **Ukrainian Speech (VO or On-Screen Dialogue)** -> apply **`flow-audio-ukrainian`** (EN visual/camera directions + pure Ukrainian Cyrillic speech, explicit `uk-UA` phonology anchor, zero raw digits/Latin brands, Ukrainian syllable budgets for `15s` and `+10s`, and `360p` 20-credit audio pre-flight tests).
3. **Limit Ingredients per Shot**: Attach **1–3 Ingredients** max per shot to avoid identity bleed.
4. **Plan Continuity Explicitly**: Decide where to cut, where to extract a **`Save frame`** into `Video -> Frames` (`Start` slot), and where to use **`Extend`** (`Omni Extend`) in the timeline editor.

### Step 4: Write Resumable `storyboard.md`

Save the plan to `storyboard.md` in the active project workspace (or artifact directory if no workspace is open) using this structured schema so downstream skills can track status and resume interrupted runs cleanly:

```markdown
# Flow Production Plan: <Title>

- **Project Name**: <Flow project name>
- **Detected / Target Tier**: Pro | Ultra | Plus | Free | detect-on-open
- **Max Budget**: <N credits | unlimited>
- **Spent Credits**: 0
- **Export Tier**: 1080p Upscaled
- **Aspect Ratio**: 16:9
- **Default Video Model**: Omni 1.2 Flash (720p, 8s)
- **Default Image Model**: Nano Banana 2.1 (Thinking: Medium)
- **Audio Mode**: voiceover | sfx-only | ukrainian-speech | mixed
- **Voice Profile (if speech/VO)**: <invariant studio timbre/pacing or @voice_handle, else none>
- **Autonomy Mode**: checkpoint | auto

## Ingredients

| Handle | Category | Source | Status | Local Path / Generation Prompt |
| :--- | :--- | :--- | :--- | :--- |
| `@hero` | Characters | generate | pending | ... |

## Shot List

### S01 — <Shot Title>
- **Status**: pending
- **Video Type**: Ingredients | Frames
- **Ingredients / Frames**: `@hero`
- **Model**: Omni 1.2 Flash (720p, 15s, x1)
- **Prompt**: ... (English visual + framing + explicit camera move)
- **Audio**: ... (ambient, SFX, and spoken dialogue with language tag)
- **Extensions (`Omni Extend`, 3–10s each, max 2 per clip -> ~35s cap)**:
  - `E01` (`pending`, `+10s`, ~30 cr, optional ref): Continuation prompt picking up directly from the end of S01...
  - `E02` (`pending`, `+10s`, ~30 cr, optional ref): Final extension hop picking up from E01 (for >35s, use `Save frame` -> S02 `Frames` + `Add clip`)...
- **Continuity**: Cut to S02 | Save frame -> S02 Start | Extend chain above
- **Notes / Downloaded File**: —
```

### Step 5: Hand Off Cleanly

Present a short summary of the storyboard (in the user's conversation language) showing:
- Number of Ingredients and shots
- Tier compatibility check (especially confirming `1080p Upscaled` on Pro vs. optional `4K` on Ultra)
- Next step options:
  1. Run `flow-budget` to check live account credits at 0 cost.
  2. Run `flow-ingredients` + `flow-generate` in **checkpoint mode** (confirming live credits before each run) or **auto mode** (with optional credit budget cap).
