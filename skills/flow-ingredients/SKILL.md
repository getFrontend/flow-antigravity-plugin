---
name: flow-ingredients
description: >-
  Create or open Google Flow projects, detect account plan/credits, organize Collections,
  build consistent Characters, upload local reference files, and generate reusable Image
  Ingredients (Nano Banana 2.1 / 2 Lite / Pro) via Antigravity's built-in browser.
  Use when setting up a Flow project or building character/prop/style libraries.
---

# Flow Ingredients (Projects, Characters & Asset Library)

Set up a **Google Flow** project (`https://flow.google.com`) and build a clean, reusable **Ingredients** library (`Characters`, `Images`, `Videos`, `Voices`, `Avatars`, `Uploads`) through Antigravity's built-in `browser` subagent.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Delegate to the `browser` subagent (`Model: "flash"`) and reuse its `conversationId` via `send_message`.
- Navigate directly to `https://flow.google.com/` and apply the Fast-Path Auth, Tier & Credit Check.
- Respect `checkpoint` vs. `auto` mode and any `Max Budget` credit cap.
- Pause immediately on Google Sign-In, CAPTCHA, or `PAYMENT_REQUIRED`.

## Workflow

### Step 1: Stage Local Reference Media (If Uploading)

For every local asset to upload (`upload` Ingredients or character references):
1. Confirm the file exists in a supported format (`.png`, `.jpg`, `.jpeg`, `.webp`, `.mp4`, `.mp3`, `.wav`).
2. Copy it to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` using a clean single-segment filename (e.g., `taras_ref.png`).
3. Keep a mapping of `<filename>` -> target `@handle` / asset name.

### Step 2: Open Flow, Detect Tier & Create/Select Project

Instruct the `browser` subagent:
1. Open `https://flow.google.com/` (or reuse the active Flow tab) and verify signed-in signals (`Account details`, `+ New project`, existing project cards, `batchexecute` HTTP `200`).
2. Record the visible **subscription tier badge** (`ULTRA`, `PRO`, `PLUS`, or Free) and check the credit balance in `Account details` if not already known in this session.
3. Open the requested project (`/project/<id>`) or click **`+ New project`** and rename it via the top-left editable title field.
4. Optionally organize the project early using left sidebar **`Library` / `Бібліотека`** -> **`+` (`Create collection`)** or top-right **`+` (`Add media menu`)** -> **`New collection`**.

### Step 3: Gate Credit-Consuming Asset Creation

- **Uploads & Collections**: Cost **0 credits** — proceed immediately in both modes.
- **Generated Image Ingredients / Characters** (`Nano Banana 2.1` / `2 Lite` / `Pro`):
  1. Switch **`Flow Agent` OFF** (Manual Mode) and inspect the live **`Generating will use <N> credits`** indicator in `Settings trigger`. Never assume 0 credits on Pro/Plus/Free accounts.
  2. Check cumulative spend against `Max Budget` (if set) — pause even in `auto` mode if the run would exceed the cap.
  3. In `checkpoint` mode: If live credits > 0, present the asset prompt(s), model, aspect ratio, output count, and exact live credit cost, then wait for confirmation before clicking `Start generation`.
  4. In `auto` mode: Proceed directly while staying within `Max Budget`.

### Step 4: Create Characters, Upload Media, or Generate Image Ingredients

Send semantic steps to the same `browser` subagent:

- **Dedicated `Characters` / `Персонажі` (`/project/<id>/character`)**:
  1. Click **`Characters` / `Персонажі`** in the left sidebar (or top-right `+` -> **`Create character`**).
  2. Choose one of the 6 starter archetypes (`The Eccentric`, `The Professional`, `The Wildcard`, `The Familiar`, `The Wicked`, `The Fantastical`) or enter a custom prompt in `"Describe your character..."`, optionally attaching `+` Ingredients, **`Upload`**, or **`Add from project`**.
  3. Confirm model (`Nano Banana 2.1`), click **`Start generation`**, visually verify the character sheet, and click **`Done`** to save it into `Characters` / `Персонажі`.
- **Upload Local Media**:
  1. Click top-right **`+` (`Add media menu`)** -> **`Upload`**, or prompt composer **`+` (`Add ingredients to the prompt box`)** -> **`Upload media`**.
  2. Upload each staged `<filename>` via file chooser (`setInputFiles`).
  3. Rename uploaded cards via `More options` -> **`Rename`** so `@handle` lookup is unambiguous, and confirm they appear in `All media` / `Усі медіафайли` or `Uploads` / `Додані файли`.
- **Generate Reusable Image Ingredients**:
  1. Verify **`Flow Agent` is OFF** (Manual Mode).
  2. Open **`Settings trigger`** -> select **`Image` / `Зображення`** -> configure Aspect ratio (`16:9`, `4:3`, `1:1`, `3:4`, `9:16`), Model (`Nano Banana 2.1`, `Nano Banana 2 Lite`, or `Nano Banana Pro`), `Thinking level` / `Рівень міркування` (**ONLY on `Nano Banana 2.1`**: `Low`/`Низький рівень`, `Medium`/`Середній рівень`, `High`/`Високий рівень` — skip for `Pro` and `2 Lite`), and Output count (`x4` is recommended whenever the live readout shows `0 credits`, as verified on Pro/Ultra; otherwise prefer `x1`–`x2`).
  3. Enter the prompt in `"What do you want to create?"` / `"Що ви хочете створити?"` and click **`Start generation`** (`→`).
  4. Visually inspect outputs, **`Favorite`** and **`Rename`** the cleanest pick.

### Step 5: Sync `storyboard.md` & Hand Off

- Update each Ingredient's `Status` to `ready` and increment `Spent Credits` in `storyboard.md` (if present).
- Report the active Flow project title, URL, detected tier, updated credit balance, and ready Ingredient table, keeping the `browser` subagent alive for `flow-generate`.
