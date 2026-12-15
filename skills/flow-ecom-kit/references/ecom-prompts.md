# E-Commerce Product Kit Prompt Templates for Google Flow

Prompt patterns adapted for native **Google Flow** (`Nano Banana 3`, `Nano Banana 2.1`, and `Nano Banana Pro`) using Flow `@` references (`@product_src` and `@product_hero`), inspired by multi-stage e-commerce layering workflows.

## 1. Shared Style Line (Repeat Verbatim Across the Kit)

Define this single style sentence after approving Stage 1 (Hero) and repeat it in every downstream prompt so lighting, lens, and palette stay 100% consistent across all catalog and ad cards:

> `Match @product_hero exactly in color grading, <warm low-key side light from upper left>, soft directional contact shadows to the right, eye-level 85 mm commercial lens, and a muted tactile palette of <charcoal, warm limestone, linen, and brushed brass>.`

## 2. Two-Reference Opening Rule (`@product_src` + `@product_hero`)

Whenever placing the product into new scenes or ratios, always attach **Reference 1 = `@product_src`** and **Reference 2 = `@product_hero`** and open with:

> `The first reference (@product_src) is the exact product: preserve its exact silhouette, proportions, material texture, and verbatim label typography. The second reference (@product_hero) sets the photographic lighting, shadows, and color grading: <paste Shared Style Line>.`

## 3. Stage-by-Stage Prompt Templates

### Stage 1: Calibrated Hero Shot (`3:4` or `1:1`)
> `Commercial editorial product photograph for <category>, vertical 3:4. Place @product_src centered in the lower-middle third on a <matte limestone plinth>. Keep the exact product geometry, material finish, and label text verbatim. <Warm directional key light from upper left>, crisp natural specular highlights, soft grounding contact shadow to the right, 85 mm lens, shallow natural depth of field. Clean quiet background with generous negative space, no extra badges, no watermarks.`

### Stage 2: Clean Packshot / Isolated Transparent PNG (`1:1` or `3:4`)
> `Extract ONLY the exact product from @product_src as a crisp studio packshot. Keep exact proportions, seams, material sheen, and verbatim label copy. <If Flow transparent PNG option is active: Isolated on a transparent background with clean anti-aliased edges, subtle soft contact shadow underneath, no table, no props, no backdrop. | Otherwise: Isolated on a pure seamless #FFFFFF studio background with a soft subtle grounding contact shadow directly beneath the base.>`

### Stage 3: Lifestyle Placement (`3:4` or `16:9`)
> `<Two-Reference Opening Rule>. Place the product naturally on <sunlit oak kitchen counter / bathroom travertine ledge / minimalist desk> alongside 1–2 understated complementary props (<linen napkin, subtle ceramic tray>) positioned behind the focal plane. Product sits firmly with realistic contact shadow and surface reflections matching the Shared Style Line. Zero extra text, zero extra logos.`

### Stage 4: Macro Detail & Craftsmanship (`1:1` or `4:3`)
> `<Two-Reference Opening Rule>. Tight 100 mm macro detail photograph framing the <embossed label texture / brushed metal cap / woven fabric seam / frosted glass finish> of @product_src. Shallow depth of field keeping the focal detail razor-sharp while softly blurring the background edge. Natural tactile surface micro-texture, no distorted lettering.`

### Stage 5: Product Variant Edit (Color / Scent / Edition Swap)
*(Attach `@product_hero` only; keep camera and scene 100% locked.)*
> `Targeted edit on @product_hero: change ONLY the <bottle glass / outer box / ceramic glaze> to <satin sage green #6F8272> and update the small variant line on the label to read exactly "<VARIANT TEXT>". Preserve the exact camera angle, framing, product dimensions, main brand logo, surface plinth, lighting direction, reflections, and shadows verbatim.`

### Stage 6: Multi-Ratio Promo & Detail Cards (`3:4`, `1:1`, `9:16`, `16:9`)
- **Option A — Quiet Zone for Live HTML Prices & Badges (Recommended for Websites/Marketplaces):**
  > `<Two-Reference Opening Rule>. Compose in <9:16 / 1:1 / 16:9> placing the product cleanly in the <lower-right / right third>. Reserve the <top 35% / left 45%> as a calm, uniform low-detail negative-space zone for live HTML headline, price, and CTA overlay. No baked-in text, no price tags, no UI buttons.`
- **Option B — Direct Visual Ad Card with Exact Ukrainian Copy:**
  > `<Two-Reference Opening Rule>. Compose in <9:16 / 3:4> with the product anchored in the lower half. In the clean upper third, render crisp minimalist sans-serif Ukrainian typography in <off-white #F8FAFC> reading exactly: "<КОРОТКИЙ ЗАГОЛОВОК>" above smaller subline "<ПІДЗАГОЛОВОК АБО ЦІНА>". Check every Ukrainian glyph cleanly; no extra gibberish text, no watermarks.`

## 4. Quick E-Commerce QC Checklist

- [ ] Does the product geometry/cap/seam match `@product_src` 1:1?
- [ ] Are all brand words and Ukrainian glyphs (`Ї`, `Є`, `І`, `Ґ`) spelled cleanly without AI distortion?
- [ ] Do contact shadows point in the same direction across every card in the kit?
- [ ] For Option A promo cards, is the HTML text zone quiet and high-contrast?
- [ ] For transparent PNGs, were edges checked on both light and dark backgrounds?
