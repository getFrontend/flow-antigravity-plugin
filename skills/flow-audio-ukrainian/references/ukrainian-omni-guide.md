# Ukrainian Audio Craft Guide for `Omni 1.2 Flash` (Google Flow)

Practical reference for eliminating accent drift, digit misreads, and rushed cadence when generating Ukrainian (`uk-UA`) audio in Google Flow.

## 1. Script Normalization: Before vs. After

Always keep **two versions** if you plan to add subtitles later: a clean display version (for captions) and a **phonetic spoken script** (for the `Omni 1.2 Flash` prompt):

| Raw Text (Causes Glitches in Omni) | Normalized Ukrainian Spoken Script (Clean in Omni 1.2 Flash) | Why It Works |
| :--- | :--- | :--- |
| `"Google Flow генерує відео до 15 с у 720p за 60 кредитів."` | `"Ґуґл Флоу створює відео до п'ятнадцяти секунд у високій якості за шістдесят кредитів."` | Zero Latin tokens, zero digits, unambiguous Ukrainian case endings. |
| `"Тариф Pro дає 1000 кредитів/міс, а Plus — 250."` | `"Тариф Про дає тисячу кредитів на місяць, а Плюс — двісті п'ятдесят."` | Prevents English/Russian digit reading and `/` slash pauses. |
| `"Спробуй AI-інструменти вже сьогодні — це 0 грн!"` | `"Спробуй інструменти штучного інтелекту вже сьогодні — це абсолютно безкоштовно!"` | Expands `AI` and `0 грн` into natural rhythmic Ukrainian phrasing. |
| `"Натисни Extend і додай ще 10 сек."` | `"Натисни «Подовжити» і додай ще десять секунд."` | Replaces English UI verb + abbreviated unit with natural Ukrainian words. |

## 2. Common Tech & Brand Cyrillic Transcriptions (Spoken Prompt Only)

Use these inside the spoken quote whenever brand names must be pronounced aloud:

- `Google Flow` → `Ґуґл Флоу`
- `Antigravity` → `Антиґравіті`
- `Omni Flash` → `Омні Флеш`
- `Veo` → `Вео`
- `AI` → `штучний інтелект` *(best)* or `ей-ай`
- `Pro` / `Plus` / `Ultra` → `Про` / `Плюс` / `Ультра`
- `4K` / `1080p` → `чотири ка` / `фул ейч-ді`

## 3. Phonetic & Vocabulary Anchors Against Russian Bleed

`Omni 1.2 Flash` occasionally slips toward Russian vowel reduction (*akanie*: reading unstressed `о` as `а`) or hard plosive `г` if a short sentence consists mostly of shared Slavic words. Prevent this cleanly:

1. Keep the explicit English phonology anchor right before the quote:
   `spoken in pure, natural modern Kyiv Ukrainian (uk-UA), native Ukrainian speaker, authentic soft voiced 'г', clear unreduced unstressed 'о', crisp 'и' and 'і', zero Russian accent, zero English accent:`
2. Favor distinctly Ukrainian words and particles (`щойно`, `тримай`, `справді`, `нарешті`, `поглянь`, `одразу`, `дізнайся`, `завдяки`, `працює`, `більше`) — even 2–3 uniquely Ukrainian words in the first phrase lock the model cleanly into `uk-UA` for the entire 15-second clip.
3. Use `ґ` where appropriate in loanwords (`Ґуґл`, `аґент` → actually `агент` is standard `г`, while `Ґуґл` uses `ґ` cleanly!). Keep standard modern Ukrainian orthography (2019 spelling) so pronunciation stays natural.

## 4. Pacing & Timing Across `15s` Base + `2 × 10s` Extensions (`35s` Total)

- **Base Clip (`15s` — 22–28 Ukrainian words)**:
  - Structure as **3 short beats**: Beat 1 (hook, 6–8 words) → comma/em-dash breath → Beat 2 (core idea, 8–10 words) → breath → Beat 3 (clean landing, 6–8 words).
  - Target ending at **~14.0–14.3s** so the final word breathes cleanly.
- **Extension `E01` (`+10s`, 30 cr — 12–16 Ukrainian words)**:
  - Start with a clean new sentence (never continue a half-finished phrase from the base clip).
  - Re-paste the identical Voice Profile + Ukrainian phonology anchor: `Continuing the exact same native Ukrainian voice and studio acoustics...`
- **Extension `E02` (`+10s`, 30 cr — 12–15 Ukrainian words)**:
  - Reserve for final payoff / call-to-action, finishing cleanly by `~9.0s` of the segment so the full 35s clip closes with a polished 1-second visual/ambient fade.

## 5. Quick Troubleshooting Matrix

| Issue in Rendered Ukrainian Audio | Root Cause | Exact Fix |
| :--- | :--- | :--- |
| **Speech cuts off mid-word at 15s or 10s** | Script too dense (>28 words for 15s or >17 for 10s) | Trim 4–6 words or replace long 4–5 syllable words with punchier synonyms; test at `360p` (20 cr). |
| **Russian accent / *akanie* creeps in** | Short ambiguous phrase without strong Ukrainian lexical cues | Swap 2–3 neutral words for distinctly Ukrainian phrasing (`справді`, `щойно`, `працює`, `поглянь`) and keep the `uk-UA` phonology directive right before the opening quote. |
| **Sudden English accent mid-sentence** | Raw Latin brand name or raw digit inside quotes | Transcribe brands to Cyrillic (`Ґуґл Флоу`) and spell all numbers out in Ukrainian words. |
| **Wrong word stress (`наголос`)** | Stress homograph (*замок*, *орган*, *дорога*) | Replace with an unambiguous synonym or add clarifying context immediately before the word. |
| **On-screen actor moves lips during VO** | Missing visual silence instruction | Add `On-screen subjects do not speak; mouths stay naturally closed` in the visual block and `Off-screen disembodied studio narrator` in the audio block. |
