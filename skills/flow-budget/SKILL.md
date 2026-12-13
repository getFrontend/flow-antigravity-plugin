---
name: flow-budget
description: >-
  Inspect the user's active Google Flow subscription tier (Free, Plus, Pro, or Ultra),
  live credit balance, available models/export tiers, and audit a storyboard or shot
  plan against a credit budget at zero credit cost via Antigravity's built-in browser.
  Use when the user asks to check their Flow credits or plan, verify whether a workflow
  works on Pro vs. Ultra (such as 4K upscaling), or estimate costs before generating.
---

# Flow Budget (Tier, Credit & Compatibility Inspector)

Perform a strictly **read-only, zero-credit** pre-flight audit of the user's Google Flow account (`https://flow.google.com`) and estimate whether a planned production fits their subscription tier and credit budget.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse an active Flow `browser` subagent via `send_message` when available; otherwise open `https://flow.google.com/` (`Model: "flash"`) with the Fast-Path Authentication Check.
- Never click `Start generation`, paid export buttons, or destructive actions during a budget check.

## Workflow

### Step 1: Inspect Account Tier & Live Credits (Zero Cost)

Instruct the `browser` subagent to check the live Flow session:
1. Confirm the signed-in dashboard or active project at `https://flow.google.com/`.
2. Open **`Account details`** (top-right avatar button) and read:
   - Subscription tier badge (`ULTRA`, `PRO`, `PLUS`, or Free / no paid badge).
   - Current credit balance (monthly + daily credits shown in the popover).
   - Watermark toggle availability/state (if present).
3. If the user wants exact per-shot costs for specific models, open a project (or the active one), ensure **`Flow Agent` is OFF** (Manual Mode), open **`Settings trigger`**, select the target mode/model/resolution/duration/output count without clicking `Start generation`, and read **`Generating will use <N> credits`** plus any `Leaving <Date>` deprecation tags.

### Step 2: Cross-Check Against Tier Capabilities & Batch Math

Consult [Tier & Credit Matrix](./references/tier-matrix.md) and evaluate the user's plan or `storyboard.md`:

- **Offline Batch Budget Calculator**: For multi-shot batches, verify exact integer quotes against both the task cap and live available balance using [budget.py](./scripts/budget.py):
  ```bash
  python skills/flow-budget/scripts/budget.py <cap> <committed> <available> <quote1> [<quote2> ...]
  ```
  - Exit `0` (`FITS`): planned quotes fit within both `cap` and `available` balance.
  - Exit `1` (`OVER`): exceeds cap or balance — pause and optimize before submitting.
  - Always reserve pending/unreconciled charges not yet reflected in `available`.
- **4K Upscaling Check**: Flag immediately if the user requested `4K Upscaled` on a **Free, Plus, or Pro** account. Recommend **`1080p Upscaled`** (0 credits for standard 1–10s clips on paid plans) or external local upscaling after download.
- **Model Cost Reality Check**: Replace any Ultra-specific 0-credit assumptions with the exact live `Generating will use <N> credits` values observed on the user's actual account.
- **Duration & Deprecation Check**: Flag any shots using retiring models (`Leaving <Date>`) or clip lengths outside the tier's visible slider/duration options.

### Step 3: Deliver Budget & Optimization Report

Present a concise summary table:
1. **Detected Account State**: Plan tier (`Free` / `Plus` / `Pro` / `Ultra`), live credit balance, and active project (if open).
2. **Estimated Production Cost** (if a `storyboard.md` or shot list exists):
   - Image Ingredients cost
   - Video shots cost (by shot count × output count × live per-run cost)
   - Extensions / inline edits / exports (noting `1080p Upscaled = 0 credits` vs. Ultra `4K Upscaled = 50+ credits`)
   - Total estimated credits vs. live balance & optional `Max Budget` cap
3. **Actionable Optimization Tips** when over budget or on Pro/Plus/Free:
   - Draft blocking in `360p` (`Omni 1.2 Flash`) or `Veo 3.1 - Lite` with `x1` outputs before switching to `720p` hero renders.
   - Generate reusable character/style Ingredients once and reuse `@handles` across shots.
   - Keep `Max Budget: <N> credits` in `storyboard.md` so downstream skills enforce a hard stop automatically.
