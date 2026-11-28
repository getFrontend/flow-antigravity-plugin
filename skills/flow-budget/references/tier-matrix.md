# Google Flow Subscription Tiers & Credit Matrix (Calibrated 2026-11-28)

Use this reference to tailor production plans, export settings, and credit budgets to the user's actual Google AI plan. Always prefer live numbers observed in Flow's `Account details` and `Settings trigger` (`Generating will use <N> credits`) whenever they differ from baseline figures below.

## 1. Plan Comparison

| Capability | Free | Google AI Plus | Google AI Pro | Google AI Ultra |
| :--- | :--- | :--- | :--- | :--- |
| **Credit Allowance** | **50 / day** *(expire daily, no rollover)* | **250 / month** | **1,000 / month** | **10,000–25,000 / month** |
| **Top-Up Credits** | Not available | Limited | Eligible | Eligible |
| **Default Safe Export** | `720p Original` / `270p GIF` | `1080p Upscaled` (0 cr for 1–10s; check live label if >10s) | `1080p Upscaled` (0 cr for 1–10s; check live label if >10s) | `1080p Upscaled` (0 cr for 1–10s; check live label if >10s) |
| **`4K Upscaled` Export** | Locked (Ultra only) | Locked (Ultra only) | Locked (Ultra only) | Available (50 cr for 1–10s, +5 cr/sec after) |
| **Video Models Available** | `Omni 1.2 Flash`, `Veo 3.1 - Lite` *(check live picker)* | `Omni 1.2 Flash`, `Veo 3.1 - Lite` *(check live picker)* | `Omni 1.2 Flash`, `Veo 3.1 - Lite` *(no `[Lower Priority]` on Pro; 3 legacy models retiring Dec 5)* | `Omni 1.2 Flash`, `Veo 3.1 - Lite`, **`Veo 3.1 - Lite [Lower Priority]`** *(frequently 0 cr)* |
| **Zero-Credit Perks** | `Create tool` (0 cr); verify image models live | `Create tool` (0 cr); verify image models live | `Create tool` (0 cr) + **all 3 `Nano Banana` image models (`2.1` / `Pro` / `2 Lite`, up to `x4`) verified `0 cr` live** | `Create tool` (0 cr), `Nano Banana` image models (`0 cr`), `Veo 3.1 - Lite [Lower Priority]` frequently `0 cr` |
| **`Omni 1.2 Flash` Base Length** | **3–10s** (1s increments) | **3–15s** (1s increments) | **3–15s** (1s increments) | **3–15s** (1s increments) |
| **`Omni Extend` (`Подовжити`)** | +3–10s per hop (max 2 hops per clip) | +3–10s per hop (**max 2 hops / ~35s per clip**) | +3–10s per hop (**max 2 hops / ~35s per clip**) | +3–10s per hop (**max 2 hops / ~35s per clip**) |

## 2. Live-Calibrated Credit Benchmarks (`PRO` Account, Observed 2026-11-28)

Always verify live numbers inside Flow (`Generating will use <N> credits` / `Для створення буде використано стільки кредитів: <N>`), as Google adjusts pricing periodically:

| Action | Model, Resolution & Settings | Observed Credits | Notes |
| :--- | :--- | :--- | :--- |
| **Still Image Generation (`x1`–`x4`)** | `Nano Banana 2.1` (`Низький`/`Середній`/`Високий рівень`), `Nano Banana Pro`, `Nano Banana 2 Lite` | **0 credits** | Verified `0 cr` on **Pro** even at `x4` + `Високий рівень`; `Thinking level` exists **only** on `Nano Banana 2.1` |
| **Base Video Draft (`x1`)** | `Omni 1.2 Flash · 360p · 15s` | **20 credits** | **3× cheaper** than 720p — ideal for blocking & Ukrainian audio pre-checks on Pro/Plus |
| **Base Hero Video (`x1`)** | `Omni 1.2 Flash · 720p · 15s` | **60 credits** | Max base length on Plus/Pro/Ultra (~4 cr/s) |
| **Single Extension (`Extend` / `Подовжити`)** | `Omni 1.2 Flash · +10s` | **30 credits** | Max duration per extension hop (~3 cr/s) |
| **Max Extended Single Clip (`15s + 10s + 10s`)** | `Omni 1.2 Flash · 720p · 35s` | **120 credits** | `60 + 30 + 30`; after 2 extensions, `Extend` / `Подовжити` greys out |
| **Continuation Past 35s** | `Save frame` + new `Frames` clip + `+ Add clip` | New base cost (20 or 60 cr) | Bypasses the 2-extend per-clip cap cleanly inside the Scene timeline |

> **Hard Editor Limit (>15s)**: Inline video editing is disabled on clips longer than **15 seconds** (Flow shows an `Auto-trim` / `Обрізати автоматично` prompt). Always run inline edits on the ≤15s base clip *before* extending.

## 3. Tier-Specific Guardrails for Agents

### On Free / Plus / Pro
- **Never select `4K Upscaled`**: Warn the user before clicking and export in **`1080p Upscaled`** (or `720p Original size` if `1080p` is unavailable on Free).
- **Conserve monthly credits**:
  - Use **`x1`** (or **`x2`** max) output count during exploration instead of `x4`.
  - Block motion and timing at `360p` (`Omni 1.2 Flash`) or `Veo 3.1 - Lite` before committing to `720p` hero shots.
  - Reuse saved Ingredients (`@handles`) and `Save frame` keyframes rather than re-rolling full scenes from scratch.
- **Always read live credit readouts**: Never assume `Nano Banana 2.1` or `Veo 3.1 - Lite` costs 0 credits on Pro/Plus/Free.

### On Google AI Ultra
- **`4K Upscaled` still requires explicit confirmation in `checkpoint` mode**: Costs 50 credits for 1–10s clips plus 5 credits per extra second beyond 10s.
- **Batch drafting advantage**: `Veo 3.1 - Lite [Lower Priority]` (when showing 0 credits) is ideal for zero-cost pre-visualization before upgrading approved shots to `Omni 1.2 Flash` (`720p`).

## 4. Data Retention Reminder

Google Flow applies rolling cloud retention guidelines to older projects and creations. Always archive final approved videos and keyframe assets locally via `Download media` or `Download project` once a production completes.
