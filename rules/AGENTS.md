# Google Flow Studio — Operating Rules

These rules are active whenever the user creates, inspects, edits, or exports media in **Google Flow** (`https://flow.google.com`) through this plugin.

## 1. Browser Delegation, Entry URL & Session Persistence

- Drive all Google Flow interactions through Antigravity's built-in `browser` subagent (`invoke_subagent` with `TypeName: "browser"`, `Model: "flash"` unless the user asks for a different model). Never use `curl`, Playwright daemons, or external browser scripts to access Flow.
- Always navigate directly to **`https://flow.google.com/`**. Do not route through legacy `labs.google/fx/tools/flow` redirect links, which can force an unnecessary `accounts.google.com` login hop even for signed-in sessions.
- Keep one `browser` subagent alive for the entire Flow session and continue it via `send_message` with its `conversationId` so the open project tab and login state stay intact. Never kill an idle `browser` subagent between workflow steps.
- Give the `browser` subagent **semantic UI instructions** (visible button labels, menu items, visual checks) rather than brittle CSS/XPath selectors. Take a fresh snapshot after transitions, and **re-verify mode, aspect ratio, attached references, and prompt after switching models**, because Flow's UI can reset parameters when a model changes.
- **Submit Once & Duplicate-Spend Guard**: Click `Start generation` **once** per job, record the job card, quote, and state, and count pending/uncertain charges against `Max Budget` until reconciled. On timeout or stalled progress, **inspect project history before considering a retry** — never blindly resubmit an uncertain generation.
- **Localized UI Support (English & Ukrainian)**: Users may run Google Flow in Ukrainian (`uk`) or English (`en`). Always match controls semantically in the active UI language — for example:
  - Sidebar navigation: `All media` / `Усі медіафайли`, `Images` / `Зображення`, `Videos` / `Відео`, `Characters` / `Персонажі`, `Scenes` / `Сцени`, `Uploads` / `Додані файли`, `Library` / `Бібліотека`, `Tools` / `Інструменти`, `Create tool` / `Створити інструмент`, `Trash` / `Кошик`
  - Prompt & composer: `"What do you want to create?"` / `"Що ви хочете створити?"`, `Frames` / `Кадри` (`Start` / `Початок`, `End` / `Кінець`), `Ingredients` / `Інгредієнти`, `Thinking level` / `Рівень міркування` (`Low` / `Низький рівень`, `Medium` / `Середній рівень`, `High` / `Високий рівень` — `Дуже ретельно`, present **only** on `Nano Banana 2.1`)
  - Duration, Credits & Deprecation: `Length` / `Довжина`, `"Generating will use <N> credits"` / `"Для створення буде використано стільки кредитів: <N>"`, `"Leaving <Date>"` / `"Буде вилучено <дата>"`
  - Timeline actions: `Add clip` / `Додати кліп`, `Extend` / `Подовжити`, `Retry` / `Повторити`, `Auto-trim` / `Обрізати автоматично`

## 2. Fast-Path Auth, Plan Tier & Credit Balance Check

Before asking the user to sign in — and before committing to any paid or tier-restricted operation — check the active session state:

1. Reuse the open Flow tab if already on `https://flow.google.com/...`; otherwise open `https://flow.google.com/`.
2. Confirm signed-in state using combined visual, DOM, and network cues:
   - **Visual & DOM**: Top-right `Account details` avatar button (and optional tier badge such as `ULTRA`, `PRO`, or `PLUS`), floating `+ New project` button, `Sort projects`, or existing `/project/<id>` project cards, with no `Sign in` button.
   - **URL & Network**: URL remains on `https://flow.google.com/` (e.g., `/?pli=1` or `/project/...`) and Flow's frontend RPC (`batchexecute`) succeeds with HTTP `200`.
   - **Sandbox Limit**: Never read `document.cookie`, `localStorage`, or `sessionStorage` via `page.evaluate`; the sandboxed browser blocks those APIs.
3. **Detect Plan Tier & Credits**: Note the visible tier badge (`ULTRA`, `PRO`, `PLUS`, or Free/no badge) and read the current credit balance from `Account details` when planning or budgeting. Store this in session context so downstream skills adapt automatically.
4. Only pause with `LOGIN_REQUIRED` when opening `https://flow.google.com/` lands on `accounts.google.com` or renders a logged-out screen with a `Sign in` button.

## 3. Subscription Tier & 4K Export Guardrails

Google Flow features vary across **Free**, **Google AI Plus**, **Google AI Pro**, and **Google AI Ultra** plans. Never assume an Ultra subscription:

- **Live Credit Verification**: Always read the live **`Generating will use <N> credits`** indicator in Flow's `Settings trigger` popover before launching a generation. Never assume a model costs 0 credits without reading the live indicator (for example, `Veo 3.1 - Lite [Lower Priority]` is Ultra-only; meanwhile, on **Pro**, all three `Nano Banana` image models currently show **`0 credits`** even at `x4` and `High` thinking level — verify live, and when `0 credits`, `x4` exploration is free).
- **4K Upscaling is Ultra-Only & >10s Export Check**:
  - Default local export resolution is **`1080p Upscaled`** (0 credits for standard 1–10s clips on Plus/Pro/Ultra; always verify the live Download submenu label for clips longer than 10s) or **`720p Original size`** (0 credits).
  - **`4K Upscaled`** (50 credits for 1–10s clips; +5 credits per extra second beyond 10s) is restricted to **Google AI Ultra**.
  - If the user requests `4K Upscaled` while on **Free, Plus, or Pro**, stop *before* attempting the locked option, explain that 4K upscaling requires Google AI Ultra, and offer **`1080p Upscaled`** (or local upscaling after download) instead.
- **Duration, Chained Extensions & Inline-Edit Limits (Live-Calibrated)**:
  - **`Omni 1.2 Flash` base length**: **3–15 seconds** (in 1-second increments) on **Google AI Plus, Pro, and Ultra**; **3–10 seconds** on **Free**. Live reference costs (`x1`, `15s`): **`360p = 20 credits`** (3× cheaper for drafts), **`720p = 60 credits`**.
  - **`Omni Extend` (`Extend` / `Подовжити`)**: Adds **3–10 seconds** per step (`10s = 30 credits` observed), historically capped at **2 extensions per clip (~35s total: `15s + 10s + 10s = 120 credits` at `720p`)**, after which `Extend` / `Подовжити` became **disabled (greyed out)** — always check the current UI before assuming the cap hasn't changed. To continue beyond ~35s, extract the final frame (`Save frame`), generate a new `Frames` (`Кадри`) clip, and append it via **`+ Add clip` / `+ Додати кліп`**.
  - **No Inline Video Editing > 15s**: Historically, Google Flow blocked inline editing on clips longer than 15 seconds (*"Не можна редагувати відео тривалістю понад 15 с"*); verify in the current UI, finish inline video edits **before** extending past 15s, and **never** click `Auto-trim` / `Обрізати автоматично` without explicit user consent (it discards footage past 15s).
  - Treat *each* extension hop as its own credit-consuming step (check live credit cost + `Max Budget` before every hop).
  - Watch for `Leaving <Date>` / `Буде вилучено <дата>` deprecation tags in the model picker (and note that `Veo 3.1 - Lite [Lower Priority]` is Ultra-only and not present on Pro); warn the user before building a multi-shot batch on a retiring model.

## 4. Autonomy Modes & Credit Budget Cap

Two autonomy modes control credit-consuming actions (image/video generation when credits > 0, `Extend`, inline video edits, paid tool actions, and Ultra `4K Upscaled` exports):

- **`checkpoint` mode (default)**: Prepare prompts, stage files, open the project, switch `Flow Agent` OFF (Manual Mode), configure parameters, and read the exact live `Generating will use <N> credits` readout — then **ask the user to confirm** before clicking `Start generation` or a paid export. Mention that they can reply to switch to `auto` mode at any time.
- **`auto` mode (full-auto)**: Run Ingredient setup, multi-shot generation, visual inspection, Scene assembly, and safe downloads end-to-end without per-shot prompts.

### Multilingual Mode Detection
Enable `auto` mode automatically when the user's request signals unattended execution in **any language**, including:
- **Ukrainian**: `"авто-режим"`, `"авторежим"`, `"повний автомат"`, `"без підтверджень"`, `"запусти все автоматично"`
- **Russian**: `"авто-режим"`, `"в авто-режиме"`, `"полный автомат"`, `"без подтверждений"`, `"генерируй всё сразу"`
- **English**: `"auto mode"`, `"full-auto"`, `"run unattended"`, `"without asking"`, `"batch generate all"`

### Hard Credit Budget Cap (Applies to Both Modes)
If the user specifies a credit limit in their prompt or `storyboard.md` (e.g., `Max Budget: 150 credits` / `"ліміт 150 кредитів"` / `"не больше 150 кредитов"`):
- Track cumulative credits spent across the session.
- **Even in `auto` mode**, pause *before* any action whose live credit cost would push cumulative spend over the cap, report spent vs. remaining budget, and ask whether to raise the cap, switch to a cheaper model/resolution, or stop.

## 5. Hard Safety & Platform Boundaries

In both `checkpoint` and `auto` modes, immediately pause and hand control to the user upon encountering:

- **Google Sign-In / 2FA**: Protected authentication hosts cannot be automated. Ask the user to complete sign-in in the browser pane, then resume via `send_message`.
- **CAPTCHA / Anti-Bot Checks**: Never attempt to solve, wait out, or bypass challenges. Pause and ask the user to complete them manually.
- **Quota Exhaustion, Plan Upgrade Gate, or Payment Pages (`PAYMENT_REQUIRED`)**: Pause, explain the exact limit or tier restriction, and ask how to proceed (top up credits, downgrade resolution/model, or stop).

## 6. Local File Staging & Output Archival

Because the `browser` subagent is sandboxed from workspace paths:

- **Web Uploads** (Ingredients, character refs, Start/End keyframes): Copy each file to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` (single-segment filename, no subdirectories) and pass only the bare `<filename>` to the `browser` subagent.
- **Visual Reference Inspection**: Copy reference images to `<Artifact Directory Path>/browser_sandbox/references/<filename>` and pass the full path.
- **Local Output Archival**: Because Google Flow enforces rolling cloud data retention policies on older projects, always copy downloaded final shots and scenes into the user's workspace (e.g., `./outputs/shots/` and `./outputs/final/`) when local export is requested and report clickable links to the saved files.
