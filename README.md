# Google Flow Studio (`flow-antigravity-plugin`)

> 🇺🇦 **[Українська версія](#українська)** · 🇬🇧 **[English version](#english)**
>
> 📚 **Документація українською:** [Швидкий старт](./docs/uk/quickstart.md) · [Тарифи та кредити](./docs/uk/tiers-and-credits.md) · [Довідник навичок](./docs/uk/skills-reference.md) · [Гайд із промптингу](./docs/uk/prompting-guide.md) · [Аудіо та озвучка](./docs/uk/audio-guide.md)

---

<a id="українська"></a>

## 🇺🇦 Українська

**`flow-antigravity-plugin`** — це вдосконалений плагін для **Antigravity**, який поєднує агента з вебстудією **Google Flow** ([flow.google.com](https://flow.google.com)) через **вбудований браузерний субагент Antigravity** — без зовнішніх MCP-серверів, локальних Playwright-демонів чи API-ключів.

Плагін створений із повною підтримкою всіх тарифів (**Free**, **Google AI Plus**, **Google AI Pro** та **Google AI Ultra**) та нативною підтримкою **українського й англійського інтерфейсів Google Flow**.

### Як це працює

1. Antigravity запускає власного вбудованого `browser`-субагента і відкриває напряму `https://flow.google.com/`.
2. Агент перевіряє активну сесію Google (якщо ви вже авторизовані — одразу переходить до роботи; якщо потрібен вхід, 2FA або CAPTCHA — ставить роботу на паузу та передає керування вам).
3. Під час відкриття плагін зчитує **ваш тариф** (`PRO`, `ULTRA`, `PLUS` або `Free`) та **баланс кредитів** у `Account details`.
4. Далі агент працює з інтерфейсом Google Flow: створює проєкти, бібліотеку персонажів та інгредієнтів, запускає генерацію відео (`Omni 1.2 Flash`, `Veo 3.1`), перевіряє якість кадрів, збирає сцени на таймлайні (`Подовжити` до 2 разів по +10 с або склейка понад 35 с через `Save frame → Кадри → + Додати кліп`) та завантажує готові ролики локально.

### Ключові переваги

* **Адаптація під тарифи (`Free` / `Plus` / `Pro` / `Ultra`):**
  * **Free:** `50 кредитів/день` *(згорають щодня)* · **Plus:** `250/міс` · **Pro:** `1 000/міс` · **Ultra:** `10 000–25 000/міс`.
  * На тарифах **Pro / Plus / Free** за замовчуванням використовується експорт **`1080p Upscaled`** (або `720p Original`). Якщо запитати Ultra-ексклюзив `4K Upscaled` без підписки Ultra — агент заздалегідь попередить і запропонує `1080p`.
  * Знає реальний набір моделей на Pro (на Pro відсутня Ultra-опція `Veo 3.1 - Lite [Lower Priority]`) і завжди зчитує точну ціну прямо з Flow (*«Для створення буде використано стільки кредитів: N»*).
* **Нові можливості `v1.4.0` (`flow-ecom-kit`, розширений `Nano Banana 3` та веб-асети):**
  * **Нова навичка `flow-ecom-kit`** — повний e-commerce набір із 1 фото товару (Hero, Shared Style Line, 2-референсна схема товар+стиль, ізольовані packshots/PNG, lifestyle, макро-деталі, варіанти кольорів/етикеток і рекламні формати `3:4` / `1:1` / `9:16` / `16:9`).
  * **Розширений гайд `Nano Banana 3`** ([nano-banana-3.md](./skills/flow-image/references/nano-banana-3.md)) — точний `pixel-lock` для 2.5D-шарів і Grayscale Depth Map, **Outpainting** (розширення кадру під `9:16` із зоною для заголовка), рецепти **День → Ніч** і точковий **Relighting** (вимкнення/перефарбування одного джерела світла), прозорі PNG, редаговані SVG та HEX-маппінг брендів.
  * **Асети для сайтів і фронтенду** ([web-assets.md](./skills/flow-image/references/web-assets.md)) — 1-реченнєві **Style Anchors**, розрахунок `object-fit: cover` кропу під desktop/mobile, тихі зони під HTML-типографіку, `muted` autoplay + `reduced-motion` постер, перевірка розмірів і MIME.
  * **Офлайн-калькулятор бюджету ([budget.py](./skills/flow-budget/scripts/budget.py))** + правило **`Submit once`**: перерахунок налаштувань після зміни моделі та перевірка історії проєкту при таймауті замість повторної відправки.
* **Калібровані ліміти відео й зображень (`PRO`):**
  * **Зображення (`Nano Banana 2.1`, `Pro`, `2 Lite`):** на тарифі **Pro** усі 3 моделі коштують **`0 кредитів`** навіть при **`x4`** та **`Високий рівень` (`Дуже ретельно`)**! Перемикач `Рівень міркування` є лише у `Nano Banana 2.1`.
  * **Відео `Omni 1.2 Flash` (`15 с`, `x1`):** **`360p = 20 кредитів`** (у 3× дешевше для чернеток), **`720p = 60 кредитів`**.
  * **Продовження `Подовжити` (`Extend`, `+10 с`):** **`30 кредитів`**, максимум **2 рази на один кліп (~35 с / 120 кредитів у 720p)**; далі — безшовна склейка через `Save frame → Кадри → + Додати кліп`.
  * **Захист від блокування редагування `>15 с`:** усі текстові inline-правки плануються **до** продовження, а кнопку `Обрізати автоматично` агент ніколи не натискає без вашої згоди.
* **Жорсткий ліміт бюджету (`Max Budget`) та відновлення батчів:**
  * Укажіть ліміт витрат (наприклад, *«ліміт 150 кредитів»*) — навіть в авто-режимі агент зупиниться до перевищення бюджету.
  * У `storyboard.md` зберігається статус кожного шоту та витрачені кредити, тож перервану пакетну генерацію можна продовжити з місця зупинки.
* **Двомовний UI (UK + EN) та українські діалоги:**
  * Розуміє всі елементи українського інтерфейсу Flow (`Відео`, `Зображення`, `Кадри` з `Початок`/`Кінець`, `Інгредієнти`, `Довжина`, `Персонажі`, `Сцени`, `Подовжити`, `Додати кліп`, `Буде вилучено <дата>`).
  * Приймає запити й команди авто-режиму українською та коректно тегує українську озвучку в промптах.

### Склад плагіна

* **Правила (`rules/AGENTS.md`)** — завжди активний регламент роботи браузера, перевірки тарифу/авторизації, захисту 4K, ліміту бюджету `Max Budget` та обов'язкових пауз на Google Sign-In / CAPTCHA / оплаті.
* **12 модульних навичок (`skills/`):**

| Навичка | Призначення | Витрата кредитів |
| :--- | :--- | :--- |
| **`flow-budget`** | Перевіряє тариф (`Free`/`Plus`/`Pro`/`Ultra`), баланс кредитів, актуальність моделей і рахує пакетний бюджет через `budget.py`. | **0 кредитів** |
| **`flow-image`** | Самостійна студія зображень і веб-асетів (`Зображення`): `Nano Banana 3`, `2.1`, `Pro`, `2 Lite`, 5 форматів (`16:9`–`9:16`), прозорі PNG, `pixel-lock` шари + Depth Map, Outpainting, Relighting, українська типографіка та `x4` вибір. | **0 кредитів на Pro/Ultra** *(навіть `x4`)* |
| **`flow-ecom-kit`** | Серійні e-commerce набори з 1 фото товару: Hero, Shared Style Line, 2-референсна схема, packshots/PNG, lifestyle, макро, варіанти товару та рекламні картки `3:4` / `1:1` / `9:16` / `16:9`. | **0 кредитів на Pro/Ultra** *(за живої `0 cr` перевірки)* |
| **`flow-director`** | Перетворює ідею чи сценарій на структурований `storyboard.md` з персонажами, інгредієнтами, рухами камери, аудіорежимом та бюджетом. | **0 кредитів** |
| **`flow-ingredients`** | Створює/відкриває проєкти, колекції (`Бібліотека`), `Персонажі` (6 архетипів), завантажує локальні файли та генерує `Nano Banana` зображення. | 0 за завантаження; жива перевірка для генерації |
| **`flow-generate`** | Запускає одиночну або пакетну генерацію відео (`Omni 1.2 Flash`, `Veo 3.1`), робить візуальний QC, повторні спроби та безпечне завантаження (`1080p` за замовчуванням). | Жива перевірка + ліміт `Max Budget` |
| **`flow-scene-builder`** | Збирає кліпи в `Сцени` та редакторі, робить inline-правки (`≤15 с`), `Подовжити` (до 2×10 с), `Save frame` → `+ Додати кліп` (>35 с) та експорт. | 0 за монтаж і `1080p` (1–10 с); жива перевірка для `Подовжити` / правок / Ultra `4K` |
| **`flow-audio-voiceover`** | Режисує професійну дикторську озвучку (студійний тембр, блокування зайвого ліпсинку в кадрі, ducking-мікс, точний ліміт слів під 3–15 с і +10 с). | **0 кредитів** *(промпт)* / ціна відеогенерації |
| **`flow-audio-sfx-only`** | Створює аудіодоріжки **строго без войсовера й голосів**: чистий Foley, диегетичні SFX, атмосфера (або суто інструментальний фон) із жорстким фільтром паразитної мови. | **0 кредитів** *(промпт)* / ціна відеогенерації |
| **`flow-audio-ukrainian`** | Інженер чистої **української аудіодоріжки** під особливості `Omni 1.2 Flash`: захист від російського/англійського акценту, кирилична транскрипція брендів, розкриття цифр словами, складовий таймінг та претест у `360p` (20 кр). | **0 кредитів** *(промпт)* / 20 кр тест (`360p`) |
| **`flow-tools`** | Запускає інструменти з `Інструменти` (`Templates`, `Community`) та будує власні мінідодатки у `Створити інструмент` за 0 кредитів. | 0 за `Створити інструмент`; жива перевірка всередині інструментів |
| **`flow-sync`** | *Лише ручний запуск (`/flow-sync`)*. Read-only аудит 7 розділів `flow.google.com` без витрати кредитів для актуалізації плагіна та документації. | **0 кредитів** |

### Встановлення

**З GitHub (найшвидший спосіб):**

```bash
agy plugin install https://github.com/getFrontend/flow-antigravity-plugin
```

**Локальне встановлення — Windows (PowerShell):**

```powershell
# 1. Перевірити цілісність маніфесту, навичок і посилань
.\scripts\validate-plugin.ps1

# 2. Підключити плагін локально у ~/.gemini/config/plugins/flow-antigravity-plugin (NTFS Junction)
.\scripts\install-local.ps1
```

> Щоб скопіювати файли замість Junction: `.\scripts\install-local.ps1 -Mode Copy`. Для видалення: `.\scripts\install-local.ps1 -Uninstall`.

**macOS / Linux:**

```bash
ln -s "$(pwd)" ~/.gemini/config/plugins/flow-antigravity-plugin
```

Після встановлення відкрийте **Customizations → Plugins** в Antigravity та переконайтеся, що **Google Flow Studio** (`flow-antigravity-plugin`) увімкнено. Перезапуск не потрібен.

### Детальна українська документація

* 📖 **[Швидкий старт (`docs/uk/quickstart.md`)](./docs/uk/quickstart.md)** — від встановлення до першого відео на Pro або Ultra
* 💳 **[Тарифи та кредити (`docs/uk/tiers-and-credits.md`)](./docs/uk/tiers-and-credits.md)** — Free / Plus (250) / Pro (1 000) / Ultra, реальна ціна `20 / 60 / 30`, ліміт 35 с і захист 4K
* 🧩 **[Довідник навичок (`docs/uk/skills-reference.md`)](./docs/uk/skills-reference.md)** — опис усіх 12 навичок і приклади запитів українською
* 🎬 **[Гайд із промптингу (`docs/uk/prompting-guide.md`)](./docs/uk/prompting-guide.md)** — формула кінематографічного промпту, рухи камери та українські діалоги
* 🎙️ **[Аудіо, озвучка та SFX (`docs/uk/audio-guide.md`)](./docs/uk/audio-guide.md)** — дикторський войсовер, режим строго без голосу та чиста українська доріжка в `Omni 1.2 Flash`

---

<a id="english"></a>

## 🇬🇧 English

A tier-aware **Antigravity** plugin for automating **Google Flow** ([flow.google.com](https://flow.google.com)) through Antigravity's built-in `browser` subagent — requiring **zero external MCP servers, zero local Playwright daemons, and zero API keys**.

Built for **Free** (50 credits/day, expiring daily), **Google AI Plus** (250/month), **Google AI Pro** (1,000/month), and **Google AI Ultra** (10,000–25,000/month) accounts, with bilingual **English & Ukrainian Flow UI** support, live-calibrated `Omni 1.2 Flash` limits, credit budget caps, and Ultra-only 4K export guardrails.

### Key Capabilities

* **Subscription-Tier Aware (`Free` / `Plus` / `Pro` / `Ultra`)**: Detects your plan badge and live credit balance on open, defaults local exports to **`1080p Upscaled`** (blocking accidental `4K Upscaled` attempts on non-Ultra plans), knows that `Veo 3.1 - Lite [Lower Priority]` is Ultra-only, and reads exact live credit indicators (`Generating will use <N> credits` / `Для створення буде використано стільки кредитів: <N>`) before every run.
* **Live-Calibrated `Omni 1.2 Flash` Workflows**:
  * Base generation (`3–15s` on Plus/Pro/Ultra; `3–10s` on Free): **`360p · 15s = 20 credits`** (3× cheaper drafts) and **`720p · 15s = 60 credits`** (`x1`).
  * Extensions (`Extend` / `Подовжити`, `+3–10s`): **`30 credits` per `10s`**, capped at **2 extensions per clip (~35s / 120 cr at 720p)**; automatically chains longer scenes via **`Save frame` → `Frames` → `+ Add clip`**.
  * Respects Flow's hard **`>15s` inline-edit block**: schedules inline video edits *before* extending past 15s and never clicks `Auto-trim` / `Обрізати автоматично` without explicit consent.
* **Hard Credit Budget Cap, `budget.py` & Submit-Once Guard**: Set `Max Budget: <N> credits` in your prompt or `storyboard.md` to enforce a hard stop even in `auto` mode, validate batch quotes offline with [budget.py](./skills/flow-budget/scripts/budget.py), re-verify controls after model switches, and never duplicate uncertain timed-out submissions without checking project history first.
* **`Nano Banana 3`, `flow-ecom-kit` & Website Assets**: Includes [nano-banana-3.md](./skills/flow-image/references/nano-banana-3.md) (targeted local edits, transparent PNGs, pixel-locked parallax depth layers & grayscale depth maps, outpainting, Day-to-Night & targeted relighting, editable SVGs, HEX brand fidelity, 1K/2K/8K), [web-assets.md](./skills/flow-image/references/web-assets.md) (1-sentence Style Anchors, responsive cover-crop math, HTML overlay quiet zones, `muted` autoplay + `reduced-motion` fallbacks), and dedicated **`flow-ecom-kit`** for full single-product e-commerce sets.
* **Zero-Credit Live UI Maintenance (`/flow-sync`)**: Manually audit 7 canonical surfaces of `flow.google.com` at 0 credit cost to catch new models, prune retiring ones (`Leaving <Date>` / `Буде вилучено <дата>`), and keep skills + bilingual docs in sync.

### Included Components

* **Operating Rules (`rules/AGENTS.md`)**: Direct `https://flow.google.com/` browser delegation, session reuse (`send_message`), Fast-Path Auth + Tier Check, bilingual EN/UK UI label mapping, Checkpoint vs. Full-Auto modes, `Max Budget` guard, hard pauses (Sign-In, CAPTCHA, `PAYMENT_REQUIRED`), and sandboxed local file staging/archival.
* **12 Modular Skills (`skills/`)**:
  1. **`flow-budget`** *(0 credits)* — Inspect live account tier, credits, model availability, and estimate storyboard costs via `budget.py`.
  2. **`flow-image`** *(0 credits on Pro/Ultra, even at `x4`)* — Standalone Image Studio (`Nano Banana 3`, `2.1` with Thinking level `Low`/`Medium`/`High`, `Pro`, `2 Lite`, 5 ratios `16:9`–`9:16`, pixel-locked layers/depth maps, outpainting, relighting, Ukrainian/English typography, visual QC & download).
  3. **`flow-ecom-kit`** *(0 credits on Pro/Ultra when live quote is 0)* — Consistent single-product e-commerce sets (Hero + Shared Style Line + 2-ref placement, packshots, lifestyle, macro, variants, and multi-ratio `3:4`/`1:1`/`9:16`/`16:9` promo cards).
  4. **`flow-director`** *(0 credits)* — Plan resumable, tier-aware `storyboard.md` productions with Ingredients, prompts, audio modes, and extension chains.
  5. **`flow-ingredients`** — Manage projects, Collections, Characters (6 archetypes), local uploads, and reusable video Ingredients.
  6. **`flow-generate`** — Render single/batch video shots (`Omni 1.2 Flash`, `Veo 3.1`), run visual QC, recover from errors, and export safely by tier.
  7. **`flow-scene-builder`** — Sequence clips in `Scenes`, perform `≤15s` inline edits, run up to 2×10s `Extend` hops or `Save frame` → `+ Add clip` continuations past 35s, and archive finished videos locally.
  8. **`flow-audio-voiceover`** — Direct professional studio voiceover & narrator tracks (off-screen silence guards, consistent Voice Profile, music/SFX ducking, duration-calibrated scripts).
  9. **`flow-audio-sfx-only`** — Engineer strictly zero-voiceover pure Foley, diegetic SFX, and ambient soundscapes (blocks hallucinated chatter, narration, and radio speech).
  10. **`flow-audio-ukrainian`** — Generate clean, accent-accurate native Ukrainian (`uk-UA`) audio for `Omni 1.2 Flash` (Russian/English accent guards, Cyrillic brand transcription, number expansion, syllable timing, and 20-credit `360p` audio pre-checks).
  11. **`flow-tools`** — Operate `Explore tools` (`Templates`, `Community`, `My Tools`) and build zero-credit custom mini-apps in `Create tool`.
  12. **`flow-sync`** *(manual `/flow-sync`, 0 credits)* — Read-only 7-surface live Flow audit and bilingual docs sync.

### Installation

**From GitHub (Recommended):**

```bash
agy plugin install https://github.com/getFrontend/flow-antigravity-plugin
```

**Local Development — Windows (PowerShell):**

```powershell
.\scripts\validate-plugin.ps1
.\scripts\install-local.ps1          # NTFS Junction (or -Mode Copy)
```

**macOS / Linux:**

```bash
ln -s "$(pwd)" ~/.gemini/config/plugins/flow-antigravity-plugin
```

Open Antigravity's **Customizations → Plugins** page to confirm **Google Flow Studio** (`flow-antigravity-plugin`) is enabled.

### Example Prompts

* *"Check my Google Flow tier and credits with `flow-budget`, then plan a 3-shot storyboard under 180 credits."*
* *"Generate shots S01–S03 from `storyboard.md` in checkpoint mode (draft first in 360p at 20 cr, then hero in 720p), exporting in 1080p."*
* *"Assemble favorited clips into a Scene, extend S01 twice (+10s × 2 to 35s), and save to `./outputs/final/`."*
* *"`/flow-sync` — audit live `flow.google.com` for UI or model changes."*

---

## License

[MIT](./LICENSE)
