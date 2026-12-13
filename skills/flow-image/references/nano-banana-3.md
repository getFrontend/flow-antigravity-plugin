# Nano Banana 3 in Google Flow

Adapted from Khulan Davaajav, [The ultimate Nano Banana 3 prompting guide](https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-nano-banana) (Google Cloud, December 9, 2026) and calibrated for Antigravity's `browser` subagent workflows.

> **Live UI Rule**: Treat specific export controls (transparent PNG, layered depth planes, editable SVG, 8K upscale) as **model/UI capabilities** to verify in the live Flow interface. Never assume an option is exposed without checking the active `Settings trigger` / `Download` menu first; if an option is missing, disclose it and propose a compatible alternative.

## 1. Compose a Clean First Pass

Write a coherent scene in clear English (keeping only embedded visible copy in Ukrainian or the target display language):
- Describe **subject + action**, **setting**, **exact placement in frame**, **intended medium**, and **delivery aspect ratio**.
- Describe **desired empty / negative space positively** (e.g., `"quiet dark matte wall on the left 45% for live HTML headline copy"`). Reserve negative exclusions only for likely failure modes (`"no added lettering"`, `"no watermarks"`).
- For photography: specify **lens**, **camera height/viewpoint**, **light sources & direction**, **material textures**, and **small natural imperfections**.
- Vary lighting, lens, or illustration style independently across iterations to preserve subject identity.
- **References**: Assign each uploaded/attached reference a numbered role and clear boundary (`"Use reference 1 for product geometry only; use reference 2 for the cobalt and copper palette only"`). Verify attachment order after switching modes or models.
- **Reasoning / Thinking Level** *(when exposed by the selected model)*:
  - `Low` (`Низький рівень`) — rapid rough sketches
  - `Medium` (`Середній рівень`) — routine everyday renders
  - `High` (`Високий рівень` / `Дуже ретельно`) — difficult lettering (including Ukrainian Cyrillic), intricate multi-object scenes, or aligned depth layers
- Always re-read the live credit cost after changing settings.

### Wide Hero Example

> A midnight-blue city tram rounds a bend after rain. Use reference 1 for the tram geometry only and reference 2 for the blue and copper palette only. In a wide 16:9 street photograph place the tram in the right third. The left half is a quiet, dark wall for live HTML copy. Eye-level 50 mm view, warm window light reflecting in broken patches on wet asphalt, light grain. No added lettering.

## 2. Seven Advanced `Nano Banana 3` Operations

1. **Local Edit (Targeted Revision)**
   - Identify one target by position, mark, or mask. Specify its exact new state, then finish with a sentence listing **everything that stays fixed**.
   - For rough sketch annotations: explain which marks guide placement and explicitly ask to remove the guide marks.
   - For object removal: include the object's **reflection and shadow** in the edit/mask. Always compare untouched regions against the source.
   - *Example*: `"Change the front tram door on the right to satin copper #B66A43. Follow the existing reflections along its vertical seam. Preserve the window lettering, body panels, wheels, street lighting, viewpoint and empty left half."`

2. **Transparent PNG (Isolated Alpha Asset)**
   - Enable transparency in Flow UI when available. Describe the isolated object, edge details, padding, and whether a faint contact shadow belongs in the alpha channel. Omit scenery and supporting surfaces.
   - Always inspect the exported alpha channel on **both dark and light backgrounds** (do not trust a checkerboard preview alone), checking hair, glass, and edge halos.

3. **Depth Layers (Parallax & Compositing)**
   - Request a **repaired background plate** plus **named transparent planes in back-to-front order** with reconstruction of occluded surfaces, shared canvas dimensions, fixed coordinates, and consistent scale.
   - Reassemble the layers and compare against the master before using for web parallax. If alignment slips, verify aspect ratio and set reasoning to `High` (`Високий рівень`).
   - *Example*: `"Separate the approved scene into three full-canvas 1920 × 1080 files. Restore the tracks and wall behind the tram on the base plate. Isolate the tram with its windows on the middle plane and the nearby branches on the front plane. Both foreground files use alpha. Retain the source scale, positions and crop."`

4. **Editable SVG (Vector + Live Text)**
   - Select layered SVG export if exposed by the UI. Specify separate artwork and live text groups, exact strings, font family, weight, and alignment.
   - Verify the downloaded SVG actually retains editable `<text>` nodes and note which artwork parts remain rasterized. For responsive websites, keep live headings and UI controls in HTML/CSS unless the brief explicitly requires baked SVG.

5. **Brand Fidelity & Packaging**
   - Map each **exact HEX code** to a specific physical surface. Supply the approved typeface or visual sample.
   - For packaging: pair a clean product view with flat artwork and specify curvature, seams, specular highlights, and perspective distortion.
   - Quote every localized string verbatim (including small print) and inspect Ukrainian glyphs (`Ї`, `Є`, `І`, `Ґ`, `Й`, `Я`), logos, and flat brand color fills against the original.

6. **Iterative Versioning & Video Handoff**
   - Save and `Favorite` the approved master before branching. Make **one targeted revision per step**, preserving prior decisions explicitly.
   - Branch alternate versions directly from the sharp master (not from softened re-generations).
   - For `Omni 1.2 Flash` / `Veo 3.1` video handoff: lock camera angle, palette, and subject geometry across keyframes (`Початок` / `Кінець`).

7. **High Resolution (1K / 2K / 8K) & Factual Grounding**
   - Explore compositions at standard/1K/2K resolution first and upscale only the approved winner. Always check actual pixel dimensions and credit cost before requesting large exports (e.g., 4K/8K).
   - For factual diagrams or editorial graphics: verify every name, figure, date, and attribution against authorized source material before delivery.
