---
name: flow-audio-voiceover
description: >-
  Design and generate professional studio voiceover and narrator audio tracks inside
  Google Flow (Omni 1.2 Flash / Veo 3.1) via Antigravity's built-in browser. Enforces
  clean off-screen narration (preventing unintended on-screen lip movement), consistent
  voice profiles or Voice Ingredients, duration-calibrated word counts (3-15s base &
  +10s Extend), and broadcast-style music/SFX ducking. Use when the user wants a
  commercial, documentary, trailer, or explainer voiceover in Google Flow.
---

# Flow Audio: Professional Voiceover & Narrator Director

Craft studio-clean, broadcast-grade **voiceover and narration** prompts for **Google Flow** (`Omni 1.2 Flash` and `Veo 3.1`), ensuring consistent vocal identity across shots, accurate pacing for `3–15s` clips and `+10s` extensions, and zero accidental talking-head lip-sync on silent on-screen actors.

> **Language routing**: If the voiceover must be spoken in **Ukrainian**, combine this skill with **`flow-audio-ukrainian`** (which applies Ukrainian phonology, syllable timing, number expansion, and brand transcription rules).

## When to Use

- Commercials, product promos, brand films, trailers, explainers, and documentaries requiring a polished narrator.
- Keeping one consistent announcer voice across multiple shots or `Extend` (`Подовжити`) hops.
- Recording or layering custom human narration over a Flow clip using Flow's zero-credit `Create tool` → `Voice over` preset when live human recording is preferred.

## Workflow

### Step 1: Lock the Voice Profile (Reusable Across Every Shot)

Define a concise, invariant **Voice Profile** block and save it into the header of `storyboard.md` (or attach an existing Flow **`Voices`** Ingredient via `@voice_handle`):

- **Archetype & Role**: e.g., `Warm commercial narrator`, `Authoritative documentary baritone`, `Crisp modern tech-explainer alto`, `Intimate cinematic storyteller`.
- **Vocal Timbre & Texture**: Pitch range, warmth, breathiness, resonance (`rich low-mid baritone, smooth articulate diction`).
- **Microphone & Acoustic Space**: Always specify dry studio capture so the VO sounds cleanly produced rather than echoing inside the visual scene (`recorded on a close-mic large-diaphragm studio condenser, dry broadcast acoustics, zero room reverb`).
- **Delivery & Cadence**: Pacing (`measured 135 WPM`, `confident upbeat commercial pace`), emphasis, and emotional arc.

### Step 2: Enforce Off-Screen Narration Guard (Critical for `Omni 1.2 Flash`)

When people appear on screen while an off-screen narrator speaks, `Omni 1.2 Flash` can accidentally animate their mouths unless prevented explicitly:

1. State inside the **Visual Layer**: `On-screen people remain silent with natural closed-mouth expressions (no one on screen is speaking).`
2. State inside the **Audio Layer**: `Off-screen studio voiceover narration (disembodied narrator, not spoken by anyone in frame).`
3. Separate the audio prompt into **three clean sub-lines**:
   - **Voiceover**: Voice Profile + exact quoted script.
   - **Mix & Ducking**: `Voiceover sits forward, crisp, and intelligible at broadcast level; subtle background ambience/score ducked softly underneath; no competing background voices or crowd chatter.`
   - **Diegetic SFX**: Light, non-intrusive visual foley that never masks consonants.

### Step 3: Calibrate Script Length to Clip Duration

Never overcrowd a Flow clip — overcrowded scripts cause rushed robotic cadence or mid-word cutoffs at the clip tail. Always leave a **0.4–0.8s clean breathing tail** (essential before `+10s` `Extend` seams!):

| Clip Duration | English Word Budget | Delivery Structure |
| :--- | :--- | :--- |
| **`3s–5s`** | 6–12 words | 1 crisp hook or tagline |
| **`6s–8s`** | 13–20 words | 1–2 concise sentences |
| **`10s` (`Extend` / `Подовжити` hop)** | 20–26 words | 2 clean sentences; start with a tiny breath beat so it never collides with prior tail |
| **`15s` (max `Omni 1.2 Flash` base)** | 30–38 words | 2–3 rhythmic sentences with short natural pauses; finish speaking by `~14.2s` |

*(For Ukrainian scripts, switch to `flow-audio-ukrainian`'s syllable-calibrated limits: 12–17 words for 10s, 22–28 words for 15s.)*

### Step 4: Structure the Voiceover Prompt Block

Assemble each shot's prompt cleanly (keeping visual + audio engineering instructions in English and spoken copy strictly inside quotes):

```text
[VISUALS: framing, @ingredients, silent action, lighting, explicit camera move. On-screen subjects do not speak.]
[AUDIO — VOICEOVER]: Off-screen studio voiceover narration (not spoken by anyone on screen). <Voice Profile: timbre, close-mic dry broadcast condenser, pacing, tone>. Narrator says: "<Exact script calibrated to clip length>"
[AUDIO — MIX & BED]: Voiceover clearly foregrounded; subtle <ambient/instrumental bed> ducked low underneath; gentle <light foley SFX>; no background chatter or competing voices.
```

### Step 5: Draft-Test Economically & Verify Audio QC

1. **Pro/Plus Budget Tip**: Test voice tone, cadence, and script timing first on **`Omni 1.2 Flash · 360p · 15s · x1` (20 credits)** before committing to **`720p · 15s · x1` (60 credits)** — 3× cheaper!
2. **Chained `Extend` (`Подовжити`, max 2 hops)**:
   - Never split a sentence across a `15s -> +10s` boundary. End the base narration on a clean sentence period, then repeat the exact same Voice Profile block in `E01` / `E02` (`Continuing the exact same off-screen studio narrator voice...`).
3. **Voiceover QC Checklist** (inspect playback after render):
   - No unintended lip movement on silent on-screen characters.
   - No mid-word cutoff at the end of the clip.
   - Consistent vocal timbre across consecutive shots/extensions.
   - SFX/music does not overpower speech clarity.
4. **Alternative — Real Human Microphone Voiceover (0 Credits)**:
   - If the user wants to record their own voiceover onto a Flow clip, offer `flow-tools` → `Create tool` (`Створити інструмент`) → **`Voice over`** starter preset (0 credits) combined with a `flow-audio-sfx-only` base video.
