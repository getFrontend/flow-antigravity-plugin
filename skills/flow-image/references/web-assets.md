# Website & Frontend Assets in Google Flow

Use this checklist whenever generating images or motion backgrounds in Google Flow for **websites, landing pages, hero sections, or web apps**.

## 1. Slot Planning Before Prompting

Read the target component, CSS, and design notes first. For each media slot, record:
- **Desktop & mobile dimensions** (and whether one crop-safe source covers both or two separate crops are needed)
- **CSS `object-fit` & `object-position`** (focal point coordinates)
- **Live HTML text overlay area** (the quiet zone that must stay low-detail and high-contrast)
- **Format, transparency, and motion policy** (poster still, reduced-motion fallback, target file size)

### Responsive Cover-Crop Formula
When using `object-fit: cover`, the visible source fraction is:
- **Horizontally**: $\min(1, \text{container ratio} / \text{source ratio})$
- **Vertically**: $\min(1, \text{source ratio} / \text{container ratio})$

Place the focal subject and adjust `object-position` *before* writing the prompt so mobile/tablet crops never slice off the subject or collide with HTML headings.

## 2. Ready-to-Use Slot Prompt Patterns

For a hero with left-aligned HTML copy on desktop and top-aligned copy on mobile (when separate compositions are requested):

- **Desktop Wide (`16:9`)**:
  > `16:9 editorial photograph of a cobalt ceramic vase on pale limestone, focal point at 72% width and 55% height. Soft window light from upper right. Keep the left 45% dark, quiet and low detail for white HTML typography. No lettering or interface elements.`
- **Mobile Portrait (`9:16`)**:
  > `9:16, same cobalt ceramic vase, glaze, pale limestone and lighting as reference 1. Center the vase in the lower half. Quiet dark upper third for HTML headline. No lettering.`
- **Seamless Ambient Motion Loop**:
  > `Locked camera. A soft reflected highlight travels smoothly over the glaze and returns to its initial position. Vase and shadows stay fixed. Match opening and closing composition cleanly. No cuts or audio.`

## 3. Frontend Integration & Verification Rules

- **Keep UI & Headings in HTML/CSS**: Do not bake interactive buttons, navbars, or responsive headlines into raster images unless explicitly requested.
- **Verify Transparency Realistically**: Inspect transparent PNGs against both dark and light page backgrounds — never trust a checkerboard preview alone.
- **Preserve Originals Separately**: Keep raw Flow downloads outside the production bundle (`./outputs/raw/`) and commit only optimized/selected assets so unused takes never bloat the build.
- **Verify Decoded Media Properties**: Check actual pixel dimensions, MIME type, file size, duration, and audio tracks before shipping.
- **Motion & Accessibility**:
  - Use supported responsive formats and always wire a crisp **poster image** for hero video.
  - For decorative autoplay backgrounds, enforce **`muted`, `loop`, `playsinline`** and provide a **`prefers-reduced-motion`** still fallback.
  - Inspect the loop boundary for jumps and provide meaningful `alt` text for informative images (empty `alt=""` for purely decorative backgrounds).
- **Test Breakpoints**: Verify actual URLs, layout, contrast, and loading across desktop and mobile widths, and report any untested breakpoints or missing exports.
