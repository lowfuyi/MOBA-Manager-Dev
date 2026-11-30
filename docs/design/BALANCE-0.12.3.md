# Balance 0.12.3 (Founder's queue 2026-11-27, R2; answer of 2026-11-30, option A)

Approved scope (DECISIONS G-1): a) the jungle-to-Bot bonus at high Lane aggression, b) health and damage numbers of five
heroes, c) the AI drafting heroes into lanes where they lose. Kits, movement, cooldowns and costs do not change. The rating
weight and every calibration constant stay. Desktop simulation only; nothing here was measured on a phone.

## R2c: the draft rule (commit 53698d8)

The AI, and the Coach, draft a hero only into its first or second lane. A third lane only when no open slot has such a hero
left. The Coach now names the lane ("Coach suggests: Embrel in Mid"). A player can still pick any hero for any lane.

- Third-lane AI picks in the golden test drafts: 20 of 260 before, 0 after.
- Hero by lane (8,000 equal-team games a format, real drafts): every third-lane pair is gone from the table (before: for
  example Hegwin Bot 32.5%, Corvane Bot 36.3%, Hegwin Support 38.9%).

## R2b: the five heroes (option A: the smallest worst miss across the hero's two lanes)

`scale` in `game/data/hero_balance_v2.json` multiplies the hero's damage, healing, shields and half its health. No pins were
added: a damage pin (only health moves) was tried on Embrel and moved its win rate about 0.75 points for a 6% cut, too little.
Two tries (the queue's limit); the second is kept.

| Hero | Lanes (main, second) | Scale old to new | Lane win rates before (after R2c) | After (8,000 a format) | Worst miss before / after | Why, in plain words |
|---|---|---|---|---|---|---|
| Embrel | Mid, Top | 0.795 to 0.715 (-10%) | Mid 45.1, Top 62.0 | Mid 41.4, Top 59.5 | 7.0 / 4.5 | Far too strong in Top; a little weaker everywhere |
| Hegwin | Top, Mid | 0.751 to 0.679 (-10%) | Top 47.3, Mid 59.4 | Top 45.9, Mid 57.2 | 4.4 / 2.2 | Too strong in Mid |
| Vellgrim | Top, Support | 1.175 to 1.105 (-6%) | Top 45.6, Support 58.6 | Top 46.3, Support 56.7 | 3.6 / 1.7 | Too strong as a Support |
| Gravenstone | Jungle, Top | 1.535 to 1.623 (+6%) | Jungle 50.5, Top 43.8 | Jungle 49.4, Top 44.3 | 1.2 / 0.7 | A little weak in Top |
| Corvane | Support, Jungle | 0.629 to 0.662 (+5%) | Support 54.1, Jungle 42.2 | Support 54.5, Jungle 43.5 | 2.8 / 1.5 | Weak in the Jungle |

Band 45 to 55%. Standard error about 0.6 points (7,000 games) to 1.2 (1,700 games). The "after" column is the same seeds as
"before", so the drafts are identical and the change is the numbers' own effect plus play-out noise.

**Still out by more than 3 points: Embrel** (Top 59.5, Mid 41.4: its two lanes are 18 points apart, so one number for both
cannot bring both near the band). As agreed under option A this goes to the Founder as an option-D proposal (lane-specific
numbers, a new kind of sim change), in `docs/PENDING-CONFIRMATION.md`.

Not in scope and also outside the band (listed, not changed): Tanglewick Support 42.3 (main lane), Dusken Jungle 43.0,
Wyldrim Top 44.5 and Jungle 55.8, Tanglewick Mid 57.8, Quillith Mid 58.1.

## R2a

Parked: not in the Founder's list of 2026-11-30 (DECISIONS H-17). R1: +4.7 points.

## The 40,000-game measurement

Hero by lane, 40,000 equal-team games a format (120,000 in all, real AI drafts, 0 failed chunks), after R2c and R2b:

| Hero | Main lane | Second lane |
|---|---|---|
| Embrel | Mid 41.5 (37,039 games) | Top 59.4 (15,867) |
| Hegwin | Top 47.7 (17,356) | Mid 56.7 (8,813) |
| Vellgrim | Top 45.8 (30,111) | Support 56.4 (12,636) |
| Gravenstone | Jungle 50.2 (24,521) | Top 44.5 (14,664) |
| Corvane | Support 55.4 (35,533) | Jungle 43.7 (13,346) |

The 8,000-game numbers above hold within about 1 point. Of the 57 hero-and-lane pairs with at least 1,000 games, 13 are
outside 45 to 55. Main lanes outside the band: Embrel Mid 41.5 (to the Founder, option D), Tanglewick Support 42.1 and
Quillith Jungle 44.1 (not in R2's scope), Corvane Support 55.4 (0.4 over; standard error about 0.3). Second lanes outside:
Embrel Top 59.4, Tanglewick Mid 58.5, Quillith Mid 58.3, Hegwin Mid 56.7, Vellgrim Support 56.4, Gravenstone Top 44.5,
Dusken Jungle 44.6, Corvane Jungle 43.7, Wyldrim Top 43.0.

`game/data/hero_matchups_v1.json` was regenerated from these games (display only): 39 of 40 heroes have at least one
"struggles against" entry (38 before), 106 rows.

Rating bands and hero win rates by format, 40,000 games a format (`docs/design/BAN-EXPERIMENT.md`, section "0.12.3 (R2)"):
every GDD 9 band row is in its band in all three formats (the 5-ban +30 row, out at 0.11.2, is back in); side balance
49.8 to 50.6; heroes outside 45 to 55 by format 1 / 1 / 0 (Tanglewick, out of scope). The "better draft wins" figure
(Q2-ANALYSIS c, at most 58%) was not part of this run and was not re-measured.
