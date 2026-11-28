# Google Flow Prompt Craft Guide (Omni 1.2 Flash, Veo 3.1 & Nano Banana 2.1)

Reference guide for writing reliable, visually consistent prompts for Google Flow (`https://flow.google.com`).

## 1. Six-Part Video Prompt Blueprint

Structure every video prompt so `Omni 1.2 Flash` or `Veo 3.1` renders coherent motion, optics, and lighting in one shot:

1. **Framing & Optics**: Shot size, focal length, depth of field (`Medium close-up, 50mm anamorphic lens, shallow depth of field, subtle film grain`).
2. **Subject & Ingredients**: Pin Flow assets with exact `@handle` syntax (`@taras_courier wearing an olive waxed jacket and leather satchel`).
3. **Action & Pacing**: Calibrate plot beats to the exact clip length — `3s–8s` fits 1 focused action; **`10s–15s`** on `Omni 1.2 Flash` (Plus/Pro/Ultra) comfortably holds 2 connected beats (e.g., an approach followed by a reveal or brief exchange). For sequences longer than 15s, chain **`Omni Extend`** hops (`3s–10s` per hop) instead of cramming too much into one prompt.
4. **Environment & Atmosphere**: Specific place, weather, surface textures, background motion (`rain-slicked cobblestone street at dusk, warm café window glow, drifting steam`).
5. **Lighting & Color Palette**: Key light direction, practical sources, contrast (`soft cool twilight key from camera left, warm amber practicals in background`).
6. **Explicit In-Prompt Camera Move**: Google Flow does not expose a dedicated Camera Control dropdown — always specify one deliberate movement in the prompt.

## 2. Reliable Camera Movements

Use **one** primary camera action per shot (combining conflicting moves degrades stability):

- **Establishing**: `Locked-off wide shot`, `Slow crane down`, `Steady aerial push-in`
- **Character Focus**: `Slow dolly in`, `Gentle handheld breathing`, `Over-the-shoulder medium shot`
- **Energy & Motion**: `Smooth side tracking shot`, `Low-angle follow cam`, `Controlled pan left to reveal`
- **Reveal / Shift**: `Slow 90-degree orbit around subject`, `Rack focus from foreground cup to background doorway`

## 3. Audio, Foley & Multilingual / Ukrainian Dialogue

Flow's video models generate synchronized ambient audio, SFX, and spoken dialogue natively:

- **Ambient Bed**: Define the room or outdoor acoustics (`soft rain tapping on glass, distant tram hum, quiet café chatter`).
- **Grounded Foley**: Tie SFX to visible physical actions (`ceramic mug clinking onto wooden table, zipper pulling shut`).
- **Spoken Dialogue (Including Ukrainian)**:
  - Keep visual directions in **English**, and wrap spoken lines in quotes with an explicit language + delivery tag.
  - Keep lines concise (**1–2 short sentences** per 6–8s clip) so lip-sync stays natural.
  - Example (Ukrainian): `@taras_courier smiles warmly and speaks in natural, clear Ukrainian: "Ми встигли якраз перед дощем."`
  - Example (English): `@maya_architect speaks in a calm, measured English voice: "Look closely at the third blueprint."`
  - If no speech is wanted, state `No dialogue, natural ambient audio only` to prevent unintended murmuring.

## 4. Visual Consistency Best Practices

- **Neutral Ingredient Sheets**: When generating character or prop Ingredients (`Nano Banana 2.1` / `Nano Banana Pro`), request clean neutral studio lighting and a simple uncluttered background so video models can re-light them accurately in dark, sunlit, or neon scenes.
- **1–3 Ingredients Max per Shot**: Attaching 4+ visual references increases identity drift and composition clutter.
- **Seamless Continuity & Chained `Omni Extend` (Max 2 Hops / ~35s per Clip)**:
  - For hard spatial continuity across a cut from Shot A to Shot B (or to continue beyond the ~35s extend cap): use **`Save frame`** on the last clean frame of Shot A inside the clip editor, feed that frame into Shot B via `Video -> Frames` (`Відео -> Кадри`, `Start` slot), and stitch them in the Scene timeline with **`+ Add clip` (`+ Додати кліп`)**.
  - For continuous single-take sequences up to **35 seconds**: start with an `Omni 1.2 Flash` base shot (up to **`15s`** on Plus/Pro/Ultra — `20 cr` at `360p` / `60 cr` at `720p`), then chain **up to 2 `Extend` (`Подовжити`) hops** of **`3s–10s`** each (`30 cr` per `10s` hop -> `15s + 10s + 10s = 35s`, `120 cr` at `720p`). After 2 extensions, `Extend` greys out.
  - **Prompting each `Extend` hop**: Write only what happens *next* from the exact ending pose, camera momentum, and lighting of the previous clip (do not re-describe the whole opening scene). Optionally attach a reference image / Ingredient on hop 2 to lock character likeness.
  - **Order of operations**: Always finish any **inline video edits** on a clip *before* extending it past 15s, because Flow disables inline editing on clips longer than 15 seconds.

## 5. Model & Resolution Selection by Goal

Always verify live cost via **`Generating will use <N> credits`** (`Для створення буде використано стільки кредитів: <N>`) in Flow's `Settings trigger`:

| Goal | Recommended Model | Observed Cost (`x1`) & Notes |
| :--- | :--- | :--- |
| **Image Ingredients / Character Sheets** | `Nano Banana 2.1` (`Thinking: High` / `Високий рівень`, `x4`) | Verified **`0 cr` on Pro** (even at `x4`); **only** image model with `Thinking level` |
| **Lightweight Image Drafts** | `Nano Banana 2 Lite` | Verified **`0 cr` on Pro**; fast drafts (no Thinking level toggle) |
| **Editorial / Posters / Photorealism** | `Nano Banana Pro` | Verified **`0 cr` on Pro**; rich texture & art direction (no Thinking level toggle) |
| **Video Blocking & Timing Drafts** | `Omni 1.2 Flash` (`360p`, `x1`) or `Veo 3.1 - Lite` (`x1`) | **`360p · 15s = 20 cr`** (3× cheaper than 720p!) |
| **Hero / Long Base Shots (up to 15s)** | `Omni 1.2 Flash` (`720p`, `3s–15s` on Plus/Pro/Ultra; `3s–10s` on Free) | **`720p · 15s = 60 cr`**; 1-second slider increments |
| **Continuous Extensions (up to 35s)** | `Omni Extend` (`+3s` to `+10s`, **max 2 hops per clip**) | **`+10s = 30 cr`**; `15s + 10s + 10s = 35s (120 cr)`. For >35s, use `Save frame` -> new `Frames` clip + `+ Add clip` |
| **Zero-Cost Ultra Blocking** | `Veo 3.1 - Lite [Lower Priority]` | Confirm `0 credits` live; perk applies primarily on Ultra |
| **Legacy / Retiring Models** | Avoid models tagged `Leaving <Date>` | Check Flow's picker before committing a multi-shot plan |
