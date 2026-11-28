---
name: flow-audio-ukrainian
description: >-
  Generate clean, natural, accent-accurate Ukrainian (uk-UA) audio tracks — both
  off-screen voiceover and on-screen lip-synced dialogue — tailored specifically for
  Google Flow's Omni 1.2 Flash model. Handles EN-visual/UK-speech separation, Russian
  phonetic bleed prevention, brand/loanword Cyrillic transcription, Ukrainian number
  and abbreviation expansion, syllable timing for 3-15s clips and +10s Extend hops, and
  budget-safe 360p audio pre-checks. Use whenever generating Ukrainian speech in Flow.
---

# Flow Audio: Native Ukrainian Audio Engineer (`Omni 1.2 Flash`)

Craft and execute **authentic, natural Ukrainian (`uk-UA`) voiceovers and dialogues** in **Google Flow** (`Omni 1.2 Flash`), applying model-specific linguistic, phonetic, and timing techniques that eliminate robotic cadence, accent drift, and digit/loanword mispronunciations.

Read [Ukrainian Omni 1.2 Flash Audio Guide](./references/ukrainian-omni-guide.md) for full word/syllable budgets, brand phonetic transcription tables, and audio defect fixes.

## Core Principles for `Omni 1.2 Flash` Ukrainian Speech

1. **Strict Language Separation (EN Engineering + UK Verbatim Speech)**:
   - Write **all visual, camera, lighting, acoustic, and voice-profile directions in English** so `Omni 1.2 Flash` follows directing instructions with maximum reliability.
   - Write **only the exact spoken script in clean Ukrainian Cyrillic** inside double quotes — never put English stage directions, parentheses, or brackets inside the quoted Ukrainian text (or the model may read them aloud).
2. **Explicit Ukrainian Phonology Anchor (Prevents Russian & English Bleed)**:
   - Always anchor the speech directive explicitly:
     `spoken in pure, natural modern Kyiv Ukrainian (uk-UA), native Ukrainian speaker, authentic Ukrainian phonetics (soft voiced 'г', clear unreduced unstressed 'о', crisp 'и' and 'і'), zero Russian accent, zero English accent:`
   - Avoid Russian-Ukrainian near-homographs or calques when an unmistakably Ukrainian word fits naturally — distinctive Ukrainian vocabulary (`щойно`, `тримай`, `справді`, `нарешті`, `працює`, `дізнайся`, `поглянь`) locks the model's acoustic decoder firmly into `uk-UA`.
3. **Mandatory Script Pre-Processing (Before Putting Text into Flow)**:
   - **Expand ALL numbers into Ukrainian words in the exact grammatical case** (`15 с` → `п'ятнадцять секунд`, `250 кредитів` → `двісті п'ятдесят кредитів`, `720p` → `сімсот двадцять пі` or rephrase as `висока якість`). Raw digits trigger English or Russian number-reading glitches.
   - **Expand ALL abbreviations & symbols** (`%` → `відсотків`, `грн` → `гривень`, `хв` → `хвилин`, `ШІ` → `штучний інтелект`).
   - **Phonetically transcribe Latin brands / tech loanwords into Ukrainian Cyrillic** inside the spoken quotes (`Google Flow` → `Ґуґл Флоу`, `Antigravity` → `Антиґравіті`, `Pro` → `Про`, `AI` → `ей-ай` or `штучний інтелект`) — raw Latin tokens mid-sentence cause sudden English accent shifts.
   - **Avoid stress homograph traps** (*за́мок* / *замо́к*, *о́рган* / *орга́н*, *пла́чу* / *плачу́*): rephrase or give unmistakable context; use natural Ukrainian punctuation (commas, em-dash `—`) to shape breath pauses cleanly.

## Workflow

### Step 1: Choose Mode (Off-Screen Voiceover vs. On-Screen Dialogue)

- **Mode A — Off-Screen Ukrainian Voiceover (Narrator)**:
  - Pair with `flow-audio-voiceover` rules: explicitly state `On-screen people remain silent with mouths closed` + `Off-screen studio condenser voiceover narration, dry broadcast sound`.
- **Mode B — On-Screen Lip-Synced Ukrainian Dialogue**:
  - Use a clear **medium close-up or 3/4 portrait** with unobstructed face/lips, **1 speaker per shot** (or at most 2 alternating beats on a `15s` clip), and name the speaker via `@character_handle` (`@taras_courier looks warmly at camera and speaks in pure, natural modern Kyiv Ukrainian...`).

### Step 2: Fit Script to Ukrainian Syllable Budget

Ukrainian words average ~2.7–3.2 syllables (longer than English). Always verify word & syllable counts before generating so speech finishes cleanly with a **0.5–0.8s breathing tail**:

| Clip Length (`Omni 1.2 Flash`) | Max Ukrainian Words | Target Syllables | Notes |
| :--- | :--- | :--- | :--- |
| **`5s–6s`** | 6–10 words | ~20–28 | 1 crisp hook |
| **`8s–10s`** (or **`+10s` `Подовжити` hop**) | 12–17 words | ~35–48 | 1–2 short phrases; never split a sentence across an `Extend` seam |
| **`15s`** (max base on Plus/Pro/Ultra) | 22–28 words | ~62–80 | 2–3 rhythmic phrases; finishes by `~14.2s` |

### Step 3: Assemble the Calibrated Prompt

```text
[VISUALS: crisp English framing, @ingredients, action, lighting, explicit camera move. <If VO: On-screen subjects remain silent, mouths closed.>]
[AUDIO — UKRAINIAN SPEECH]: <Off-screen studio condenser voiceover narration | OR On-screen lip-synced speech by @character>. <Voice timbre, age, warm/confident pacing, dry studio acoustics if VO>. Spoken in pure, natural modern Kyiv Ukrainian (uk-UA), native Ukrainian pronunciation (soft voiced 'г', clear unstressed 'о', crisp 'и'/'і'), zero Russian or English accent: "<Pre-processed pure Cyrillic Ukrainian script — zero digits, zero Latin tokens, calibrated to syllable budget>"
[AUDIO — MIX & AMBIENCE]: Ukrainian voice clearly foregrounded; subtle <ambient bed / soft Foley> ducked cleanly underneath; no competing background voices.
```

### Step 4: Budget-Smart 2-Stage Validation on Pro/Plus (`360p` → `720p`)

Because `Omni 1.2 Flash · 360p · 15s · x1` costs only **20 credits** vs. **60 credits** at `720p`:
1. **Stage 1 — Audio Pre-Flight Draft (`360p`, 20 cr)**: Generate a `360p` test take first whenever the script contains brand names, technical terms, emotional emphasis, or delicate lip-sync.
2. **Listen & Audit Ukrainian Audio QC**:
   - Check accent purity (no Russian *akanie* / hard `г`, no English cadence on transcribed brands).
   - Check every word's stress (`наголос`), endings, and lip-sync (if on-screen).
   - Check that the final syllable finishes comfortably before the clip ends.
3. **Stage 2 — Hero Render (`720p`, 60 cr)**: Once the Ukrainian wording and timing pass cleanly (adjusting phonetic spelling or trimming 2–3 words if rushed), run the `720p` hero render — and if extending (`Подовжити`, `+10s = 30 cr`, max 2 hops), keep the exact same Voice Profile + Ukrainian phonology anchor on every hop!

### Step 5: Sync to `storyboard.md`

Record the pre-processed Ukrainian spoken line (separate from any display subtitles, which can keep digits and Latin brand spellings!) in each shot's `Audio` block inside `storyboard.md`.
