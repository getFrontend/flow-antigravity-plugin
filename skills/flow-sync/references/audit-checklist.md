# Google Flow Live UI Audit Checklist

- **Last Calibrated**: `2026-11-28`
- **Live Calibrated Observations (`2026-11-28`, Ukrainian UI `uk`, `PRO` tier account)**:
  - `Omni 1.2 Flash` `x1` · `15 с`: **`360p = 20 credits`**, **`720p = 60 credits`**.
  - `Extend` / `Подовжити` (`10 с`): **`30 credits`**; **max 2 extensions per clip (~35s total)**, after which `Подовжити` greys out while `+ Додати кліп` remains active.
  - Inline video editing blocked past **15s** (`"Не можна редагувати відео тривалістю понад 15 с... Обрізати автоматично"`).
  - Exact `PRO` Image settings (`Зображення`): 5 aspect ratios (`16:9`, `4:3`, `1:1`, `3:4`, `9:16`); 3 models (`Nano Banana Pro`, `Nano Banana 2 Lite`, `Nano Banana 2.1`) — **all 3 show `0 credits` even at `x4`** (`Для створення буде використано стільки кредитів: 0`); `Рівень міркування` (`Низький рівень` / `Середній рівень` / `Високий рівень` — `Дуже ретельно`) appears **only** on `Nano Banana 2.1`.
  - Exact `PRO` Video Model dropdown (5 entries; **`Veo 3.1 - Lite [Lower Priority]` is NOT shown on PRO / Ultra-only**): `Omni 1.2 Flash`, `Omni 1.1 Flash` (`Буде вилучено 5 груд.`), `Veo 3.1 - Lite`, `Veo 3.1 - Fast` (`Буде вилучено 5 груд.`), `Veo 3.1 - Quality` (`Буде вилучено 5 груд.`).
  - Verified Ukrainian UI labels: sidebar (`Усі медіафайли`, `Зображення`, `Відео`, `Персонажі`, `Сцени`, `Додані файли`, `Бібліотека`, `Інструменти`, `Створити інструмент`, `Кошик`, `Згорнути`), composer (`Кадри` with `Початок` ⇄ `Кінець`, `Інгредієнти`, `Довжина`, `Що ви хочете створити?`, `Для створення буде використано стільки кредитів: <N>`), timeline (`Додати кліп`, `Подовжити`, `Повторити`).
- **Recent Milestones Tracked**:
  - `2026-11-12` — 5 artist-designed storytelling tools (`Character Poster`, `Character Arc`, `Pixel Machine`, `Lucid Glass`, `Pocket Studio`)
  - `2026-11-19` — Faster `Flow Agent` and smarter project search
  - `2026-11` — `Omni 1.2 Flash` extended durations (tier-dependent, 3–15s) & `Omni Extend`
- **Active Deprecations to Watch (Scheduled Removal: Dec 5, 2026)**:
  - `Omni 1.1 Flash` (`Leaving Dec 5`) — verify and prune after `2026-12-05`
  - `Veo 3.1 - Fast` (`Leaving Dec 5`) — verify and prune after `2026-12-05`
  - `Veo 3.1 - Quality` (`Leaving Dec 5`) — verify and prune after `2026-12-05`

## 7 Canonical Audit Surfaces (Strictly Read-Only, Zero Credits)

1. **Dashboard (`https://flow.google.com/`)**
   - Verify canonical URL loads without forced `accounts.google.com` redirect when signed in.
   - Verify auth signals (`Account details`, tier badge `ULTRA`/`PRO`/`PLUS`, `+ New project`, `Sort projects`, `/project/<id>` cards, `batchexecute` HTTP `200`).
   - Record active tier badge of the audit account so tier-gated UI differences are clearly noted.

2. **Changelogs (`https://flow.google.com/changelogs`)**
   - Capture all entries published after `Last Calibrated`.
   - Flag new models, pricing/credit adjustments, tier changes, and retirement dates.

3. **Project Workspace (`/project/<id>`)**
   - Top bar: `Home`, editable title, project options, `Search`, filtering/sorting, `+` (`Add media menu`: `Upload`, `New collection`, `Create character`, `New scene`), `Settings`, `More options` (`Download project`, `View all changelogs`), `Account details` (credits & watermark toggle).
   - Left sidebar: `All media`, `Videos`, `Characters`, `Scenes`, `Library` (`+ Create collection`), `Tools`, `Create tool`, `Trash`.
   - Composer: `Flow Agent` toggle (`aria-pressed`) vs. Manual Mode.

4. **Generation Settings (`Settings trigger` in Manual Mode)**
   - **`Image` mode**: Aspect ratios (`16:9`, `4:3`, `1:1`, `3:4`, `9:16`), Models (`Nano Banana 3` if launched, `Nano Banana 2.1`, `Nano Banana 2 Lite`, `Nano Banana Pro`), `Thinking level` (`Low`/`Medium`/`High`), transparency/SVG/upscale export options, output counts (`x1`–`x4`), live credit readout.
   - **`Video` mode**: `Video type` (`Ingredients`, `Frames`), Aspect ratios (`16:9`, `9:16`), Models (`Omni 1.2 Flash`, `Veo 3.1 - Lite`, `Veo 3.1 - Lite [Lower Priority]`, plus retirement status of `Omni 1.1 Flash`, `Veo 3.1 - Fast`, `Veo 3.1 - Quality`), resolutions (`360p`/`720p`), duration slider/options, output counts (`x1`–`x4`), live credit readout.
   - Check whether dedicated Camera Control or Audio panels were introduced.

5. **Characters & Ingredients (`/project/<id>/character` & `+` / `@` Picker)**
   - `@` filter tabs: `All`, `Images`, `Videos`, `Voices`, `Characters`, `Avatars`, `Uploads`, plus `Upload media` and `Add to prompt`.
   - Character Builder: 6 archetypes, model selector, `Upload`, `Add from project`, `Done`.

6. **Scenes, Editor (`/project/<id>/edit/<clipId>`) & Download Submenu**
   - Card `More options`: `Favorite`, `Reuse prompt`, `Add to scene`, `Add to prompt`, `Download`, `Copy`, `Rename`, `Share`, `Publish to YouTube`, `Set project cover`, `Flag output`, `Move to trash`.
   - `Download` submenu: `270p Animated GIF`, `720p Original size`, `1080p Upscaled`, `4K Upscaled` (verify Ultra lock badge & 50+ credit pricing).
   - Editor controls: `Save frame`, timeline `Add clip` / `Extend` (`Omni Extend`), inline edit composer (`"Describe how to edit this video..."`), `Download media`, `Done editing scene`.

7. **Tools (`/project/<id>/tools`) & Create tool (`/project/<id>/create-tool`)**
   - `Explore tools` tabs: `My Tools`, `Community`, `Templates` (`Image`, `Video`, `Prompting`, `Experimental`).
   - `Create tool` starter presets (`Voice over`, `Time stretcher`, `Style morph`) and zero-credit pricing banner.
