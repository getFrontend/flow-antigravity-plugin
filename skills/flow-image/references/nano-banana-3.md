# Nano Banana 3 in Google Flow

Adapted from Khulan Davaajav, [The ultimate Nano Banana 3 prompting guide](https://cloud.google.com/blog/products/ai-machine-learning/ultimate-prompting-guide-for-nano-banana) (Google Cloud, December 9, 2026), with layering, outpainting, and relighting prompt recipes also adapted from Apache 2.0 / MIT community patterns in [EvoLinkAI/Awesome-Nano-Banana-3-usecases-library](https://github.com/EvoLinkAI/Awesome-Nano-Banana-3-usecases-library) for native **Google Flow UI** (`browser` subagent workflows).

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

## 3. Pixel-Lock & Layer Extraction Table (2.5D / Parallax)

When splitting an approved hero image (`@master`) into aligned compositing layers or a depth map, attach `@master` as the reference and end **every** layer prompt with this exact **Position Lock**:

> `Preserve the exact original framing, perspective, lighting, colors and exact pixel coordinates of the reference image - do not crop, zoom, pan, add borders, or shift anything.`

| Layer | Background Mode | Core Prompt Pattern (Attach `@master`) |
| :--- | :--- | :--- |
| **`L1` Plate (Clean Backdrop)** | Opaque | `Output ONLY the background plate... Completely remove <list every subject AND foreground element explicitly> and seamlessly fill the occluded area.` *(Listing foreground items too prevents duplicate ghosts.)* |
| **Subject Layer** | Transparent | `Extract ONLY <the main subject, including held objects/props>. Remove the background and foreground entirely; where <foreground> covered the subject, restore <part> naturally.` |
| **Foreground Layer** | Transparent | `Extract ONLY <nearest foreground elements>. Remove <subject and background> completely.` |
| **Grayscale Depth Map** | Opaque | `Output a grayscale depth map of the reference: pure white = closest to camera, pure black = farthest. Smooth continuous gradients inside each surface, crisp edges between objects, every silhouette at its exact reference position. <Describe scene depth: e.g., ground is a tilted plane brightest at bottom edge, darker toward top; feet match the brightness of the ground they stand on; plain studio backdrop is uniformly dark.> No colors, no line art, no original lighting shading, no text.` |
| **Near-Lens Overlay (`FG`)** | Transparent | `Create a foreground overlay: draw ONLY 2–4 heavily out-of-focus <droplets / leaves / snow / feathers> very close to the camera in the <top-right and bottom-left> corners. Keep the center subject and product completely clear; everything else empty.` |

## 4. Outpainting / Frame Extension Recipe (`9:16` or `16:9`)

Use this 6-step order when extending a square or tight reference image (`@src`) into a vertical `9:16` poster or wide `16:9` hero banner with space for live copy:

1. **Declare extension**: `Extend this <photo / illustration> into a <vertical 9:16 poster / wide 16:9 banner>.`
2. **Lock the subject**: `Keep <face, hair, outfit, hands, product> EXACTLY as in @src — same style, colors, and relative scale, placed in the <lower-middle / right third> of the new frame.`
3. **Reserve quiet space**: `Extend <upward / leftward>: continue the existing <sky / studio wall / environment> seamlessly to create a calm empty area in the <top 30% / left 45%> reserved for headline copy (no objects there).`
4. **Continue adjacent edges**: `Extend <downward>: continue the <outfit / table / ground> naturally to the frame edge.`
5. **Optional depth framing**: `Add 2–3 softly out-of-focus <leaves / bokeh / droplets> near the bottom corners.`
6. **Clean boundary**: `No text, no logo, no watermark.`

## 5. Day-to-Night & Targeted Relighting Recipes

- **Daytime Photo → Night Scene** *(attach `@day_photo`)*:
  > `Edit @day_photo into the same scene at night, about an hour after sunset. Keep the exact camera, framing, and every object in place. Switch ON <list each fixture and its color>; each fixture casts its own realistic pool of light and reflections on surrounding surfaces. Deep blue-black night sky. Output the full photo.`
- **Switch Off / Recolor a Single Light Source** *(attach `@night_scene`)*:
  > `Edit @night_scene. Switch OFF only <specific fixture, e.g., the warm pendant lamp above the bar> (OR change only its light color to <cool cyan #38BDF8>). <If switching OFF: It becomes an unlit fixture, and every bit of light it cast disappears — its glow, halo, light pool on nearby walls/floor, and reflections on wet or glossy surfaces.> Every other light source stays exactly at its original brightness and color. Same camera, framing, objects, and pixel positions.`
