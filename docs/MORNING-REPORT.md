# Morning report: Match Day and balance 0.12.3, released as 0.13.0 "The Broadcast" (2026-11-27 to 30)

Two queues ran: the queue of 2026-11-27 (R0 to R8, `docs/design/QUEUE-2026-11-27.md`) and the Match Day queue (M0 to M10,
`docs/design/QUEUE-MATCH-DAY.md`), with your answers of 2026-11-30. Every increment was its own commit, passed the fast gate
(ALL GREEN) and was pushed. **Nothing here was measured on a physical phone.** The previous morning report (0.12.2) is in
git history.

## 1. Done

| Item | What | Commit |
|---|---|---|
| R0 | Restart checks, queue saved, your R2 approval logged | a2601e0 |
| R3, R4 | Three diagonal map concepts; in-match HUD note | 94eef8e, bfd2100 |
| R5, R6, R7 | Large-text Game Plan meters on one line; feedback-note summariser; GDD v1.13 | f933ac2, def70ee, 665b1ae |
| R1 | Game Plan sweep at 6,000 paired games a setting: Lane aggression + Jungle focus Bot +4.7 points | 37f84a6 |
| M0 | Match Day queue saved | bc55a3e |
| M3 | Three map concepts with a river (design only) | 9032585 |
| M4 | The Broadcast: two casters, Rosco and Imogen, for the whole match; IP screen Pass | 8923d89, aa613b3 |
| M2 | Both line-ups always visible; View and Menu replace Speed and Skip | 677611f |
| M5 | Objective countdown rings, levels on tokens (Action view), team call words | 583adeb |
| M6 | Tap a hero for its sheet; tap the line-up for both teams | f51ad30 |
| M7 | Watch replay with a timeline after the match | b301c1a |
| M8 | "Your game plan" on the Report | 8cacaa6 |
| R2c | The AI and the Coach draft a hero only into its first or second lane; the Coach names the lane | 53698d8 |
| R2b | Embrel, Hegwin, Vellgrim, Gravenstone and Corvane retuned (option A) | c08cc17 |
| R2 | 40,000 games a format: hero by lane, the bands, the matchup table | 73cb4f3 |
| M1 | Per-player gold in the game log; the gold gap per lane on the line-up; gold on the hero sheet | 4ef1658 |
| M10 (with R8) | Release 0.13.0 (code 21): section 7 | this release |

## 2. Skipped, parked or BLOCKED

- **BLOCKED:** none.
- **R8 folded into M10.** The Match Day work (M0 and M2 to M8) went in before R2, so there is no 0.12.3 build without the
  0.13 features. One release, 0.13.0 (code 21), carries both, and its tester note has the hero changes. If you want a
  separate 0.12.3 anyway, say so.
- **M9 (the new map)** parked: waits for your pick of d1, d2 or d3.
- **R2a** (soften jungle to Bot at high Lane aggression) parked: not in your list of 2026-11-30.
- **Two tries:** R2b (try 1 too small, try 2 kept); a test needed a longer sample twice; M1's proof script needed typed
  variables. Details in `company/LEDGER.md`.

## 3. Before and after (desktop, Xvfb; not a phone)

| Measure | 0.12.2 | 0.13.0 |
|---|---|---|
| Match screen draw calls (screen states) | (old layout) | 37 to 42; replay 42 to 43; menu or sheet open 61 to 65 (target 60, hard 100) |
| Match screen nodes | 26 | 27 |
| Game log size | - | +2.35% on average (per-player gold, M1) |
| Golden hash | c04e23d2... | 0f1579af... (re-recorded at R2c, then R2b; M1 left it unchanged) |
| Main-lane hero outliers (40,000 games a format) | Embrel, Hegwin, Vellgrim, Gravenstone, Corvane | Embrel Mid 41.5, Corvane Support 55.4, plus Tanglewick and Quillith (not in scope) |
| Bands (GDD 9) | 5-ban +30 row out | every row in band, all formats |

## 4. The Broadcast: two transcripts

Printed by `tools/dump_broadcast.sh calm` and `thriller` (desktop, the same games as check_cast). Columns: show second, game clock, tier, excitement. Read them to judge the pace without playing.

**A calm game**

```
BROADCAST game cast:11, 44 lines, show 156 s, game 10:34
  intro      [calm     ] Rosco: So, Duskwater Foxes and Mossgate Wardens. Two clubs, two plans, and one of them has to give way today.
  intro      [calm     ] Imogen: Hello from the analysis chair. Duskwater Foxes and Mossgate Wardens have picked heroes that want very specific things from this map.
  intro      [calm     ] Rosco: And in Top, Tarskel is matched up with Vellgrim. I love this one, honestly, a proper duel.
  intro      [calm     ] Rosco: Over in Mid it is Orisande against Dovrin, and those two will see a lot of each other.
  intro      [calm     ] Rosco: In Bot we have Ketterick lined up with Jorreck, and I expect plenty of early pokes and prods there.
  intro      [calm     ] Imogen: If Mossgate Wardens are going to find their rhythm, it starts with Nimbrel in the Jungle role, no question.
  intro      [calm     ] Imogen: Duskwater Foxes have drafted heroes that peak late, so expect them to avoid risky fights in the early minutes.
  intro      [calm     ] Imogen: Look for Mossgate Wardens to push the pace. Their heroes are strongest early, so waiting does not help them.
   0.0 00:00 [calm     ] e=0.00 Imogen: The Mossgate Wardens game plan is clear from here, and they are not straying from it one bit.
   9.0 00:51 [calm     ] e=0.00 Rosco: Calm across the map for the moment, but you just know Duskwater Foxes and Mossgate Wardens are planning something.
  16.7 01:31 [peak     ] e=0.02 Rosco: Off the mark, Dovrin!
  18.7 01:39 [peak     ] e=0.54 Rosco: Simply unbelievable!
  20.7 01:50 [aftermath] e=0.38 Imogen: That pick by Dovrin matters more than it looks. It opens the map for the whole team.
  25.5 02:18 [building ] e=0.18 Rosco: Careful work by Duskwater Foxes, lighting up the area around the bot lane.
  31.6 02:44 [building ] e=0.20 Rosco: Someone is coming to Top, and it is Nimbrel, sword out.
  36.8 03:00 [building ] e=0.17 Rosco: Mossback is up, and both teams know it.
  39.9 03:12 [hot      ] e=0.10 Rosco: Rubble in Bot! Mossgate Wardens again.
  44.7 03:36 [calm     ] e=0.15 Rosco: Back to base goes Dovrin, a sensible moment to shop and come back fresh.
  51.0 04:00 [calm     ] e=0.19 Imogen: Good laning from Mossgate Wardens, 2,000 gold ahead now. The other side must find something on the map.
  56.0 04:14 [building ] e=0.07 Rosco: Stoneback is up, and both teams know it.
  58.3 04:19 [hot      ] e=0.26 Rosco: Down goes Marrek, Dovrin with the kill.
  61.9 04:36 [building ] e=0.33 Rosco: Big step forward from Mossgate Wardens near the top lane. Fight time.
  65.2 04:43 [building ] e=0.40 Rosco: Into Stoneback go Duskwater Foxes, and the clock starts ticking.
  68.0 04:53 [aftermath] e=0.36 Imogen: It is a modest prize for Mossgate Wardens, maybe, but prizes like this stack up over a game.
  73.1 05:15 [hot      ] e=0.35 Rosco: Safely done, Duskwater Foxes claim Stoneback.
  75.1 05:27 [aftermath] e=0.25 Imogen: Taking that objective was a calm, sensible call by Duskwater Foxes. They had vision and nobody could contest.
  80.1 05:56 [calm     ] e=0.10 Rosco: There goes Corvane, back to base, so that lane will be quiet for a little while.
  84.6 06:18 [building ] e=0.04 Rosco: Top lane, look out, Nimbrel is closing in fast.
  87.1 06:24 [hot      ] e=0.22 Rosco: And the Mid tower is gone, Mossgate Wardens!
  89.4 06:30 [aftermath] e=0.36 Imogen: Towers are the real currency here, and Mossgate Wardens just banked one in Bot. A very useful gain.
  94.4 06:56 [building ] e=0.35 Rosco: Right, Duskwater Foxes have seen enough. They go in at the jungle.
  97.8 07:10 [hot      ] e=0.74 Rosco: Perfect fight, Mossgate Wardens walk away whole.
  99.8 07:17 [hot      ] e=0.56 Rosco: Cut down! Marrek gets the better of Dovrin.
 102.0 07:22 [calm     ] e=0.78 Imogen: Lanes are settling, and Mossgate Wardens come out of them about 3,600 gold ahead. That is a real start.
 107.3 07:45 [building ] e=0.46 Rosco: And Dovrin completes Gloamcutter. Every fight feels different now.
 109.8 07:58 [building ] e=0.50 Rosco: Here we go, Mossback is ready to be taken.
 112.4 08:12 [building ] e=0.35 Rosco: New toy for Vellgrim. Tidewall Rampart is complete and ready to use.
 115.7 08:27 [hot      ] e=0.35 Rosco: No escape for Tarskel, Nimbrel makes sure.
 117.7 08:31 [hot      ] e=0.70 Rosco: Strike from Dovrin, and Orisande is out.
 119.7 08:36 [building ] e=0.48 Rosco: Uh oh, Nimbrel is heading for Top, very quietly.
 122.2 08:42 [building ] e=0.40 Rosco: Look what Marrek just bought: Gravelgrip Mace, freshly finished.
 124.8 08:48 [hot      ] e=0.39 Rosco: Jorreck and Lanthorn trade!
 126.8 08:52 [hot      ] e=0.89 Rosco: Two down, Corvane is rolling!
 128.8 08:57 [building ] e=0.87 Rosco: There it is: Gravelgrip Mace done for Tarskel. Watch out.
 131.6 09:05 [aftermath] e=0.93 Imogen: Towers are the real currency here, and Mossgate Wardens just banked one in Mid. A very useful gain.
 136.6 09:25 [hot      ] e=0.46 Rosco: Got it! Mossgate Wardens finish Mossback.
 138.6 09:32 [aftermath] e=0.83 Imogen: Good timing on the camp from Mossgate Wardens. They took it just before the next wave reached the lanes.
 143.9 09:46 [hot      ] e=0.59 Rosco: Sneaky kill from Vellgrim on Tarskel.
 145.9 09:58 [building ] e=0.59 Rosco: Here we go, Stoneback is ready to be taken.
 149.0 10:10 [hot      ] e=0.35 Rosco: Smashed! Mossgate Wardens flatten Top tower.
 151.6 10:16 [hot      ] e=0.36 Rosco: And Stoneback goes to Duskwater Foxes.
 153.6 10:24 [aftermath] e=0.53 Imogen: Not flashy, but smart. Duskwater Foxes take the objective while the other side was busy elsewhere.
   end 10:34 [peak     ] Rosco: It is over, Mossgate Wardens!
   end 10:34 [aftermath] Imogen: There it is, a win for Mossgate Wardens. They were patient when they needed to be and bold when it counted.
```

**A thriller**

```
BROADCAST game cast:3, 65 lines, show 205 s, game 18:10
  intro      [calm     ] Rosco: Thanks for joining us. Pinehollow Owls face Emberfen Hounds in a moment, and I can hardly sit still up here.
  intro      [calm     ] Imogen: Hello from the analysis chair. Pinehollow Owls and Emberfen Hounds have picked heroes that want very specific things from this map.
  intro      [calm     ] Rosco: For Top, it is Brannoch facing Orlund. Neither of them will want to give an inch early.
  intro      [calm     ] Rosco: Moving to Mid: Tessarine on this side, Lanthorn across from them, and a long game ahead of both.
  intro      [calm     ] Rosco: Watch Bot closely, because Jorreck against Harkin could set the tone for everything that follows.
  intro      [calm     ] Imogen: Pinehollow Owls put Tessarine in the Mid role, and that pick says a lot about how they want to play.
  intro      [calm     ] Imogen: I have circled Brannoch against Orlund in my notes. Timing will matter more than raw power there.
  intro      [calm     ] Imogen: The Emberfen Hounds draft is built for the long game. They will be happy to farm and wait for their items.
  intro      [calm     ] Imogen: Expect Pinehollow Owls to roam a lot. Their draft rewards early pressure and punishes them for sitting back.
   0.0 00:00 [calm     ] e=0.00 Imogen: It is quite clear what Pinehollow Owls are trying to do here, and so far the plan is holding together well.
  11.7 01:39 [peak     ] e=0.01 Rosco: Corvane gets Jorreck first!
  13.7 01:53 [peak     ] e=0.54 Rosco: Glorious stuff!
  15.7 02:11 [aftermath] e=0.38 Imogen: That kill by Corvane came from patience. They waited for the mistake and punished it straight away.
  20.4 02:41 [building ] e=0.32 Rosco: Look at Veshra creeping toward Mid. This could be a surprise.
  23.5 02:52 [hot      ] e=0.84 Rosco: Tessarine takes down Lanthorn!
  25.5 03:05 [building ] e=0.60 Rosco: Ready and waiting at Mossback. Somebody has to go for it.
  28.6 03:21 [calm     ] e=0.50 Rosco: Time for a reset from Harkin, who walks back to base to heal up and shop.
  35.8 03:50 [building ] e=0.46 Rosco: Engage from Pinehollow Owls at Stoneback! Here we go.
  38.3 03:58 [hot      ] e=0.77 Rosco: Here is Lanthorn, and there goes Tarskel!
  40.3 04:06 [calm     ] e=0.62 Imogen: After the lanes it is Emberfen Hounds with a 900 gold edge. Small, but it buys them the first big item.
  46.2 04:35 [hot      ] e=1.00 Rosco: Perfect fight, Emberfen Hounds walk away whole.
  48.2 04:42 [hot      ] e=0.93 Rosco: No escape for Tarskel, Veshra makes sure.
  50.2 04:50 [building ] e=0.66 Rosco: Is anyone going to stop Pinehollow Owls at Stoneback? It is started.
  53.5 05:06 [aftermath] e=0.91 Imogen: Look at the kill count from that fight: Emberfen Hounds came out clearly ahead by picking the right targets.
  58.8 05:38 [hot      ] e=0.89 Rosco: That is Mossback for Pinehollow Owls!
  60.8 05:56 [hot      ] e=0.73 Rosco: Down goes Tessarine, Veshra with the kill.
  62.8 06:08 [aftermath] e=0.54 Imogen: The big shared camp goes to Pinehollow Owls, a handy boost for their jungle and their lanes.
  67.6 06:32 [hot      ] e=0.74 Rosco: And Tarskel finishes Veshra off!
  69.6 06:43 [hot      ] e=1.00 Rosco: A trade! Bastrel and Harkin both fall.
  71.6 07:00 [hot      ] e=1.00 Rosco: Veshra and Bastrel trade!
  73.6 07:07 [calm     ] e=1.00 Imogen: Emberfen Hounds won the laning phase by roughly 1,500 gold, mostly through tidy last hits and safe trades.
  78.6 07:48 [hot      ] e=0.50 Rosco: Not a scratch lost, Emberfen Hounds!
  80.6 08:00 [hot      ] e=0.49 Rosco: Gotcha! Veshra gets Brannoch.
  82.6 08:14 [hot      ] e=1.00 Rosco: No losses for Emberfen Hounds! Brilliant.
  84.6 08:26 [aftermath] e=1.00 Imogen: That was a profitable fight for Emberfen Hounds. The gold from those kills changes the next few decisions.
  89.7 09:11 [building ] e=0.48 Rosco: Power spike: Veshra picks up Shalehewer right on time.
  92.2 09:23 [building ] e=0.55 Rosco: Fight at Stoneback! Pinehollow Owls make the first move.
  94.7 09:31 [hot      ] e=0.57 Rosco: Too slow, Bastrel! Harkin gets there.
  96.7 09:39 [hot      ] e=0.86 Rosco: Into the bag: Mossback for Pinehollow Owls.
  98.7 09:47 [aftermath] e=0.95 Imogen: Smart call by Pinehollow Owls. The camp was free to take, and they did not waste the opportunity.
 103.8 10:10 [hot      ] e=1.00 Rosco: Clean sweep for Emberfen Hounds!
 105.8 10:28 [hot      ] e=1.00 Rosco: Done! Stoneback belongs to Emberfen Hounds.
 107.8 10:38 [building ] e=0.92 Rosco: Fight at the bot lane! Emberfen Hounds make the first move.
 110.8 10:54 [aftermath] e=1.00 Imogen: Credit to Emberfen Hounds there. They kept everyone alive long enough to turn the fight into a numbers game.
 116.2 11:18 [hot      ] e=1.00 Rosco: Splendid timing by Lanthorn to get Tessarine.
 118.2 11:31 [building ] e=0.98 Rosco: Here it goes, Pinehollow Owls start swinging near Stoneback.
 120.7 11:40 [building ] e=0.99 Rosco: New toy for Orlund. Ironroot Hatchet is complete and ready to use.
 124.0 11:52 [aftermath] e=1.00 Imogen: Emberfen Hounds cashed in nicely from that fight. More gold means better items, and better items mean safer fights.
 129.4 12:11 [hot      ] e=1.00 Rosco: Here is Harkin, and there goes Tessarine!
 131.4 12:22 [building ] e=1.00 Rosco: Engage from Emberfen Hounds at Moonhulk! Here we go.
 133.9 12:33 [peak     ] e=1.00 Rosco: No way, Emberfen Hounds take it!
 135.9 12:50 [aftermath] e=1.00 Imogen: An even trade there. Both teams lost something and gained something, so nothing has really changed overall.
 140.6 13:20 [hot      ] e=0.89 Rosco: No escape for Lanthorn, Tessarine makes sure.
 142.6 13:38 [building ] e=0.62 Rosco: Ooh, Sootglass Orb for Tessarine. That is a scary sight.
 145.4 13:55 [hot      ] e=0.40 Rosco: Nobody stops Emberfen Hounds at Mossback.
 147.4 14:07 [aftermath] e=0.67 Imogen: Smart call by Emberfen Hounds. The camp was free to take, and they did not waste the opportunity.
 152.5 14:24 [building ] e=0.98 Rosco: Here it goes, Pinehollow Owls start swinging near the jungle.
 155.3 14:39 [hot      ] e=0.84 Rosco: Somebody stop Orlund, that is 3!
 157.3 14:47 [building ] e=0.81 Rosco: There it is: Tidewall Rampart done for Corvane. Watch out.
 160.1 14:56 [aftermath] e=0.64 Imogen: Notice how Orlund kept out of sight until the last second. That is how you get kills like that.
 165.4 15:16 [hot      ] e=0.73 Rosco: Into the bag: Stoneback for Emberfen Hounds.
 167.4 15:32 [hot      ] e=0.95 Rosco: Streak over! Brannoch catches Orlund.
 169.4 15:39 [hot      ] e=0.91 Rosco: Lovely work, Brannoch removes Veshra.
 171.4 15:46 [aftermath] e=1.00 Imogen: That was a draw. Both teams will look at the replay and wonder what more they could have done.
 176.7 16:07 [hot      ] e=1.00 Rosco: Perfect fight, Emberfen Hounds walk away whole.
 178.7 16:17 [hot      ] e=1.00 Rosco: Look at Orlund go, 3 straight!
 180.7 16:25 [hot      ] e=1.00 Rosco: Easy work for Emberfen Hounds there.
 182.7 16:32 [aftermath] e=1.00 Imogen: Money talks, and Emberfen Hounds just earned a lot of it. Watch how bold they get from here.
 187.8 16:50 [hot      ] e=1.00 Rosco: Easy work for Pinehollow Owls there.
 189.8 16:59 [hot      ] e=1.00 Rosco: Strike from Brannoch, and Harkin is out.
 191.8 17:08 [building ] e=0.89 Rosco: With Gloam Hunger built, Orlund is looking a lot more dangerous.
 194.8 17:19 [aftermath] e=0.98 Imogen: So that fight cancels itself out. The real question is who recovers faster and gets back on the map.
 200.2 17:44 [hot      ] e=1.00 Rosco: Here is Orlund, and there goes Jorreck!
 202.2 17:57 [hot      ] e=1.00 Rosco: That is a textbook fight by Emberfen Hounds.
   end 18:10 [peak     ] Rosco: Emberfen Hounds finish it!
   end 18:10 [aftermath] Imogen: Well played, Emberfen Hounds. The draft set them up, and the players finished the job with real composure.
```

## 5. Pictures

- Match screen contact sheet: `docs/design/art/match-day-m2-contact.png`.
- Map concepts: `docs/design/art/arena-map-diagonal-d1.png`, `-d2.png`, `-d3.png` (`docs/design/MAP-RIVER-CONCEPTS.md`).

## 6. Phone test list (0.13.0)

1. **Watch a full match**, start to end, at x1. Is the commentary pace right? Can you read a line before the next one comes?
2. **The line-up panel** (60 px rows): can you read names, K/D/A, health, items and the gold gap without squinting?
3. **Menu** in the top bar: do Speed, Skip and the views feel easy to find now that they are not on screen?
4. **Tap a hero** on the map, then tap the line-up panel. Do the sheets open on the first tap?
5. **Watch replay** after the end: drag the timeline. Does it keep up?
6. **Report:** is the "Your game plan" card clear?
7. **Draft:** does "Coach suggests: X in Lane" help?
8. **Large text:** repeat 1, 2 and 4.

## 7. Release 0.13.0

- **Full gate** (`tools/run_all_checks.sh`): exit 0, no allowance raised. Every screen and touch scene 0 failures; save
  compat 219 checks; soak 6 seasons, 1,174 checks; golden vectors unchanged; check_art 37; perf 49 states, 0 failures (9 over
  a target and under the hard limit, as at 0.12.2). The fast gate also ALL GREEN on the release tree.
- **APK:** `build/gloamline-0.13.0-alpha.apk`, 25.6 MB, versionCode 21, versionName 0.13.0-alpha. Signed with the debug key;
  apksigner verified it. Copied to `C:\Users\Fuyi\Downloads\gloamline-0.13.0-alpha.apk` (C: had 17 GB free).
- **Web:** https://gloamline-playtest.vercel.app, build `0.13.0-alpha-web-0d983d5-20261130-1536`.
  - Before the deploy, the browser flow passed on a local server (Chromium, Pixel 7 size): title, new club, skip the guide,
    draft with the Coach (5 bans, 5 picks; "Coach suggests: Harkin in Bot" seen), a full match at x1, the Report. 0 errors.
  - `vercel whoami` printed lowfuyi-1301.
  - Live checks: `/build.txt` returns the build id; `x-robots-tag: noindex, nofollow, noarchive` is present; the title
    screen shows "Version 0.13.0 alpha" with 0 errors.
  - The arena frame times in that run (about 130 ms, software WebGL in a headless browser on this computer) are not a phone
    reading.
- **Tester note:** `docs/TESTER-UPDATES.md`, 0.13.0 (Major, "The Broadcast"). Saves carry over, because save compat passed.
- **Not measured on a phone.**

## 8. Your decisions

1. **Map:** pick d1, d2 or d3 (M9 waits for it).
2. **Line-up panel rows** are 60 px, under the 96 px button floor (ruling DECISIONS H-9: the panel is a display, one tap
   target as a whole). Confirm or overrule.
3. **Commentary volume:** about 56 lines a game; is it too much, too little or right?
4. **R2a:** soften the jungle-to-Bot bonus at high Lane aggression (+4.7 points)? Recommended: yes.
5. **Embrel:** lane-specific numbers (a new kind of change), or leave it (Top 59.4, Mid 41.5)?
6. **"Coach labels":** I read it as the Coach naming the lane. Right?
7. **Still open from before:** art route, trademark search, release key, iOS, comeback target, AI games on v2.
