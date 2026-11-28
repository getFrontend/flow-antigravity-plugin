---
name: flow-audio-sfx-only
description: >-
  Engineer strictly speech-free, zero-voiceover audio tracks (pure Foley, diegetic SFX,
  environmental soundscapes, ASMR textures, and optional instrumental-only music) for
  Google Flow (Omni 1.2 Flash / Veo 3.1). Blocks hallucinated narrator speech, crowd
  chatter, radio voices, and accidental talking. Use when the user wants pure sound
  design without any voiceover or dialogue, or clean SFX footage for external dubbing.
---

# Flow Audio: Strictly Zero-Voiceover SFX & Soundscape Engineer

Build rich, cinematic, **100% speech-free** audio prompts for **Google Flow** (`Omni 1.2 Flash` and `Veo 3.1`) — ideal for product showcases, ASMR reels, atmospheric B-roll, cinematic landscapes, and clean master clips destined for external voiceover/dubbing.

## Why a Dedicated SFX-Only Workflow Matters

Left unconstrained, `Omni 1.2 Flash` frequently generates unwanted vocal artifacts — especially when humans, screens, cafés, offices, or city streets appear in frame (muffled background radio, fake podcast chatter, whispered gibberish, or unrequested narrator lines). This skill prevents vocal leaks structurally.

## Workflow

### Step 1: Apply the Hard Zero-Speech Lock (Mandatory)

Include both a **visual silence cue** (whenever people or screens appear) and an **explicit audio negative block** in every shot prompt:

- **Visual cue (if people/screens are visible)**: `All people on screen remain completely silent with natural closed mouths; no lip movement, no speaking, no phone calls.`
- **Audio Zero-Speech Lock**: `Strictly NO voiceover, NO narration, NO spoken dialogue, NO human voices, NO whispering, NO singing, NO vocal choir, NO background crowd chatter, and NO muffled TV or radio speech. Pure non-vocal sound design only.`

### Step 2: Build the Three-Layer Pure Soundscape

Design the audio from concrete physical materials and acoustics so the model fills the audio spectrum with crisp, intentional sound instead of defaulting to speech:

1. **Layer 1 — Acoustic Space & Ambience Bed** *(continuous room tone / atmosphere)*:
   - Define the exact environment and air texture: e.g., `quiet modern studio room tone`, `steady evening rain pattering on metal awning`, `soft pine wind across an empty mountain ridge`, `subtle hum of distant evening trams (no street voices)`.
2. **Layer 2 — Frame-Locked Diegetic Foley & Micro-SFX** *(tied 1-to-1 to visible actions)*:
   - Name exact materials and contact physics: e.g., `crisp aluminum laptop hinge clicking open`, `tactile mechanical keyboard switches`, `thick ceramic cup setting down gently on solid oak`, `espresso crema pouring with soft liquid hiss`, `wet leather boots stepping on stone`.
   - For `10–15s` clips, sequence 2–3 distinct foley events in chronological order matching visual beats (`early beat -> mid beat -> final beat`).
3. **Layer 3 — Optional Non-Vocal Score / Transitions** *(only if requested)*:
   - If the user wants music, specify **purely instrumental** instrumentation with explicit vocal exclusion: e.g., `minimalist warm felt-piano and soft analog synth pad, strictly instrumental only, no vocals, no humming, no lyrics`.
   - If the user wants pure raw SFX (for external editing/dubbing): explicitly add **`No background music, pure raw diegetic SFX and ambience only.`**

### Step 3: Format the SFX-Only Prompt Block

```text
[VISUALS: framing, @ingredients, concrete physical actions, lighting, explicit camera move. Any people on screen remain completely silent with mouths closed.]
[AUDIO — STRICT SFX ONLY]: Strictly NO voiceover, NO narration, NO spoken dialogue, NO human voices, NO singing, NO crowd chatter, NO muffled radio/TV speech. Pure diegetic SFX and ambience only.
- Ambience bed: <continuous spatial environment>
- Synchronized Foley / SFX: <material-specific sound 1> -> <material-specific sound 2> -> <material-specific sound 3>
- Music policy: <No music, raw SFX only | OR subtle strictly instrumental <instruments>, zero vocals>
```

### Step 4: Seamless Soundscape Across `Extend` (`Подовжити`) & Scene Cuts

- **For `+10s` `Extend` hops (max 2 per clip)**: Always repeat the **exact same Ambience Bed** and **Zero-Speech Lock** at the start of `E01` / `E02` (`Continuing the exact same quiet rain ambience and studio room tone, strictly no voiceover or speech...`) so the audio floor never jumps abruptly at the `15s` or `25s` seam.
- **For multi-shot `Scenes` (`Сцени`)**: Keep consistent acoustic intensity across cuts unless a deliberate scene/location contrast is planned.

### Step 5: Vocal-Leak Audio QC & Remediation

Inspect rendered playback specifically for audio leaks:

| Defect Detected | Immediate Prompt Fix |
| :--- | :--- |
| **Unwanted narrator voiceover** | Move `Strictly NO voiceover, NO narration, NO human voices` to the *very first sentence* of the audio block and add richer concrete Foley descriptions so the audio channel is busy with real SFX. |
| **Background café / street chatter** | Replace `"busy café"` or `"crowded street"` with `"empty quiet café"` or `"deserted rain-wet street at dawn, zero pedestrians talking"`. |
| **Muffled radio / TV / phone speech** | Remove words like `"news"`, `"podcast"`, `"call"`, `"radio"`, `"presentation"` from the visual prompt; specify `"muted silent screen"` if a laptop/TV is visible. |
| **Lyrics or choir humming in music** | Switch to `"No music, pure raw Foley and room tone only"` or specify a solo acoustic instrument (`"solo acoustic cello only, strictly no vocals"`). |

*(Pro-tier tip: test tricky silent/ASMR scenes on `Omni 1.2 Flash · 360p · 15s` for **20 credits** before rendering the **60-credit** `720p` hero version.)*
