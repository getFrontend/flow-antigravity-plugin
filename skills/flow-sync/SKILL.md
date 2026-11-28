---
name: flow-sync
description: >-
  Manual maintenance skill: run a strictly read-only, zero-credit live audit of
  Google Flow (https://flow.google.com) via Antigravity's built-in browser to capture
  new models, UI changes, tier/credit adjustments, and retired features, then patch
  this plugin's rules, skills, references, and Ukrainian/English documentation. Invoke
  only when explicitly triggered by the user (e.g., /flow-sync); never auto-invoke.
disable-model-invocation: true
---

# Flow Sync (Live Read-Only UI Audit & Bilingual Sync)

Keep `flow-antigravity-plugin` calibrated with the live **Google Flow** web application (`https://flow.google.com`) without spending any credits or mutating user projects.

## Safety & Calibration Rules

1. **Zero Credits & Zero Mutations**: Never click `Start generation`, `Delete`, `Move to trash`, or paid `4K Upscaled` exports during a sync run.
2. **Evidence-First Patching**: Base every addition, rename, or removal strictly on live screenshots, DOM labels, and `/changelogs` entries observed during this audit.
3. **Add, Update & Prune**:
   - **Add** newly launched models, tools, duration limits, or tier options.
   - **Update** renamed buttons, altered routes, credit costs, and tier restrictions (Free/Plus/Pro/Ultra).
   - **Prune** retired models (e.g., models past their `Leaving <Date>` cutoff) and removed controls.
4. **Preserve Bilingual Documentation**: Keep agent-facing files (`plugin.json`, `rules/AGENTS.md`, `skills/*/SKILL.md`, `skills/*/references/*.md`) in concise English, and synchronize user-facing documentation in **both Ukrainian and English inside `README.md` plus `docs/uk/*.md`** whenever features, models, or tiers change.

## Workflow

### Step 1: Load Baseline Checklist & Locate Plugin Root

1. Read [Audit Checklist](./references/audit-checklist.md) to check the previous calibration date, active deprecations, and all 7 canonical Flow surfaces.
2. Resolve the plugin source folder (following any junction/symlink from `~/.gemini/config/plugins/flow-antigravity-plugin` back to the working repository if applicable).

### Step 2: Execute Zero-Credit Live Browser Audit

Delegate to the `browser` subagent (`Model: "flash"`, reusing an active Flow session via `send_message`) at `https://flow.google.com/` using the Fast-Path Auth & Tier Check.

Inspect all 7 surfaces from [Audit Checklist](./references/audit-checklist.md) strictly read-only:
1. **Dashboard (`https://flow.google.com/`)**: Auth signals, tier badge, credit display, promo banners, top navigation (`Flow Music`, `Flow TV`, etc.).
2. **Changelogs (`https://flow.google.com/changelogs`)**: All entries newer than `Last Calibrated`.
3. **Project Workspace (`/project/<id>`)**: Top bar, left sidebar, `Flow Agent` vs. Manual Mode controls, `Account details` tier/credit/watermark options.
4. **Generation Settings (`Settings trigger` in Manual Mode)**:
   - `Image`: aspect ratios, models (`Nano Banana 2.1`, `2 Lite`, `Pro`, or newer), `Thinking level`, output counts, live credit readout.
   - `Video`: `Video type` (`Ingredients`, `Frames`, or new modes), aspect ratios, models (especially verifying whether `Leaving Dec 5` models have been removed), resolution & duration limits, output counts, live credit readout, and whether dedicated Camera/Audio controls appeared.
5. **Characters, Collections & Ingredients (`/project/<id>/character`, `+` / `@` picker)**: Filter tabs, character archetypes, upload flows.
6. **Scenes, Editor (`/project/<id>/edit/<clipId>`) & Download Submenu**: Card actions, Download resolution tiers & credit/plan lock badges (verify whether 4K remains Ultra-only), `Save frame`, `Extend` (`Omni Extend`), inline edit composer models.
7. **Tools (`/project/<id>/tools`) & Create tool (`/project/<id>/create-tool`)**: Tab structure (`My Tools`, `Community`, `Templates`), newly added or removed tools, and `Create tool` starter presets / zero-credit notice.

### Step 3: Build a Structured Drift Diff

Group every verified finding into four buckets:
- **Added**: New models, controls, tools, export tiers, or workflows.
- **Changed**: Renamed UI controls, updated credit costs, tier rule shifts, or new duration ranges.
- **Deprecated**: Newly tagged `Leaving <Date>` models or retiring features.
- **Removed**: Capabilities documented in the plugin that no longer exist live.

### Step 4: Patch Plugin & Sync Ukrainian Docs

1. Patch `rules/AGENTS.md`, `skills/*/SKILL.md`, `skills/*/references/*.md` (including `tier-matrix.md`, `prompt-craft-guide.md`, `tools-catalog.md`, and `audit-checklist.md` with the new calibration date).
2. Update `plugin.json` (`version` bump if meaningful, `description`, `suggestedPrompts`).
3. Synchronize both Ukrainian and English sections of `README.md`, plus affected files under `docs/uk/` (`tiers-and-credits.md`, `skills-reference.md`, `prompting-guide.md`, `audio-guide.md`, `quickstart.md`), so the Ukrainian documentation never drifts behind the skills.

### Step 5: Validate Bundle Integrity

Run `scripts/validate-plugin.ps1` (on Windows) and, if the plugin is installed locally, confirm it loads cleanly via Antigravity's plugin inventory (`GetAllPlugins`).

### Step 6: Deliver Sync Report

Summarize changes grouped by **Added**, **Changed**, **Deprecated**, and **Removed**, including the updated calibration date, detected test-account tier (so Pro vs. Ultra visibility differences are transparent), and clickable links to all edited files.
