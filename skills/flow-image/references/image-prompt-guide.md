# Google Flow Image Prompt Craft Guide (`Nano Banana 2.1`, `Pro` & `2 Lite`)

Reference guide for producing sharp, art-directed still images in Google Flow's **`Image` / `Зображення`** mode.

## 1. Choosing the Right `Nano Banana` Model

| Model | `Thinking level` (`Рівень міркування`) | Live Cost on Pro (`x1`–`x4`) | Best Use Cases |
| :--- | :--- | :--- | :--- |
| **`🍌 Nano Banana 2.1`** | ✅ `Низький` / `Середній` / `Високий (Дуже ретельно)` | **0 credits** *(verify live)* | Flagship all-rounder: complex multi-element scenes, strict layout compliance, accurate text/typography (`Високий рівень`), UI/product comps |
| **`🍌 Nano Banana Pro`** | ❌ None | **0 credits** *(verify live)* | Photorealism, cinematic lighting, rich textures, editorial portraits, posters, and brand art direction |
| **`🍌 Nano Banana 2 Lite`** | ❌ None | **0 credits** *(verify live)* | Ultra-fast thumbnails, mood-board ideation, rough style explorations |

> **Tip**: Because all three models currently show `0 credits` on Pro (even at `x4` and `Високий рівень`), generate **`x4`** candidates by default and pick the strongest render instead of settling for the first take.

## 2. Five-Part Still Image Prompt Formula

Keep visual/technical instructions in clear **English** for maximum fidelity (keeping only embedded visible text in Ukrainian or the target display language):

1. **Subject & Composition**: Hero subject, pose/angle, framing (`Overhead flat-lay`, `Editorial studio 3/4 portrait`, `Clean rule-of-thirds hero shot with generous left negative space for headline`).
2. **Environment & Styling**: Surface materials, background depth, props (`matte dark slate surface, subtle condensation droplets, soft out-of-focus studio backdrop`).
3. **Lighting & Mood**: Direction, hardness, color temperature (`soft diffused side key light, crisp warm rim highlight, balanced editorial contrast`).
4. **Camera & Aesthetic Medium**: Lens/render style (`85mm f/1.8 prime lens, natural film grain, ultra-sharp commercial product photography` OR `bold geometric vector poster illustration, clean screenprint texture`).
5. **Embedded Typography (Optional)**: Exact text in double quotes + font style + placement + color contrast.

## 3. Accurate Ukrainian & English In-Image Typography

When generating posters, YouTube thumbnails, packaging, or UI visuals with visible text:

- Prefer **`Nano Banana 2.1` (`Високий рівень` / `High`)** or **`Nano Banana Pro`**, with **`x4`** outputs so you can select the take with 100% clean lettering.
- Keep visible text **short and bold** (2–6 words for headlines/thumbnails) — dense paragraphs degrade glyph accuracy.
- Wrap exact display strings in double quotes and specify language + typography style explicitly:
  - Example (Ukrainian poster/thumbnail):
    `Bold clean white sans-serif Ukrainian Cyrillic headline centered in the upper third reading exactly: "ШВИДКИЙ СТАРТ", subtle drop shadow, crisp letterforms, zero extra gibberish text, zero watermarks.`
- Always inspect every Ukrainian glyph (`Ї`, `Є`, `І`, `Ґ`, `Й`, `Я`) during visual QC before downloading.

## 4. Aspect Ratio Quick Selector

| Ratio | Orientation | Best For |
| :--- | :--- | :--- |
| **`16:9`** | Widescreen | YouTube thumbnails, website hero banners, horizontal video `Frames` (`Початок`/`Кінець`) |
| **`4:3`** | Classic landscape | Slide decks, blog covers, classic photography |
| **`1:1`** | Square | Instagram/Telegram posts, avatars, product catalog cards, icons |
| **`3:4`** | Portrait | Event posters, book covers, editorial portraits |
| **`9:16`** | Tall vertical | Reels/Shorts/TikTok covers, Stories, mobile wallpapers, vertical video keyframes |

## 5. Reference-Guided Generation & Consistency

- Upload local product photos, logos, or character sheets via `+` -> `Upload media` and explicitly state each reference's role in the prompt (`Keep the exact laptop design and app screen layout from the uploaded screenshot; place it on a warm sunlit oak desk...`).
- For characters or props that will later move into `Omni 1.2 Flash` video: generate them on clean neutral lighting first, `Favorite` the winner, and reuse it as an `@` Ingredient or `Кадри` (`Початок`) keyframe.
