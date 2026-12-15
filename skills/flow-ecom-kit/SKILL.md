---
name: flow-ecom-kit
description: >-
  Generate a cohesive, full-store e-commerce product image kit from a single product
  photo or brief inside Google Flow (Nano Banana 3 / 2.1 / Pro) via Antigravity's
  built-in browser. Produces a calibrated hero shot, Shared Style Line, 2-reference
  product+style lifestyle placements, isolated packshots/transparent PNGs, macro detail
  views, variant edits (color/scent/packaging), and multi-ratio ad cards (3:4, 1:1,
  9:16, 16:9) with quiet zones for live HTML prices/CTAs or exact Ukrainian/English
  copy. Use when the user wants a multi-card marketplace, landing, or social ad set
  for a product in Google Flow.
---

# Flow E-Com Kit (Consistent E-Commerce Product Set Studio)

Turn a **single product photo** (or product brief) into a visually unified **e-commerce catalog and ad image set** inside **Google Flow** (`https://flow.google.com`) using Antigravity's built-in `browser` subagent — with zero external API keys.

Read [E-Commerce Prompt Templates](./references/ecom-prompts.md) before crafting the kit stages.

## Prerequisites & Shared Rules

Follow `rules/AGENTS.md`:
- Reuse an active Flow `browser` subagent via `send_message` whenever open; otherwise open `https://flow.google.com/` (`Model: "flash"`) with the Fast-Path Auth & Tier Check.
- Always switch **`Flow Agent` OFF** (Manual Mode) before configuring image settings.
- **Re-verify controls after switching models**: Always re-check `Mode` (`Image` / `Зображення`), aspect ratio, attached `@` references, and prompt text after changing models, as Flow can reset composer parameters.
- **Submit Once & Live Credit Check**:
  - Read **`Generating will use <N> credits`** (`Для створення буде використано стільки кредитів: <N>`) before clicking `Start generation` (`→`).
  - When live cost is **`0 credits`** (as verified for `Nano Banana 2.1`, `Pro`, and `2 Lite` on Pro/Ultra even at `x4`), use **`x4`** outputs to select the cleanest label fidelity and shadows.
  - When live cost is **`> 0 credits`**, check `Max Budget` and validate the full kit batch offline using `skills/flow-budget/scripts/budget.py`, confirming in `checkpoint` mode before each paid submission.
- **Local Upload Staging**: Copy product source photos to `<Artifact Directory Path>/browser_sandbox/uploads/<filename>` (single-segment filename) and pass only the bare `<filename>` to the `browser` subagent.

## Workflow

### Step 1: Audit Product Source & Plan the Kit Matrix

Extract from the user's request:
- **Product Identity & Invariants**: Exact shape, proportions, material/finish, colors, and verbatim label/logo copy (preserving Ukrainian or Latin brand marks).
- **Target Kit Outputs** (select only what the user needs):
  1. **Stage 1 — Calibrated Hero (`3:4` or `1:1`)**: Locks lighting, shadows, lens, and palette.
  2. **Stage 2 — Clean Packshot / Isolated Transparent PNG**: Studio cutout or pure backdrop asset for catalog grids.
  3. **Stage 3 — Lifestyle Placements (`3:4` / `1:1` / `16:9`)**: Product placed into real environments with matching contact shadows and reflections.
  4. **Stage 4 — Macro Detail / Texture Card**: Close-up of label, embossing, material grain, or unboxing texture.
  5. **Stage 5 — Product Variant Edits**: Colorway, flavor/scent, size, or packaging swaps on the locked hero composition.
  6. **Stage 6 — Multi-Ratio Ad & Promo Cards (`3:4`, `1:1`, `9:16`, `16:9`)**: Either clean negative-space layouts for live HTML prices/CTAs or exact quoted Ukrainian/English ad copy.
- **Model Selection**: Prefer **`Nano Banana 3`** (when available in Flow — strongest brand HEX mapping, local edits, and transparent PNGs), **`Nano Banana 2.1`** (`Thinking level: High` / `Високий рівень`), or **`Nano Banana Pro`** (photographic texture and commercial studio lighting).

### Step 2: Lock the `Shared Style Line` & Upload Reference

1. Open or create a dedicated Flow project (e.g., `Ecom — <Product Name>`), upload the user's source product photo (`+` -> `Upload media`), and **`Rename`** it cleanly (e.g., `@product_src`).
2. Define a single invariant **Shared Style Line** (light direction, shadow softness, lens focal length, surface materials, and 3–4 color palette anchors) and save it in the kit brief.
3. Generate **Stage 1 (Hero)** first (referencing `@product_src`), visually inspect all candidates, **`Favorite`** the best take, and **`Rename`** it to `@product_hero` so it acts as **Reference 2 (Style Anchor)** for every downstream shot.

### Step 3: Run 2-Reference Kit Generation (`@product_src` + `@product_hero`)

For each remaining kit card (`Packshot`, `Lifestyle`, `Macro`, `Variants`, `Promo Layouts`):
1. Attach **`@product_src` as Reference 1** (exact product geometry and label) and **`@product_hero` as Reference 2** (exact lighting, color grading, and shadows), repeating the verbatim **Shared Style Line**.
2. Set the target **Aspect Ratio** (`3:4`, `1:1`, `9:16`, or `16:9`), verify `Mode: Image / Зображення` and live credit cost, and click **`Start generation`** (`→`) **once**.
3. For **Variant Edits**, attach `@product_hero` as the sole edit reference and explicitly lock camera, background, lighting, and shadow positions while changing only the target attribute (HEX color, label variant, or cap material).

### Step 4: E-Commerce Visual QC & Organized Export

Inspect every generated card before marking it approved:
- **Geometry & Label Check**: No warped proportions, melted caps/seams, or misspelled brand text/Ukrainian letters (`Ї`, `Є`, `І`, `Ґ`).
- **Physics & Contact Shadows**: Verify the product sits grounded on its surface with shadow direction matching the Shared Style Line (never floating).
- **Alpha & Safe Zones**: For transparent PNGs, inspect edges on both light and dark previews; for promo cards, verify HTML price/CTA quiet zones remain uncluttered.

Download approved winners (`Favorite` first), copy and rename them cleanly into `./outputs/ecom/<product-slug>/` (e.g., `01-hero-3x4.png`, `02-packshot.png`, `03-lifestyle-1x1.png`, `04-variant-sage.png`, `05-ad-9x16.png`), keeping raw alternate takes separate, and deliver clickable links with a concise kit manifest.
