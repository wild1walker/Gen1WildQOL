# Changelog

## 1.35.2

### Fixed

- **REUSABLE TMS and FORGET HM MOVES are not offered on Gold, Silver and
  Crystal any more.** Neither feature works there, and changing either one
  stopped the game. Both are unchanged on Red, Blue and Yellow, and REUSABLE
  TMS still works on FireRed, LeafGreen and Emerald.
- **ALL 251 and GS BALL have a switch that works.** Both were always on, and
  pressing the switch stopped the game. Both are still on unless you turn them
  off, and a change takes effect the next time you start the game.

## 1.35.1

Re-pinned to **Gen151 1.8.1**.

### Fixed

- **Using a LINK CABLE no longer locks the game on a white screen.** The
  POKéMON evolved and the cable broke as it should, and then the screen stayed
  white with nothing to press. Newer versions of the game end the evolution
  movie on a blank white layer that has to be taken down, and the cable did
  not know about it. The game's own routine runs the whole evolution now and
  cleans up after itself. This affected all four trade evolutions: KADABRA,
  MACHOKE, GRAVELER and HAUNTER.

## 1.35.0

Re-pinned to **Gen151 1.8.0** (from 1.6.1).

### Fixed

- **ALL 251's Pokédex hints on Gold, Silver and Crystal say what is really in
  the way.** The AREA page tells you what you need to reach a placed Pokémon,
  and some of those lines were wrong:
  - **MEW** said it was behind nothing. Its room in the Ruins of Alph opens
    when you solve the chamber puzzle, and the hint now says **a SOLVED
    PUZZLE**.
  - **EKANS and MAREEP on Route 32** said SURF, because the whole route did.
    SURF is only for TOTODILE in its water now; the grass needs nothing.
  - **ARTICUNO in Ice Path B3F** now says **STRENGTH**, and **MOLTRES outside
    Mt. Silver** says **16 BADGES**. Neither said anything before.
- Gen151 1.6.2 also stops the standalone mod crashing on Gold. The bundle
  never had that crash, because it only ever runs ALL 151 on Red, Blue and
  Yellow, so nothing changes here.

## 1.34.0

### Added

- **FireRed, LeafGreen and Emerald.** The manifest claims `gen3`, and five
  features install on a Gen 3 boot, each through the cart's own seams:
  - **SPRINT** — B runs before the Running Shoes (**RUN BEFORE THE SHOES**)
    and indoors on Emerald (**RUN INDOORS**). The cart's per-tile rules —
    long grass, hot springs, Pacifidlog's logs, the Fortree bridge — stand.
  - **EXP SHARE** — the bench gains beside the fighters: **GEN 5+** (half a
    fighter's share; the default), **BALANCED**, **AVERAGE** or **CUSTOM**.
    The fighters and any holder of the cart's Exp. Share are paid exactly as
    the cart pays them, and a fighter's share is what the cart really pays a
    fighter — half the pool when anyone holds an Exp. Share — so the bench
    never outgains the Pokémon that fought. Level-ups and new moves are shown
    one by one; the bench's lines fold into *The rest of the party gained EXP.
    Points!* Its switch takes effect from the next award, since the GBA mod
    manager has no relaunch cue, and its mode row is **SHARE MODE**.
  - **REUSABLE TMS** — a TM is given back after the teach spends it, on both
    of the cart's paths (a free slot, or the forget-a-move prompt).
  - **AUTO SAVE** — after battles, catches, evolutions and new maps, or on an
    interval, through the cart's own save on the first frame the cart would
    let you save, never mid-step and never twice in fifteen seconds. It never
    saves a NEW GAME you have not saved yourself: a GBA cart has one save
    file, and only your own SAVE asks before writing over it.
  - **SOUND** — the low-HP siren beeps its count and stops; FireRed raises
    the same hook with the same ctx. Its on/off switch applies from the next
    start; **LOW HP BEEP › VANILLA** gives the cart's siren back at once.

  The rest are not loaded on Gen 3 — each is a screen or service the GBA
  already has, or one game's own content; the README says which and why.

### Changed

- `runtime/bundle.lua` knows three generations, not two. On Gen 3 a feature
  runs only if `features.lua` says `gen3`, and the bundle's own menu is not
  installed: the options are in the engine's GBA mod manager.
- The Gen 3 arms are maintained here, in `maintained/Gen3QOL/`.
  `tools/build.py` builds a folder a feature names in its `gen3` entry, and
  `tools/check.py` checks that a feature's Gen 3 entry exists.

## 1.33.0

### Removed

- **The Gen 2 cart save shim.** `src/core/gen2/Save.lua` used to name its file
  out of the VERSION alone, so a cart on Gold, Silver or Crystal read and wrote
  the *base game's* playthrough — and registered its slot in the base game's
  launcher list on the way. `runtime/cartsave2.lua` rewrote those paths on
  their way to disk.

  The engine does it itself now (gen1recomp `5920402`, first released in
  **v0.2.57**), and to the same filenames the shim produced —
  `save_cart_<id>.lua` flat, `saves/cart_<id>/<slot>.lua` with a slot — so
  **no save moves**: a Wild Crystal playthrough is exactly where it was.

  Two layers scoping one path is how a fix becomes the next bug, so the shim
  is gone rather than left as a no-op, and `tests/cartsave2_test.lua` keeps
  its harness and changes what it is for: it now asserts the *engine* does the
  scoping, and that this bundle does not do it a second time. It fails against
  an engine without the fix, which is what the floor below is for.

### Changed

- **The engine floor is `>=0.2.57`**, up from `>=0.1.37`. That is the release
  carrying the fix above. Dropping the shim without raising the floor would
  have left anyone on an older build writing their cart's Gold save into the
  base game again, which is the bug the shim existed for.

## 1.32.2

- **The caught indicator's POKéBALL is a POKéBALL again under DARK.** Reported
  twice. 1.32.1 cut its marks from thirty-seven to seven — one per contiguous
  row-run rather than one per pixel — which was a real problem (thirty-seven
  of the frame's forty art rects went on one icon, so the EXP bar's own mark
  fell off the end and lost the zone that themes it). It was not *this*
  problem, and the report came back.

  The ring is. DARK paints a one-pixel skirt round every true-colour mark
  inside a box, suppressed only where it lands inside a rect **already**
  recorded — so each run's skirt reached into the concave corners the next row
  has not drawn yet and the row above never draws at all. Twelve pixels of
  dark inside the ball's own 7x7: the rounded blob again, from seven rects
  instead of thirty-seven.

  A skirt hides the seam where art the theme did not draw meets a shaded page.
  This ball has no seam — it is flat colour drawn pixel by pixel by the
  feature itself. It marks through the theme's **flat mark** now, which
  records the rect (the ART_PAGE zone is what keeps the colour) and draws
  nothing round it. Reached by name and falling back to the ordinary mark,
  because this bundle has no `runtime/theme.lua` and no `mod.theme` — a
  contract routed through the theme object could not have reached this file at
  all.

## 1.32.1

- **Under DARK, the caught marker is a POKéBALL again — and the EXP bar comes
  back with it.** Reported as two things; it was one.

  The ball is drawn a pixel at a time, because a row changes colour along its
  length. It was also *marked* a pixel at a time: **37 separate 1x1
  true-colour rects** for a 7x7 icon. DARK paints a one-pixel skirt round every
  mark, suppressed only where it would land inside a rect already recorded — so
  each pixel skirted its not-yet-marked neighbours, and the ball's transparent
  corners, which are never marked at all, were painted dark and stayed dark. A
  POKéBALL came out a dark rounded blob.

  The same 37 rects also emptied the theme's budget. It keeps at most **40** art
  rects a frame and drops the rest, so the next mark in the frame — the EXP
  bar's, a single rect — fell off the end, lost the zone that themes it, and
  came back looking broken. One icon was spending 37 of the frame's 40.

  The ball now reports **one rect per contiguous row-run**: seven for the Gen 1
  ball, nine for the Gen 2 one, covering exactly the pixels drawn and no
  transparent ones. The skirt falls round the ball's own silhouette, which is
  what it was for.

## 1.32.0

Two TRAINER REMATCH fixes on Gold, and both change what happens in a fight.

- **The stake is half the prize now, the way it is on Red.** Both carts
  multiply the class's base reward by the last party row's level. Red pays that
  once; Gold pays it **four times** — `Prize.reward` is a *quarter*, and
  `Prize.award` hands out four of them, split between your wallet and Mom's
  savings. This arm had copied Red's halving straight over, so a Gold rematch
  staked an **eighth** of the purse it was about to pay.

  **Gold rematches now cost four times what they were quoting.** That is the
  price the feature always meant — half of what you win — and it is what Red
  has charged all along. The count comes from the engine's own `Prize.QUARTERS`
  rather than a literal, so a cart that changes the split changes this with it.

- **MATCH LEVELS reaches the battle, not just the quote.** Red scales through
  the `trainer.party` hook and gets a full rebuild for free: the hook is handed
  the *roster rows* and the engine makes mons out of whatever comes back, so a
  scaled opponent arrives with its new level's stats, its new level's learnset
  and full HP.

  Gold calls the same hook with the same arguments, but by then the party is
  already **built** — so writing `level` there moved the number and little
  else. `Mon.refreshStats` only clamps HP *downward*, so a trainer scaled up
  walked in already damaged, and every mon kept the moves its species knew at
  its *original* level. The quote, meanwhile, was computed off a properly
  scaled roster, so the price described a fight you were not getting.

  The roster is offset before the battle is built now, which is the same input
  Red's hook gets. A matched Gold trainer is the same opponent a matched Red
  one is: right stats, right moves, full HP. The cart's own lookup is copied
  rather than edited, so a levelled roster cannot leak into the next real
  fight with that trainer.

## 1.31.1

- **A rematch you cannot afford now says what it costs.** "You don't have
  enough money." on its own is the cart's line and it is unanswerable: a price
  genuinely out of reach and a purse the mod is failing to read produce the
  identical sentence, and both have now happened here. The refusal carries the
  quote on a second page, in the same shape the offer gives it, and the price
  and the purse go to the log beside it — on Gold with the field the purse was
  read from, so a report can tell "too expensive" from "read as zero" without
  another round trip.

  This is a diagnostic, not a second fix. 1.31.0's purse fix is in the shipped
  archive and correct against a real Gold save; if the refusal you see is still
  the bare one-line version, the build being played is older than 1.31.0.

## 1.31.0

Two bug reports, one from each game.

- **TRAINER REMATCH on Gold no longer says you cannot afford it.** Every
  rematch was refused with "You don't have enough money", whatever the purse
  held, because the Gold arm read `save.money` — which is where *Red* keeps it
  (`src/ui/ShopMenu.lua`). Gold keeps it at `save.player.money`
  (`src/core/gen2/Save.lua:496`). So the gate saw 0 every time, and the two
  writes behind it staked and refunded a field nothing else in the engine
  reads: a stake that was never taken, on a purse that never moved.

  The suite covering it built its fake save the same wrong way, so the code and
  its test agreed with each other and not with the game. It builds the purse
  where Gold keeps it now, and fails against the old field with the reported
  words.

- **The REMEMBER popup sits where it should on the party menu** (Gen1Remember
  1.0.2). Its frame opened at `tx = 4, tw = 12` — narrower than the party
  menu's own bottom message for a short pool, so the message showed past both
  sides of it, and wide enough for a long one (POISONPOWDER L22) that `Menu`
  nudged the frame left onto the party's sprite column. It is full width and
  hard against the bottom edge now, which is the cart's own shape for that part
  of the screen.

## 1.30.1

**AUTO SAVE 1.20.2 — picking QUIT with nothing to save no longer crashes.**
Load a save, open START and choose QUIT before anything has happened and the
game stopped with `attempt to call field 'unpack' (a nil value)` instead of
showing the prompt. Nothing had changed yet, so there was no save worth
offering, and the fallback that hands the row back to the game untouched was
the broken part — it named `table.unpack`, which the Lua the game runs
(LuaJIT) does not have. The mod's own bench runs Lua 5.4, where it does, which
is why the suite covering that exact path stayed green. Fixed in
Gen1AutoSave, whose harnesses now run under both interpreters; synced here.

## 1.30.0

**The whole bundle runs on Gold, Silver and Crystal.** The manifest declares
`gen2`, and every feature either works there or stands down and says why. This
is the Gen 2 work from the nightly channel, promoted through each mod's own
repository first — so a player running any of these standalone gets it too.

### Added

- **`ALL 251`** (Gen151 1.6.1) — every one of the 251 obtainable in one save,
  on one cartridge, without trading. A separate row from `ALL 151` rather than
  its Gen 2 arm, because it is separate research: a different table, against
  different gaps, on different maps. The two are each gated to their own
  generation and can never install together. It brings the ten Gen 2 trade
  evolutions and the statics — LUGIA, HO-OH and SNORLAX stay until caught,
  RAIKOU and ENTEI go back to roaming — without writing an event flag, because
  Gen 2's `EVENT_FOUGHT_*` are load-bearing for progression.

- **`GS BALL`** — unlocks Crystal's own CELEBI event, which shipped finished
  and unreachable outside Japan. Off is a Crystal that never heard of the
  Mobile Adapter.

  Both live in the Gen151 repository rather than repositories of their own:
  they answer the question `ALL 151` answers, and the research behind all three
  is one body of work.

- **A cart saves into its own scope on Gold** (`runtime/cartsave2.lua`), rather
  than into the base game's.

### Changed

- **`AUTOSAVE` knows when Gold is busy** (Gen1AutoSave 1.20.0). On Red a fade
  is `transitioning` or `teleportOut`; Gold has neither — a warp, a door, a
  teleport, the ride out of a battle and a scripted fade to white are all
  `mapSetup` or `fade`. The three guards are each defined once with a branch
  per cart. Nothing about when it saves changed on Red.

- **`AUTO CONTINUE` gets past both of Gold's opening screens** (Gen1AutoContinue
  1.3.0). Red opens on a title screen; Gold boots through its own splash first
  and shows the title after, so there are two attach points rather than one.

- **`TRAINER REMATCH` installs on Gold.** It hooked `World.update`, which Gold
  has no such method for — `Game2` calls `world:step()`. Every seam it needs is
  now read off the engine by name, and it stands down loudly rather than
  silently when one is missing.

- **Followers put every swapped Gen 2 sprite back** (Gen1Follower 1.8.0) when
  `OVERWORLD MON SPRITES` goes off, not just the ones on screen.

- **The START menu comes back once on Gold** (Gen1MenuManager 0.5.0), not
  twice, and a Gen 2-only `ROW HINTS` row.

### Removed

- **`AREA BANNER` no longer draws on Gold.** It had grown a Gen 2 arm that rode
  `World.draw` — but Gold already draws its own map-entry sign
  (`src/world/gen2/MapNameSign.lua`, from `map_name_sign.asm`), so the arm put
  a *second* plaque in the same corner saying the same name. Every decision in
  that feature is Gold's decision copied into a game that never made it; Gold
  makes it itself. The feature is Gen 1 only now, and `features.lua` carries
  the gate.


## 1.29.1

- **TRAINER REMATCH stopped answering for the engine, which is what was
  locking the ROCKET HIDEOUT lift.** Beat the ROCKET who guards it, talk to
  him, and you got `Want to battle again?` instead of his own line -- and his
  own line is the only thing in the game that puts the LIFT KEY on the floor.
  The ball starts hidden in the map objects and the first talk after the win
  is what reveals it (`CheckAndSetEvent EVENT_ROCKET_DROPPED_LIFT_KEY` /
  `ShowObject ROCKETHIDEOUTB4F_LIFT_KEY`). With the row on, that talk never
  ran. The lift stayed locked: no SILPH SCOPE, no POKeMON TOWER, no
  GIOVANNI, on a save that gave no sign anything had gone wrong.

  The cause is one line of precedence. The wrap on `world.talk` ANSWERED the A
  press itself for any beaten trainer with an `after` line, and that line is
  the *last* thing `talkTo` reaches: a hand-ported map script wins first
  (`OverworldController.lua:3152`), then an item ball, then a static
  encounter, and only then the trainer branches. The offer was not sitting on
  the end of a conversation. It was replacing one.

  **The engine says the line now, and the question goes on the end of it.**
  `next()` runs first and in full, so whichever line the engine would have
  printed is the line you get, and every side effect it carries still happens.
  Whether a question may follow is asked of the state stack rather than of a
  list of trainers: the talk pushed exactly one plain box, and when it closes
  the engine's own `onDone` leaves the stack where the talk found it. Then the
  engine had one line to say and has said it.

  **So the rule is: once they have handed over what they owe you, they are a
  rematch.** A gym leader whose TM did not fit in your bag at the victory
  re-runs the hand-over on the next talk -- a *chain* of boxes, each pushing
  the next from its own `onDone` -- so the stack is deeper when we look and
  nothing is offered. Take the TM and the same leader answers with one advice
  line, which ends where it started: rematch. The ROCKET drops the LIFT KEY
  and *then* asks whether you want to go again. No names anywhere in it, so
  the trainer nobody has found yet is behind the same rule.

- **Gym leaders can be rematched at all now**, which is a consequence of the
  same change rather than a second one. Leaders are not `def_trainers`
  entries, so they have no `after` line, so the old path -- which needed one
  -- could never offer them a rematch whatever the module's own comments said.
  With the engine speaking there is no header to look up: a leader you have
  taken everything from is an ordinary beaten trainer with an ordinary line.
  The badge stays exactly once yours; no part of the victory path runs on a
  rematch, and `MATCH LEVELS` makes a leader you left behind a real fight
  again.

  `tests/rematch_test.lua` is 115 assertions on a fake that models the state
  stack and the engine's own talk: the chain that still owes you a TM, the
  advice line that does not, the LIFT KEY revealed before anything is asked,
  a menu, a box already asking a question, a box that closes on a timer, and
  a script that pushes nothing at all.

## 1.29.0

Two rules about machines, as two rows of their own. Both ship **on**, both are
live — the code reads its row on the frame it would act, so OFF is the
cartridge back with nothing to relaunch — and both are Gen 1 only.

- **REUSABLE TMS** (`OPTION > GEN1WILD QOL > ITEMS`). A TM is kept when it is
  used, the way an HM always has been.

  The engine answers a machine with one of two verdicts and the only
  difference between them is whether the bag spends the item:

  ```lua
  -- HMs are never consumed; TMs are single-use
  return (itemDef.machine.kind == "HM" and "learnkept" or "learn"), ...
  ```

  and `BagMenu` calls `consume` inside `if result == "learn"` — twice, because
  a POKéMON with four moves goes through the forget list first and the TM is
  only spent if the swap actually happened. So this answers the verdict an HM
  would have answered, and both of those call sites are simply never reached.
  Nothing is re-implemented and no purchase is refunded after the fact, which
  is the version of this that would have got the forget-list case wrong.

  Every refusal is still the engine's: a species that cannot learn the move is
  still refused with its `SFX_DENIED`, and a POKéMON that already knows it is
  still told so.

- **FORGET HM MOVES** (`OPTION > GEN1WILD QOL > POKEMON`). An HM move can be
  replaced when a POKéMON learns a fifth, which is the only way to remove a
  move in this generation.

  `MoveLearnMenu:update` checks the row against `IsMoveHM` before it swaps and
  prints `HM techniques can't be deleted!` instead. That table is a file-local
  in the engine, so the refusal cannot be switched off from outside — but it
  can be arrived at first. The wrapper answers the one frame the engine would
  have refused (the forget list is up, A is down, the row is an HM) and runs
  the engine's own three lines in its place, so a forgotten HM reads exactly
  like a forgotten anything else — past the check it *is* the same code. Every
  other frame falls through untouched.

  `REMEMBER MOVES` routes its relearn through the same screen, so it is
  covered by the same change without knowing about it.

  It cannot strand a save. An HM is never used up — which is the rule the row
  above is named after — so the move can always be taught back from the same
  one.

`tests/qol_machines_test.lua` drives both against engine stand-ins: the
verdicts, the option going off, a second install not stacking a wrapper on a
wrapper, and the third return value `ItemEffects.use` carries for a healing
item, which a two-value wrapper would have eaten and taken the jingle off a
POTION.

## 1.28.0

- **Voxel support, and it is a work in progress.** It works best with **potato
  voxel** right now. The other forks — Battle Art Voxel, Dramatic Shape and its
  variants, and Dramaless Shape — run on the same code path and should work,
  but are less proven. No voxel mod is required: with none installed, nothing
  about the bundle changes.

  The battle-overlay host used to look for `DRAMATIC_SHAPE` by name and nothing
  else, so a player on any other fork got overlays left behind in the GB frame
  while the battle was drawn on a world canvas. `runtime/voxel.lua` resolves
  whichever fork is present, once for the whole bundle, and the host asks it
  instead of asking for one mod.

  The answer is still no unless a fork says yes on the frame: a fork that
  leaves the HUDs in the GB frame, and no voxel mod at all, both take the path
  they always took.

- **The autosave waits for the battle's outcome to be recorded.** It used to go
  in during the return transition's hold, which is before the engine marks the
  trainer defeated — so loading that save put you back in front of someone who
  challenged you again with the battle un-won. See Gen1AutoSave 1.19.0.

- **The follower is billboarded under every voxel fork**, not the three that
  were named in a list. See Gen1Follower 1.7.0.

- **`tools/check.py` gained two guards**, both for faults that shipped. A local
  read above its `local` is a global read, nil at run time, and compiles
  perfectly. And `maintained/` is now compared byte for byte against its copy
  in `modules/`, because a fix typed into one and not the other passes every
  other check in the file.


## 1.27.3

Carries **Gen1Follower 1.6.2**.

- **The black box around the overworld character on the way into a battle.** A
  full-colour sprite marks itself out of the colorize pass — a sentence about
  the world canvas, where it is drawn. The same draw runs with the **UI** pass
  current during a battle transition, and the UI theme rings every UI-pass
  rectangle with a one-pixel black skirt, so the mark became a ring round the
  character's head. The sprite now marks only in the world pass.

## 1.27.2

Carries **Gen1Follower 1.6.1**.

- **A black square outline no longer forms around the character on the way into
  a battle.** A full-colour overworld sprite marks a rectangle to be re-blitted
  raw, out of the colorize pass, and that rectangle was rounded outward on both
  sides of the fence — by the mod and again by the renderer's scissor, which
  rounds every zone outward on purpose. The margin is background, and
  background left out of the pass is invisible until the ground changes: the
  battle wipe takes the ground and leaves the ring. `ADVANCED` and `LIGHT`
  only, which is what named the cause.

## 1.27.1

Everything 1.27.0 carried as an overlay now comes from the mod that owns it,
each of which has cut a release of its own:

| | |
|---|---|
| Gen1AutoSave | 1.17.0 → **1.18.0** |
| Gen1Follower | 1.5.1 → **1.6.0** |
| Gen1MenuManager | 0.3.2 → **0.4.0** |

`overlays/` is empty again, which is the state it is meant to be in. Nothing a
player sees changes: `modules/` is byte-identical to 1.27.0 apart from MENU
LAYOUT publishing its contexts.

A standalone install of any of those three now gets the fixes too, which it did
not while they lived here.

## 1.27.0

Everything the nightly channel built since 1.26.0, in one release.

**`TRAINER REMATCH` is a new feature.** Talk to a trainer you have already
beaten, read them out with `A`, and fight them again. The price follows the
levels rather than being a number somebody picked, and a rematch costs half of
what it pays — the engine's own win branch adds the prize money, so the fee is
set against it rather than bolted on. Nothing is built until you say yes.

It is a row of its own under `BATTLE`, on by default, and live: the
`world.talk` wrap reads the row on every `A` press, so `OFF` is the vanilla
interaction back with nothing left running.

**Closing a menu, or standing still, no longer takes an autosave.** Two of the
routes into a write were firing on the quiet, which is exactly when a player
notices the stutter and exactly when there is nothing worth saving. The same
window the fade-out fix uses now guards those routes too, so a write still
lands on a frame nobody can see — but only when something happened.

**Map POKéMON stopped rendering outside the game screen.** A follower or a map
sprite whose cell sits off the visible area queued a post-zone redraw that the
renderer replays in screen space, so it painted into the black beside the game
rather than being culled with everything else.

**The `SELECT` menu's editor only offers pages it can actually arrange.** A
context whose menu is built by a mod that is not installed is marked
unavailable, and the page is not shown at all — stepping onto a page that can
never hold a row read as the editor being broken rather than as the menu being
absent.

**An option row can be read many times a frame without paying for it twice.**
`optionset.read` walks the live save, the mod's option store and the row's
fallbacks; it now hands out a generation token a caller can cache against, so a
per-frame reader asks once and re-reads only when something was written.

## 1.26.0

### Changed
- **`PLAYER` is a row at the top of the menu.** Wild Green's player recolour
  is the reason the cart is called what it is, and reaching it read
  `WILD GREEN > OTHER MODS > MAKE IT GREEN > PLAYER` -- three doors deep,
  behind the repository's name rather than the setting's. It is now
  `WILD GREEN > PLAYER`, first in the list, above the cards and above the
  manager. `OTHER MODS` goes back to meaning what a player installed
  themselves.

  The mechanism is `spec.adopted`: mods the cart pins that the suite gives a
  door of their own, named for what the settings are. The card opens the same
  screen `OTHER MODS` would have and writes through the same loader; only
  where it sits and what it is called have changed. An adopted mod that is not
  loaded is simply not a row.

### Fixed
- **The youngster no longer hops his way to Brock's gym** (Gen1Sprint 0.3.1).
  0.3.0 fixed half of this; the other half was the half the escorts read.
  `stepFramesCur` is the engine's "how long is the step in flight", and the
  escort scripts read it as "how fast does the player move" to pin an NPC's
  own step to it. An escort begun with **B held** pinned its guide to the
  *sprinting* length while the escort's own scripted steps refused the sprint
  and ran at the *walking* one -- so the guide darted a tile in half the
  frames and stood frozen for the other half, a tile at a time, the whole way
  there. A sprinted step no longer outlives its step.

## 1.25.0

### Added
- **`NPC WALK`.** An NPC who walks you somewhere moved its legs twice as fast
  as it covered ground, which beside a walking player does not read as walking
  at all -- it reads as a hop. It was two constants that were the same number
  for the player and not for anyone else: a player's tile takes sixteen frames
  and the walk cycle is sixteen frames long, so one step per tile; an NPC's
  tile takes thirty-two (NPCs move at half the player's speed in Gen 1) and
  the cycle was still sixteen. Two steps per tile.

  The cycle is tied to the step now, so one walk cycle fits whatever an
  entity's own tile length is, and the foot alternates once per tile. Oak's
  walk to the lab pins his step to the player's and was already right; it is
  byte for byte unchanged, and the suite holds that. It also fixes the other
  end of the same mismatch: with `SPRINT` on, a pinned escort's tile is eight
  frames against a sixteen-frame cycle, so the escort lifted a leg once every
  two tiles and slid the rest of the way.

### Fixed
- **Every autosave now lands on a frame nobody can see** (Gen1AutoSave 1.17.0).
  The mod used to pick its moments by asking *where* the player was, and each
  of those places was reported as a stutter in turn: the first frame of a
  door's fade (where the map is still fully drawn, so what freezes is the
  world), `map.entered` at the far end of it (where the transition has already
  popped, so the game arrives somewhere and stops dead), and a beat after a
  menu closes (which is the frame you have been waiting for, so the hitch
  lands in your first stride out of it).

  There is one window now, and it is asked directly: is the screen a solid
  colour this frame, and will it still be one on the next? That is the last
  eight frames of a warp fade -- `GBFadeOutToBlack` is a four-step palette
  staircase and only the fourth step is black -- the ten frames of hold at the
  front of a battle's return, and the black a script fade holds. A pause on
  any of those changes nothing on screen; the black is simply longer.

  A door also no longer leaves a save owing after its own black has taken one,
  which was the mechanism producing the hiccup it was meant to prevent.

## 1.24.0

### Changed
- **AUTO SAVE no longer writes going INTO a battle** (Gen1AutoSave 1.16.0).
  The intro wipe is as covered a screen as the game has, which is why it was
  a save window -- but it is the only covered screen you watch for a cue
  rather than wait out: it opens onto a menu you are already reaching for, on
  the most frequent transition in the game, so the hitch read as the battle
  being slow to start every single encounter. Nothing is lost -- the end of
  the same battle writes the same route with the outcome in it as well.

### Fixed
- **And coming OUT of one no longer stutters the fade.** `battle.ended` fires
  in a gap: the engine pops the battle screen, emits, and only then pushes the
  return transition -- so on that frame nothing is covering anything, and the
  write was a freeze between the last battle frame and the first frame of the
  fade. The transition opens with ten frames at full opacity before the
  palette starts stepping; the write goes there now, so the hitch lands on a
  solid colour and every step of the fade plays after it.

## 1.23.1

### Fixed
- **The follower stops walking out of doors into the building** (Gen1Follower
  1.5.1). The engine tells its follower routine whether a map is being
  ENTERED -- a warp, a door, the boot -- or whether this is a mid-map respawn,
  and the two put the follower in different squares: an entry parks it on the
  player's own cell so it comes out of the doorway behind him, a respawn takes
  the cell behind his facing. The mod's wrapper was dropping that argument, so
  every door was treated as a respawn, and stepping outside the player faces
  down -- putting the follower on the cell he had just come through.

  It also no longer arrives on top of an NPC. The spawn rule asks the map
  whether a cell is walkable, which somebody standing on it does not change;
  an occupied cell now hands the follower back to the player's own.

## 1.23.0

### Fixed

- **Your settings survive a reboot again.** Wild Green is a sealed cart, and a
  sealed cart's per-mod options are not the player's: the loader rebuilds them
  on every boot out of what the cart pins and discards the stored values. Every
  setting in the suite reset on the next launch — and `PLAYER` could never take
  effect at all, because the overworld walker is a record read at load and the
  load is exactly when the choice was being thrown away.

  Unsealing is not the answer: online play requires the seal, and requires it
  to be exactly `sealed`. So the bundle remembers what you chose in its own
  cache — which that merge does not touch — and puts it back as it installs,
  before anything reads it. It is first in the cart's load order, which is what
  puts the restore ahead of the mod whose option is read at load time.

  It restores into the same table the mod manager reads, so there is no second
  source of truth: the manager, this suite's menu and the mods themselves all
  see one value.

  The cart's pins become defaults rather than locks — a pinned value is what
  you get until you choose otherwise. Nothing here touches the cart file, which
  is what online matches on, so the seal keeps every guarantee the arena asks
  of it.

## 1.22.0

### Fixed

- **`MAP` had two switches and only one of them worked.** The layout editor
  listed `MAP` on the `SELECT` menu, said `ON`, and toggling it did nothing —
  because what was actually keeping the row off was `MAP ON SELECT`, an option
  two screens away. A row that reads `ON` and is not there is worse than a row
  you did not ask for.

  `MAP ON SELECT` is gone. The town map is offered outdoors like every other
  row on that menu, and the layout is the switch: hide it in the editor and it
  is gone. Without the editor installed it is simply a row on the menu.

- **The editor's empty page ran off its own box**, and its title carried two
  characters the Game Boy font cannot draw. `NOTHING TO ARRANGE` is exactly
  eighteen glyphs and the box's interior is eighteen tiles, so starting it a
  column in put the last two on the border; and `<` and `>` are not in
  `charmap.asm`, so the arrows drew as nothing and only pushed the title right.
  The page count (`1/3`) says the same thing in glyphs the font has.

- **A row the menu is not offering no longer reads `ON`.** Switching on a
  catalog row cannot put it on the menu when what keeps it off is the game and
  not the layout — no `FLY` in the party, no repel in the bag, daylight. Those
  read `----` now, the same as a pin you have not unlocked.

  (Gen1MenuManager 0.3.2.)

## 1.21.1

### Fixed

- **The layout editor drew a hint over its own frame.** 1.21.0 put the
  `< >:MENU` hint on the row below the existing one — which is the box's bottom
  border, not an interior row — so it came out as a smear across the frame.
  There is one line for hints and it was already full. The arrows are on the
  title now (`< START MENU >`), where there is room and where the thing they
  move is already named. (Gen1MenuManager 0.3.1.)

- **The `SELECT` menu's editor listed only rows it had already seen.** That
  menu's rows appear only where they are usable — `FLY` outdoors, `FLASH` in
  the dark, a repel while one is in the bag — so arranging `FLY` would have
  meant standing outdoors, with `FLY` in the party, holding the editor open.
  A menu whose editor shows one row is not an editor.

  `EASY HM USE` now publishes a catalog of every row that menu can *ever* show
  — `FLY`, `TELEPORT`, `FLASH`, `DIG`, `MAP`, a repel, `CANCEL`, plus whatever
  another mod declares — and the editor lists the ones that are not on screen
  right now anyway, so they can be ordered and switched off in advance, the way
  a pinned row is. A provider declares its own rows alongside its handler:

  ```lua
  qol.exports.fieldMenu.provide(fn, mod.id, { { id = "mine", label = "MINE" } })
  ```

## 1.21.0

**The `SELECT` field menu is arrangeable** (Gen1MenuManager 0.3.0).

`MENU LAYOUT` could arrange the START menu and the PC menu. The overworld
`SELECT` menu — `FLY`, `TELEPORT`, `FLASH`, `DIG`, a repel, and now `MAP` —
was the one menu in front of you it could not touch, because that menu is not
the engine's and has no hook to wrap.

It joins the row registry 1.20.0 published instead. Same arrangement as
everywhere else, in the other direction: everywhere else the manager runs
outermost on a hook so it sees the finished list; here the registry hands it
the finished list directly.

There are three menus now and one row on the OPTION screen, so **LEFT and RIGHT
walk between them in the editor** — the only keys it was not already using.
They do nothing while a row is grabbed. `CANCEL` is locked on the field menu:
`B` closes it too, but a way out you can *see* is not the same as one you have
to know about.

New row: `SELECT ROW` puts `MENU MGR` on that menu. Off by default, unlike the
START and PC rows — that menu earns its place by being short, and it is
arrangeable from the OPTION screen without it.

## 1.20.0

### Added

- **`MAP ON SELECT`** puts the town map on the `SELECT` field-move menu,
  outdoors. Off by default — that menu earns its place by being short and by
  being only what is usable where you are standing, so a row nobody asked for
  is worse than no row. Under `EASY INTERACTIONS`, with the rest of that
  menu's settings.

- **Other mods can put rows on that menu.** It is built fresh on every press
  out of what is usable *right now* — `FLY` only outdoors, `FLASH` only in the
  dark, a repel only while one is in the bag — and until now this file was the
  only thing allowed an opinion about what was on it.

  ```lua
  local qol = mod.find("Gen1WildQOL")
  qol.exports.fieldMenu.provide(function(game, ow, rows)
    rows[#rows + 1] = { id = "mine", label = "MINE", onSelect = ... }
    return rows
  end, mod.id)
  ```

  A registry rather than a hook, because `mod.hooks` gives a mod `wrap` and no
  way to emit one of its own; Gen1Dex's `area.provide` is the same answer to
  the same problem. Rows land above `CANCEL`, which stays the floor of the
  menu. A provider that raises is skipped and said so once — a menu that fails
  to open because somebody else's row threw is a worse bug than a missing row.
  Gating is the provider's business; this only promises that what *it* put
  there is usable here.

### Changed

- **Every row on that menu carries an `id`.** A label is what a row says, and
  it moves with the language and with which repel is in the bag. An id is what
  the row *is* — and anything that wants to reorder the list, hide a row or add
  one needs a name for a row that is not on screen at the moment.

## 1.19.0

**`AUTO SAVE` no longer writes while a menu is up** (Gen1AutoSave 1.15.0).

The widest window it had was anything over the overworld: a text box while
somebody talks, the START menu, the bag, the party, a PC, a mart, a Centre's
heal. The reasoning was that you cannot move under one and the map behind is a
still picture, so a dropped frame there is a frame nobody sees.

Nobody sees it. You feel it. A menu is not a pause in the playing — it is the
part with the most presses per second in it, and a frame lost there is an
*input* lost there. A stutter mid-stride is ugly; a swallowed `A` press is the
game not listening.

So a screen over the overworld is a refusal now, and the doors are the three
they always were: a warp, the end of a battle, and actually stopping. The
moment a menu *closes* is still one of them — by then it is gone and you are
standing on the route with nothing pressed. Closing is the moment, not opening.

Writes that go under a screen you cannot press through — a warp's black screen,
a battle's return hold — are unaffected.

## 1.18.0

**The autosave goes at the start of the door's fade, not the end of it**
(Gen1AutoSave 1.14.0). The black screen plays out now.

`map.entered` is the *end* of a warp's animation. The fade to black has already
played by the time it fires, and the fade back is zero steps long -- the map
simply appears. So the write had the whole cost of a save in front of it and no
animation left to hide under, and what you saw was the door popping you
through. Two rounds of clamping the frame afterwards could not fix that,
because there was nothing left after it to clamp.

The first frames of the same black screen are on the other side of it, with all
thirty-two steps of the fade still to come. The write goes there instead: the
oversized frame is absorbed as one logic step, and the palette then walks down
to black one step per drawn frame. **The black screen is longer by exactly what
the write cost. The animation is not.** `map.entered` stays as the fallback for
a warp whose fade was never writable -- inside the minimum gap, a sync
mid-answer, a script still running -- and records the far side instead.

And the gate the *ordinary* due save goes through had the same ordering bug
that was fixed a version ago in its twin: it asked "is something over the
overworld?" before it asked "is that something a transition?", and a transition
is something over the overworld. So a save that was merely due could land in
the middle of a fade as well.

## 1.17.1

**The black screen plays out when you walk through a door** (Gen1AutoSave
1.13.1). 1.16.1 fixed half of this and shipped with the other half still in.

The remaining half was `AUTO SAVE` calling the warp fade the quietest frame it
could ask for. That was exactly backwards. A fade is an animation: thirty-two
logic steps of the palette walking down to black, and freezing for a fifth of a
second in the middle of one is a stall you can watch happen. The mod now treats
a transition as a frame it must not take, and it checks that *before* the test
that says "there is a screen over the overworld, go ahead" -- because a
transition is such a screen and was being waved through by it.

The clamp that keeps the frame after a save from being paid back as a burst of
logic steps is also armed properly now. It used to look for the sync reply's
expensive frame by watching a queue empty over the call; the plan that runs on
that frame refills the queue before the call returns, so the check compared two
identical values and never once fired. It times the call instead.

## 1.17.0

**`OPTIONS > MODS` is now `OPTIONS > WILD GREEN`.** The suite's door used to
sit next to the engine's `MODS` row; it takes that row's place instead.

Two rows on one screen that both mean "the mods" is a choice the player has no
way to make. `MODS` opens a list of installed zips, which is the answer to a
question almost nobody is asking: with this suite installed, nearly everything
behind it is this suite's, and what they came for is a setting. So the door
takes the slot, named after the cart when a cart is running -- `WILD GREEN` --
and after the bundle when one half is installed on its own.

`START > MODS` follows it. The entry keeps its name and its place in the menu
and lands on the same screens, so the route somebody already knows still works
and no longer arrives somewhere different from the one on `OPTIONS`.

The mod manager is not lost, it is one press further in: `MOD MANAGER` is a row
of its own at the bottom of the suite menu, reading how many mods are
installed. Turning mods on and off was always a trip past the settings, and now
it is. `tools/check.py` fails the build if the door takes the `MODS` row
without that row being there to catch it.

**The folder cards say what is on them.** `OUT IN THE WORLD`, `YOUR POKEMON`,
`BATTLES`, `SAVING & SOUND` and `MOD SETUP` are now `GENERAL`, `POKEMON`,
`BATTLE`, `ITEMS`, `SAVE` and `INTERFACE`. A card is a signpost, and a signpost
that has been written to sound like something is one the player has to read
twice: somebody looking for the battle settings should find a card called
`BATTLE`, not work out which invented phrase covers battles. `AUTO CONTINUE`
moves to `SAVE`, where picking up where you left off belongs.

Nothing moved that a setting depends on -- the option keys are unchanged, so
every switch keeps the value it had.

## 1.16.1

**The warp's black screen is no longer cut short** (Gen1AutoSave 1.13.0). A
save landing under it made you pop into the new map instead of fading in.

That is not the save being slow — it is what the engine does with the frame
afterwards. Logic advances in whole 1/60 steps out of an accumulator, so a
frame that took 60 ms hands the next update a `dt` of 60 ms and the accumulator
pays it back as four logic steps in a row before anything is drawn again. Four
steps of a fade in one frame is not a fade, it is a cut.

The engine has a remedy for its own hitches — `FixedStep:discardCatchup`, which
absorbs the oversized frame as a single step so the animation plays out and
simply takes a little longer. Its own comment notes that only the map-seam path
calls it and that *"warps go through Transition instead"*, so a hitch under a
warp's fade had nothing arming the clamp. `AUTO SAVE` now arms it after
anything of its own that costs a frame: every write, and the frame a sync reply
lands on.

The loading screen is a little longer. It is not skipped.

## 1.16.0

**A save is finished when it reaches your account, not when it reaches the
disk** (Gen1AutoSave 1.12.0).

`AUTO SAVE` used to pace uploads: one autosave-woken upload every five minutes,
every other write's upload **disarmed**, the file left for the engine's own
sweep to carry up whenever it next came round. It was written when a sync cycle
meant a visible stall, and it bought cheapness at the cost of the save being
current — the newest file could sit on one device for minutes while a second
device was still handed the old one.

The reason it existed is gone. The stall was never the sync; it was the
collector burst, removed in 1.14.1. So the cost is *placed* now rather than
avoided — a write only happens in a window you cannot move in, and the sync
plan is held out of any frame the screen is moving in.

**The upload now goes with every save, and it goes immediately.** The engine's
five-second debounce exists to coalesce a burst of writes, and there are no
bursts here — the floor between any two saves is already twenty seconds. Those
five seconds only moved the request off the black screen it could have left
from and into the middle of the next corridor. Pulled forward, it leaves while
that screen is still black. **The loading screen is a little longer for it**,
which is the trade.

## 1.15.0

**`AUTO SAVE` no longer treats a route seam as a door** (Gen1AutoSave 1.11.0).

Every map change was being treated as a warp — worth saving for, and a free
frame to save in. Neither is true of the ones with no screen in front of them.
Walking from Route 1 into Viridian is seamless: the routes are stitched
together, the map scrolls on, and you are mid-stride the whole way across. So
the save landed in the exact frame this mod exists to avoid, for a crossing
that is not progress worth stopping for.

The engine already says which is which, and this was not asking. `map.entered`
carries a `via`: `warp` and `fly` have a screen; `connection` (a route seam),
`reload` (a mod rebuilding the map underfoot), `boot` and `continue` do not.
Only the first two count now, for both jobs at once — **a seam neither writes a
save nor asks for one.**

A save that was already due survives the crossing and goes at the next real
window: a door, a battle, a conversation, a menu, or a real stop.

## 1.14.1

**The stutter at an autosave is gone** (Gen1AutoSave 1.10.0), and it was the
mod's own doing rather than the engine's.

Not the write — the collector burst fired straight after one. `AUTO SAVE` ran
up to 12 collector steps of 4096 KB, which is up to **48 MB** of allocation
credit: on any heap this game has, that is a complete collection cycle, in one
frame, after every single save.

Measured under LuaJIT on a 45 MB heap, 30 save cycles with twenty seconds of
ordinary frames between them — median frame the save lands in:

| | save frame |
| --- | --- |
| 12 × step 4096 (what it was) | **53.0 ms** |
| no nudge at all | 14.3 ms |
| 2 × step 512 (what it is now) | **10.5 ms** |

And it bought almost nothing: the worst frame in the twenty seconds *after* a
save is 4.1 ms with the burst, 5.9 ms with the small nudge. Forty milliseconds
a save, spent to move at most six off some later frame — and on a phone every
number is three to five times larger.

The premise was wrong, and the engine says so in its own source: `Game:update`
already ends on `collectgarbage("step", 1)` every rendered frame, precisely so
the collector never batches into a visible pause. What a save needs is a little
extra credit for one unusually hungry frame, not a cycle's worth.

Also measured and documented rather than changed: `SAVE BACKUPS` roughly
triples what a save costs. It is off by default, and its help row says so now.

## 1.14.0

**`AUTO SAVE` saves in the moments you could not move anyway** (Gen1AutoSave
1.9.0), and it no longer confuses a pause with a stop.

Standing still was one frame of not walking. Letting go of the pad to change
direction, lining up on a doorway, thinking for a second — all of those look
identical to a stop and none of them is one, so the write went into a pause in
the middle of a walk and read as a hitch in the middle of a walk. A stop is
**three unbroken seconds** now, or the moment a menu closed or a conversation
ended and you have not started moving again.

That floor would have made a save wait a long time if a warp and the end of a
battle were still the only other windows. They are not. **Any moment you could
not move if you wanted to** is now a window:

| Window | |
| --- | --- |
| A warp | Already behind a black screen |
| A battle starting | Behind its own intro |
| A battle ending | The return hold, before the fade back |
| A text box, while an NPC talks | The conversation is holding you still |
| The START menu, the bag, the party, a PC, a mart, a Center's heal | Same — anything over the overworld |
| Standing still | A real stop |

Nothing there is a list of named events: something over the overworld is
something holding you still, so the middle rows are all one rule — including
the ones the table does not name.

Two are held back on purpose. **Inside** a battle nothing is written (Gen 1 has
no save there, and the file would record the overworld the fight started from),
and **part-way through a script** nothing is written either — a script that has
set some of its flags and not the rest is not a state to write down. The moment
a script *ends* is a window, and by then it is finished and you are standing
where it left you.

And the save and the sync are no longer one errand. The write is cheap and
wants the first window it can get; the sync cycle it wakes is expensive and
does not arrive for another few seconds. So they ask different questions and
take different windows — the save goes down at the door, and the cycle takes
whatever comes next.

## 1.13.2

**The stutter a few seconds *after* a save is gone too** (Gen1AutoSave 1.8.0).
1.13.1 stopped writing a save into a stride, and that held — but the write is
the cheap half. The expensive half is the sync cycle the write wakes, which
arrives a few seconds later on network time and decodes every save slot of
every game version through a character-at-a-time parser.

`QUIET SYNC` has held that out of walking frames since it was added, and it was
leaking through the same two holes the write had. Its idle test read the
player's `moving` flag, which drops for the single frame between two strides —
so walking a long route without stopping offered it an opening several times a
second. And the hold was capped at three seconds, which counted to three
without checking that you had stopped and then ran the plan wherever it landed.
Between the two, the stall a moment after every save was not an edge case, it
was the ordinary path.

A held direction counts as walking now, and the cap is gone: the reply is
already in hand, the engine's clock stops with the hold, and letting go of the
pad releases it on the next frame. Any menu, text box, battle or doorway
releases it immediately too. The collector's debt after a cycle waits for the
same kind of frame, since the transfer that follows the plan finishes on
network time and answers to nothing.

## 1.13.1

**`AUTO SAVE` never writes into a stride now** (Gen1AutoSave 1.7.0). 1.13.0
moved a due save onto the screens the game already blacks out -- a warp's fade,
a battle's return hold -- and that part worked. Two things in it still put a
write on a moving screen, which is the whole thing it was meant to stop.

The first was a 45-second cap on the waiting: a save that had not found a black
screen in that long was written on the route instead, on the reasoning that a
player who had not warped or fought in three quarters of a minute was standing
somewhere quiet. It never checked that they had *stopped*. So it waited out the
one window where the write would have been free and then gave up and wrote into
the walk.

The second is older, and is why this was reported in the first place. The write
was refused while the player was `moving`, and that flag drops for the single
frame between two strides -- so somebody walking a long route without stopping
satisfied "not moving" several times a second, and that gap is precisely where
a dropped frame is seen.

Idle means standing still now. A held direction says the next stride begins on
the next frame, so nothing is written into it. With that in place the cap is
not needed and is gone: a due save waits for as long as the walking lasts and
leaves by one of three doors -- a warp, the end of a battle, or you stopping.
There is no fourth.


## 1.13.0

**Everything the suite can change is now one row on the game's own OPTION
screen**, nested in folder cards, and the other half of the suite's settings
are on it too.

Everything was reachable before this and almost none of it was findable. The
bundle deliberately put no row on the OPTION screen -- the reasoning was that a
mod's settings live under `MODS` -- so the run button was at
`MODS > GEN1WILD QOL > OPTIONS > SPRINT`: three screens deep, behind a name
that is a repository rather than a thing, and with a fifty-fifty guess about
which half of the suite owned it. Installing both halves gave you two separate
lists to guess between.

### The door

One row on the `OPTION` screen, next to `MODS`. It is named after the cart when
a cart is running -- `WILD GREEN`, which is what was installed and what the
launcher calls it -- and after this bundle when one half is installed on its
own, where calling it `WILD GREEN` would be naming something that is not there.

Both halves add that row under one shared id, so the first one there wins and
the second finds it already present: one door, not two identical ones. The
`MODS > GEN1WILD QOL > OPTIONS` route still lands on the same screens for
anyone who learned it.

### The cards

Behind the door are folder cards -- which is how the game's own OPTION screen
has nested since it grew `SPEED`, `VIDEO` and `AUDIO` pages. Each says how many
of its rows are on.

| Card | Rows |
| --- | --- |
| `OUT IN THE WORLD` | `SPRINT`, `EASY HM USE`, `AREA BANNER`, and Gen1WildUI's `ELEVATOR PANEL` |
| `YOUR POKEMON` | `FOLLOWERS`, `REMEMBER MOVES`, `ALL 151`, and Gen1WildUI's `POKEDEX`, `POKEMON BOX`, `PARTY MENU` |
| `BATTLES` | `EXP SHARE`, `CAUGHT MARKER`, and Gen1WildUI's `BACKDROPS`, `BATTLE INTRO`, `BATTLE MENUS` |
| `ITEMS AND BAG` | Gen1WildUI's `BAG` and `ITEM INFO` |
| `SAVING AND SOUND` | `AUTO SAVE`, `AUTO CONTINUE`, `SOUND` |
| `MOD SETUP` | `MENU LAYOUT`, `MOD MANAGER` |
| `OTHER MODS` | every other loaded mod that has settings |

Four rows fit on a screen, which is the point of the exercise: thirteen
features flat was four screenfuls of scrolling to reach one row, and six cards
is one and a half with three or four rows behind each.

### Both halves, one menu

Gen1WildQOL and Gen1WildUI are one suite split in two for the index's sake, and
that split was leaking into the menu. Each bundle now publishes a description
of its own menu and draws the other's rows beside its own, delegating the
switch to the bundle that owns it and opening that bundle's own settings screen
on `A`. **Whichever half you open, you see the whole suite.**

With one half installed the lookup finds nothing and the menu is that half's
own, exactly as before. A sibling released before this exists is also a miss,
so the two can be updated in either order.

### The rest of what is installed

The last card is every other mod that is loaded and has settings of its own --
the rest of what a cart pins, plus anything installed by hand. Those rows are
built from the schema the mod registered, and written back through the same
tables and the same `mod.options_changed` event the mod manager uses, so a row
set here and a row set there are the same row.

### Three bundled mods came forward

- **`AUTO SAVE` writes on a loading screen** (Gen1AutoSave 1.6.0). The write was
  never the expensive part -- the collector catching up on what it threw away
  is -- and what made it *felt* was where that frame landed: a stutter in the
  middle of walking, the one place a dropped frame shows. A save that is due
  now waits for a screen the game is already blacking out (a warp's fade, a
  battle's return hold) and goes there, so the cost lands on a loading screen
  you were already waiting through. After three quarters of a minute with no
  warp and no battle it writes where it stands rather than not at all.

- **`FOLLOWERS` are drawn at the size their art was drawn at** (Gen1Follower
  1.5.0). The sheets are 16x16 and that is the whole detail budget; the scale
  floor was `0.6875`, so every small species was resampled down to 11px and
  lost five rows and five columns -- 67 of Bulbasaur's 138 opaque pixels. What
  survived read as a flat two-colour blob rather than a small Bulbasaur. The
  floor is `1.0` now and `POKEDEX SIZES` ships off, so nothing is drawn below
  native size unless you ask for it.

- **`SPRINT` stands down while a script is walking you** (Gen1Sprint 0.3.0).
  Oak's walk to the lab pins his step length to yours once, at the start;
  sprint made your step length depend on what you are holding, so Oak was left
  stepping at a length you no longer had and hopped -- step, pause, step, pause
  -- the whole way there.

## 1.12.0

**The option screen is grouped the way somebody looking for a setting reads
it**, and three bundled mods come forward with fixes.

The thirteen rows were in the order the mods happened to be added. `SPRINT`
was first, but `EASY HM USE` -- the other row about walking around -- was
thirteenth; `EXP SHARE`, which decides how the whole party levels and is the
row most likely to be changed before a new save is started, was tenth, *below*
the mod manager. The furniture sat in the middle here and last in
[Gen1WildUI](https://github.com/wild1walker/Gen1WildUI), so the two halves read
differently from each other.

They are grouped now, and the furniture is last in both halves:

| | Rows |
| --- | --- |
| getting around | `SPRINT`, `EASY HM USE`, `AREA BANNER` |
| your POKéMON | `FOLLOWERS`, `REMEMBER MOVES` |
| battles | `EXP SHARE`, `CAUGHT MARKER` |
| catching everything | `ALL 151` |
| saving | `AUTO SAVE`, `AUTO CONTINUE` |
| sound | `SOUND` |
| the furniture | `MENU LAYOUT`, `MOD MANAGER` |

**Nothing installs in a different order.** That is worth saying plainly,
because it nearly did: declaration order was doing two jobs at once, both the
menu's order and the tie-break for features sharing a load priority, so moving
a row up the list would have silently reordered installation among eight
features. Each feature now carries an `install_seq` fixing its load rank, and
the two orders move independently. A test reads the shipped `features.lua` and
asserts both, and fails if a future reorder drops a rank.

### The mods inside it

- **`AUTO SAVE` to 1.5.0** — a sync cycle no longer lands its stall in the
  frames you are mid-step in. The expensive part of a sync is built against the
  server's *reply*, so it arrived on network time with no relation to anything
  you did, which is why it read as the game hiccupping. New `QUIET SYNC` row.
- **`ALL 151` to 1.5.2** — `TEST BENCH` is a developer row now rather than one
  sitting in a shipped cart's options inviting a player to find out what it
  does.
- **`FOLLOWERS` to 1.3.3** — a dead option read removed. No behaviour change.

## 1.11.1

**The Pokémon standing on the maps stop flipping on the spot**, following
[Gen1Follower](https://github.com/wild1walker/Gen1Follower) to 1.3.2.

1.11.0's map Pokémon mirrored themselves left-to-right and back as you walked
around them, looking like they were trying to play a walk animation without
going anywhere. FOLLOWERS draws those sprites itself, because it sizes them
from the Pokédex, and its copy of the engine's pose rules mirrored an up- or
down-facing sprite whenever it was handed `stepFlip`. The engine mirrors only
on the stepping half of a stride — and `stepFlip` is not a stride, it is a flag
an NPC toggles when a step *ends* and then stands there holding.

The pose follows the engine rule for rule now. The follower carried the same
latent flip, hidden because it walks in step with the player; it is fixed too.

Nothing else moved: the other eight tracked mods are pinned where 1.11.0 left
them, no option key changed, and no save key changed.

## 1.11.0

**FOLLOWERS now covers the Pokémon standing on the maps**, following
[Gen1Follower](https://github.com/wild1walker/Gen1Follower) to 1.3.1.

Gen 1 draws every Pokémon that is part of a map from one of five shared
sheets — a "monster", a "bird", a "fairy", a "seel" and the one Snorlax. A
single monster is Mewtwo, a Meowth, a Machop and a Kangaskhan at once, and one
fairy is the Pokémon Fan Club's Pikachu as readily as it is a Clefairy. So the
follower walking behind you came from a set of 251 sheets while every Pokémon
you walked past did not, and the two never matched.

Fifty map objects across Red, Blue and Yellow now draw from the same sheet the
follower would use for that species, at the same Pokédex-proportional size:
the Fan Club's Pikachu and Seel, both sleeping Snorlax, Mewtwo, Articuno,
Zapdos and Moltres, Bill's fused form, Melanie's three, every Pokémon Center's
Chansey, and the rest. Each is picked by the map object's own name rather than
by its sprite id, so a Pidgey stays a Pidgey and a Pidgeot a Pidgeot.

Three are deliberately untouched: the monster, bird and fairy in the Copycat's
room are dolls and her joke is that they are, and the Power Plant's Voltorb and
Electrode wear the item-ball sprite because they are pretending to be item
balls. Bill is the one entry no game data settles — he only says he "got
combined with a #MON" — and he is drawn as a Kabuto by choice.

- A new row, `MAP POKEMON`, appears under FOLLOWERS in the bundle menu on its
  own; it is on by default and turning it off puts the cart's sprites back
  without a map reload. No existing option key moved, and no save key moved.
- FOLLOWERS' menu description says what the feature covers now.

Nothing else in the bundle changed: the other eight tracked mods are pinned
where 1.10.1 left them, and the four features maintained here are untouched.

## 1.10.1

**ALL 151 was switching itself off on every install.** The whole feature: no
substituted encounters, no version exclusives, no gift or fossil mons, no MEW
event -- and no LINK CABLE on the Celadon Dept. Store 4F shelf, which is the
symptom that got it noticed.

The cause was in this repository's build, not in Gen151. `tools/build.py`
dropped `build.lua` on the way in, along with the rest of what it reads as
repository furniture. `build.lua` is not furniture: Gen151 loads it at install
through `mod:read`, and gives up on the feature when it is not there --

```lua
if not (Rarity and Roll and Build and Placements and Hints) then return end
```

-- so every copy of the bundle ever built shipped a Gen151 that logged one
line and returned, while its options row still said ALL 151 was on. Standalone
[Gen151](https://github.com/wild1walker/Gen151) was never affected; it ships
its own files.

- `build.lua` and `bench.lua` are no longer excluded, in both bundles. A `.lua`
  file in a mod's root is mod code. A real build script in these repositories
  is Python under `tools/`, which the directory and suffix rules already drop.
- `modules/Gen151/` carries both files again, so ALL 151 installs and the BENCH
  option has something to switch on.
- `tools/check.py` grew the check that would have caught it: every Lua file a
  module names in its own code has to exist in `modules/`. It fails the build
  rather than leaving a feature to log its way out.

Nothing else changed. No option moved, no save key moved, and no other feature
is touched.

## 1.10.0

**STATUS COLOURS is removed**, at the author's request -- every part of it.

- The feature and its source are gone: no overworld tint, no colour on a
  POKéMON's picture anywhere, and thirteen rows fewer in this bundle's menu.
- `mod.exports.statusColours` is gone with it. It existed only to serve this,
  and nothing else read it.
- `mod.publish` is gone from the bundle runtime for the same reason. It was
  added so this feature could hand its table to the party and the box, it never
  had another caller, and a mechanism with no user is the one that quietly
  stops working.

Settings a player saved under `STATUS COLOURS` stay in the save as dead keys,
the way any removed mod's do. Nothing reads them and nothing writes them.

[Gen1Party](https://github.com/wild1walker/Gen1Party) 1.7.0 and
[Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) 1.5.0 drop their
half in the same pass; both are byte-identical to the releases before the tint
went in.

Nothing else in this bundle changed. Every other feature is untouched, and the
runtime is back to exactly what it was before this feature existed.

## 1.9.0

**The world tint is a colour filter over the finished frame now, which is what
it should have been from the start.**

Three mechanisms have been tried and the first two were invisible in the game
while being correct against the seam they used:

1. **SGB palette zones.** A map drawn from a full-colour GBC atlas has no
   four-colour palette to shift -- `sgbWorldZones` returns an empty list
   outright under RED++ -- so there was nothing to tint.
2. **A rectangle inside the overworld's own draw.** The overworld draws into a
   canvas of its own and the multiply did not survive the composite.

Both went *through* the rendering. This goes **over** it. `render.hud` is the
engine's own hook for "draw over the completed render pipeline"
(`src/core/Game.lua:699`): it runs after every pass, in screen space, and is
handed the playfield's exact geometry. So there is no canvas to guess at, no
blend mode to match, and no colour mode that can opt out of it -- a coloured
lens over the picture rather than a change to how the picture is made.

It covers the playfield only. The margins and the on-screen pad are untouched,
because the viewport says where the game actually is.

Unchanged: it is still off in battles and under a full-screen menu, still
swallows the poison tick's black flash and deepens instead, and still tops out
near the 0.45 alpha the vanilla flash used, so the strongest it gets is about
as strong as the thing it replaced.

### Still true, and still the one gap

A POKéMON's own picture on the **stats page** tints through the picture's
palette, which a full-colour sprite pack sits out by design. Painting a
rectangle there was tried in 1.8.1 and reverted: the zone covers the picture
*well*, so it turned the white square behind the POKéMON into a lavender block.
The party list and the box do not have this problem -- they tint the icon at
draw time, through
[Gen1Party](https://github.com/wild1walker/Gen1Party) 1.6.0 and
[Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) 1.4.0, which need
**Gen1WildUI 1.8.1 or later** installed.

## 1.8.2

Two fixes, and the second undoes something 1.8.1 got wrong.

### The world tint is alpha-blended, and now actually appears

It was multiplied. That worked on an opaque menu and did **nothing** on the map
-- the overworld draws into a canvas of its own, and a multiply against it does
not survive the composite the way a straight alpha blend does. The screenshots
showed exactly that split: the stats page changed, the overworld did not.

The thing being replaced was never multiplied either. The engine's own poison
flash is `setColor(0, 0, 0, 0.45)` and a rectangle in the **default** blend
mode, which is the one blend proven to land where this paints. So this is that
rectangle in a colour, held instead of pulsed, with its alpha scaled off the
tint depth and topping out near the same 0.45 -- the strongest it ever gets is
about as strong as the thing it took away, in colour, and never a blackout.

### The stats page goes back to shifting the picture's palette

1.8.1 painted a rectangle over the picture and that was wrong: the zone covers
the picture **well**, background included, so the white square behind the
POKéMON became a lavender block. It shifts the four colours the picture is
drawn through again -- the well's background is colour 0 of the species
palette, an off-white, so it stays an off-white.

The cost of that is honest and unchanged: a picture drawn from full-colour art
sits the shade-remap pass out by design, so this tints nothing for such a pack.
A lavender box for everyone is worse than no tint for some. Tinting the sprite
and not its background needs a seam to set a colour around the sprite's own
draw, and the engine does not offer one on that screen.

## 1.8.1

The stats page picture is **painted** rather than palette-shifted, which closes
the last surface that only tinted for four-colour art. Every place STATUS
COLOURS colours something now works the same way, and works whatever your
`COLORS` mode and whatever art you have installed.

The rect is not hard-coded. `SummaryMenu:sgbPalettes` already answers with an
HP-bar palette over the whole screen plus one zone over the picture, so the
picture's rect is the one zone that is *not* the whole screen. Reading it back
from the screen itself means the engine can move the picture without this
having an opinion about where it went -- and it is also why the HP bar is left
alone: that is the whole-screen entry, and it is skipped.

The engine's own draw still runs first and in full; this only paints over the
rect afterwards.

## 1.8.0

Publishes the condition as a **draw colour**, so the party list and the box can
tint a POKéMON whose art is full-colour.

The tint on a POKéMON's picture rode a palette zone, and a palette zone reaches
only art that goes through the shade-remap pass. A full-colour icon or sprite
pack sits that pass out **by design** -- Gen1Party marks its rect trueColor
precisely so the pass does not repaint it off its red channel -- so the tint
found nothing to colour for anyone running one. Same shape of mistake as the
world tint in 1.7.2, one layer up.

`mod.exports.statusColours.drawColour(mon)` answers with the colour to set
before drawing, or nil for "draw it as it is". Multiplied by the art, so white
is untouched and the colour shifts the hue while keeping the art's own light and
dark. [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.6.0 and
[Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) 1.4.0 use it.

It lives here rather than in each screen so the three surfaces keep agreeing --
and so the arithmetic is under test in one place instead of copied twice.

The stats page still tints through its palette zone. That screen's picture is
the engine's own draw and there is no seam to set a colour around just the
picture, so under a full-colour sprite pack it stays untinted.

## 1.7.2

**The world tint now works in every colour mode.** 1.7.0 and 1.7.1 both built it
on SGB palette zones, and that could never work for anyone running full-colour
art: `OverworldState:sgbWorldZones` returns an **empty list** outright when
`PaletteFX.usesGbcPack()` and the map has a `gbcAtlas`, so under RED++ there was
no four-colour palette to shift and the tint had nothing to bite on. The screen
stayed exactly as it was.

The thing being replaced was never a palette change either. The engine's own
poison flash is a rectangle drawn over the world:

```lua
love.graphics.setColor(0, 0, 0, 0.45)
love.graphics.rectangle("fill", 0, 0, 160, 144)
```

So this is that rectangle in a colour, held instead of pulsed. It is painted on
the end of the overworld's own draw, which puts it over the map and **under**
everything drawn after it -- text boxes, the START menu, every full-screen menu
-- because those are later states in the stack. That is why the menu keeps its
own colour without a single check for one.

It multiplies rather than washing: the rectangle's colour is lerped from white
toward the tint, so bright grass stays bright, dark tiles stay dark, and the
hue shifts across all of it. A tint of zero multiplies by white, which is the
untouched frame.

### Why it shipped twice

Every test drove the feature file directly, so a feature that installs
correctly and reaches the player doing nothing looked green. There is now a
test that starts where the game does -- the real `features.lua`, the real
`runtime/bundle.lua` -- and asserts a poisoned party ends with a rectangle
painted over the world. Both of the previous mechanisms fail it.

### Still palette-based, and worth knowing

The tint on a POKéMON's own picture -- party list, box, stats page -- still
rides the per-POKéMON palette zone those screens build. A **full-colour icon or
sprite pack sits that pass out by design**, so if your art is full-colour those
will not tint either. Same root cause, same fix available; say the word.

## 1.7.1

**The tint was on the wrong surface.** 1.7.0 turned the START menu purple and
left the map exactly as it was -- the opposite of the feature. Fixed.

The engine keeps two zone lists and they are not interchangeable. The
`render.zones` hook hands a mod the **UI pass**: 160x144 space, the menus and
text boxes. The map is drawn through a **different** list, in world-canvas
pixels, which the engine asks the overworld for a few lines after that hook
runs:

```lua
if worldDrawn and self.overworld.sgbWorldZones then
  worldZones = self.overworld:sgbWorldZones()
end
```

So tinting what the hook handed over could only ever colour the menu. The map
is `sgbWorldZones`, and that is what the feature wraps now. The hook is kept
because it runs once a frame with the game in hand, immediately before that
call, which makes it the right place to work out what colour the frame wants
and to swallow the poison tick -- but the list it hands over goes back
untouched. A tinted menu is not a subtler flash; it is a menu that has gone the
wrong colour.

The tests agreed with the bug, which is why it shipped: they asserted the hook's
list came back tinted, which was exactly the wrong thing to want. They now
assert both halves -- the UI list comes back *identical*, and the map's list
carries the colour -- so this cannot come back quietly.

Nothing else moved. The party list, the box and the stats page were always
right: those screens are drawn in the UI pass, which is the list their own
zones belong to.

### Known limits of the world tint

- A map whose own zone list is empty or absent gets no tint. That happens under
  the GBC pack with a full-colour atlas, where there is no four-colour palette
  to move, and on a map with no palette at all. Nothing is invented in
  world-canvas space to cover it.

## 1.7.0

STATUS COLOURS reaches the POKéMON themselves, and the world now reacts to
everything that takes HP rather than to poison alone.

- **`WORLD REACTS TO` defaults to `DAMAGING`** -- poison, bad poison and burn.
  Gen 1 runs the three of them through one routine,
  `HandlePoisonBurnLeechSeed`, and taking HP is the honest line to draw: a
  colour that means "this is costing you" is worth wearing, and one that means
  "this will be awkward in your next battle" is not. Only poison ticks in the
  field, so only poison deepens; a burn shows its colour while you walk and
  does its damage in battle. `POISON` narrows it back to the old default and
  `ANY STATUS` opens it to all five.
- **A POKéMON's own picture wears its condition** on the stats page -- the one
  screen that shows the full picture with the status printed beside it. Only
  the picture is tinted, not the page: the screen's full-screen HP-bar palette
  is left alone, or the bar would stop meaning what it means.
- **The party list and the box** tint too, through
  [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.5.0 and
  [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) 1.3.0, which ask
  this mod rather than carrying their own copy of the colours. The tint rides
  the per-POKéMON zone each already builds, over the species colours, so a
  poisoned CHARMANDER still reads as a CHARMANDER.

### The Pokédex is not in that list, on purpose

A dex entry is a page about a *species*. Gen1Dex never touches a POKéMON
instance and never reads the party, so there is no condition there to show:
RATTATA is not poisoned, your RATTATA is. Tinting it would have meant inventing
a status for a catalogue.

### Fixed

- **`LOW HP` could never have fired in a real game.** It read `mon.maxHP`;
  this engine keeps maximum HP in `mon.stats.hp` (`src/pokemon/Pokemon.lua`).
  The stub POKéMON in 1.6.0's tests carried the field the code was looking for,
  so the tests agreed with the bug. They now use the real shape, and the other
  two spellings are still accepted for a battler or a serialized POKéMON.

### For mod authors

A bundled feature can now publish an API on the bundle's own exports with
`mod.publish(name, value)`, which is how the party and the box reach this one:

```lua
local qol = mod.find("gen1_wild_qol")
local api = qol and qol.exports and qol.exports.statusColours
```

Two features cannot publish the same name -- the second is refused rather than
silently winning, which would make the answer depend on feature order.

## 1.6.0

New feature: **STATUS COLOURS**, on by default.

**The overworld stops flashing black when a POKéMON is poisoned.** It wears
purple instead, for as long as the poison lasts, and the tick that takes the HP
deepens the colour for a moment rather than blacking the screen out. Gen 1's
flash fires twice every fourth step, for as long as you stay poisoned, and what
it communicates -- "someone lost a point" -- fits in a colour. The state is now
visible the whole time instead of announced twice a second, which is gentler to
look at and strictly more information.

It is a palette change, not an overlay. The feature answers `render.zones`, the
hook the engine offers for "custom colorization", so the four colours the frame
is blitted through are what move -- the same thing a Super Game Boy palette
swap does. Nothing is layered over the picture and nothing is dimmed: the
screen keeps its full range of light and dark and simply changes hue, so text
over the map stays exactly as readable as it was.

- **`WORLD REACTS TO`** is `POISON` by default, meaning poison and bad poison.
  Poison is the condition that is doing something to you while you walk, which
  is why it is the one the game already interrupts for. `ANY STATUS` opens it
  to the rest -- worth knowing that paralysis lasts until a town, so that
  setting will paint the world yellow for a long time to say something no step
  changes.
- **`DEPTH`** is `SUBTLE`, `NORMAL` or `STRONG`. Even `STRONG` at the peak of a
  tick stays well short of opaque; going all the way would be the blackout
  again in a different colour.
- **`REPLACE FLASH`** off keeps the resting tint and hands the vanilla flash
  back, for anyone who wants the colour and still wants to be told.
- **A row for each state**, all on: `POISON`, `BAD POISON` (deeper purple --
  Gen 1 keeps Toxic as poison plus a counter, so the colour is what tells them
  apart), `BURN`, `FREEZE`, `PARALYSIS`, `SLEEP`, `FAINTED GREY` and `LOW HP`.
  A party carrying several wears the one that matters most: fainted outranks
  poison, poison outranks the rest, and low HP ranks under every status because
  a poisoned mon at low HP is poisoned first.
- `LOW HP` uses a fifth of max HP, the same threshold as the engine's own
  low-health alarm, so the colour and the sound agree.

### Not in this release

The tint is the **world** only. Colouring a POKéMON's own picture in the dex,
party and box -- purple when poisoned, grey when fainted -- needs each of those
screens to say where it drew that POKéMON, and the three that draw them here
are `Gen1Dex`, `Gen1Party` and `Gen1BillsBox` in the other bundle. The engine's
two sprite hooks only swap which file is loaded; they cannot tint one. So that
half is a change to those three mods and it is next, not forgotten. This
release publishes what the world is wearing through `mod.exports.statusColours`
so they have one answer to read rather than three copies of this table.

## 1.5.0

**This bundle no longer puts a row on the game's OPTION screen.** Its settings
live where a mod's settings live: `MODS` > `Gen1WildQOL` > `OPTIONS`, which lands
on the same nested screens it always did -- every feature, each with its own
page. Nothing was removed from the menu and nothing moved inside it; only the
way in changed, and there is now one of them instead of two.

The OPTION screen is the game's own, and a bundle of a dozen mods was spending
a line of it on something the mod manager already lists.

Also follows both shared menu features:

- **MENU LAYOUT** ->
  [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) 0.2.8. Its
  `MENU MANAGER` row now sits at the **top** of the OPTION screen, above
  `SPEED`.
- **MOD MANAGER** -> [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu)
  0.9.0, which is what makes that possible. Since the engine grouped the OPTION
  screen it lays out the rows its own order names first and appends everything
  else behind them, so no mod could reach the front however it anchored itself.
  A row may now ask by carrying `top`, and rows that ask are lifted. It
  reorders what is drawn, never the flat list the hook built, and it runs
  whatever `STYLE` and `HIDE CANCEL` are set to.

The OPTION screen now reads `MENU MANAGER`, `SPEED`, `VIDEO`, `GRAPHICS`,
`AUDIO`, `PERFORMANCE`, `RULESET`, `BATTLE OPTIONS`, `EXTRAS`, `MODS`, then the
platform rows.

## 1.4.3

Fixes the OPTION screen. Both of the shared menu features moved.

- **MOD MANAGER** -> [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu)
  0.8.2. **The screen was showing the wrong rows.** With `STYLE = MODERN` and
  `HIDE CANCEL` on -- both defaults, so this was everyone -- the arrow sat on
  one row while the press edited another, and `MODS` looked like it had been
  taken off the screen entirely. The engine grouped that screen and now keeps
  two lists: the flat one the `ui.options.rows` hook builds, and the one on
  screen, where a group's members collapse into a single opener. The cursor
  counts the second; this mod's `CANCEL`-hiding decoration drew the first, so
  the two disagreed from the top row down. `MODS` is ninth in the view and
  thirtieth in the flat list, which is where it was being drawn. Both halves
  read the view now.
- **MENU LAYOUT** ->
  [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) 0.2.7. Its
  `MENU MANAGER` row is anchored to `MODS` rather than appended, so it sits
  with the other mod rows instead of last of all, behind `CONTROLS`, `DATE
  FORMAT` and the platform rows. Grouping runs after the hook and appends
  whatever the engine's own order does not name, which is what stranded it.

The top level now reads `SPEED`, `VIDEO`, `GRAPHICS`, `AUDIO`, `PERFORMANCE`,
`RULESET`, `BATTLE OPTIONS`, `EXTRAS`, `MODS`, and then the mod rows together:
`Gen1WildUI`, `Gen1WildQOL`, `MENU MANAGER`.

## 1.4.2

Adds the `LICENSE` this repository never had. Every standalone mod in the suite
ships one and both bundles did not, while the index entry claimed MIT on their
behalf -- so the claim is now in the repository making it, and in the zip.

It is scoped rather than blanket: MIT over the bundling -- the loader, the
feature registry, the runtime, the adapters, the tools, the suites -- and no
claim at all over the mods carried under `modules/`, each of which keeps its
own licence file where the build put it. `EXP SHARE` and the three `QUALITY OF
LIFE` features are maintained here and neither original states any terms, so
the file says that plainly and leaves them to their authors rather than
assigning any.

No code changed.

## 1.4.1

Follows two of its mods; everything else here is already on its newest release.
No option key was added, renamed or removed, so nothing in the menu moves.

- **FOLLOWERS** → [Gen1Follower](https://github.com/wild1walker/Gen1Follower)
  1.2.1. Followers now darken with the rest of an unlit cave instead of walking
  around Rock Tunnel in full colour while everything else is a silhouette.
- **REMEMBER MOVES** → [Gen1Remember](https://github.com/wild1walker/Gen1Remember)
  1.0.1. The popup drops its heading: the row you pressed already said REMEMBER
  and the box opens over it, so the title repeated the word back at you.

## 1.4.0

Adds **REMEMBER MOVES**, from
[Gen1Remember](https://github.com/wild1walker/Gen1Remember) — teach a Pokémon a
move it has forgotten, from the popup you already open on it. Tracked as a
submodule pinned to 1.0.0. It ships on, and `Gen1Remember` joins the manifest's
conflicts, so the bundle and the standalone are mutually exclusive.

| Row | Ships |
|---|---|
| `PARTY REMEMBER` | on |
| `BOX REMEMBER` | on |
| `PRE-EVO MOVES` | on |
| `HIDE WHEN EMPTY` | on |

`REMEMBER MOVES` takes a relaunch to switch: `PARTY REMEMBER` and `BOX REMEMBER`
are two surfaces rather than a switch for the mod, so there is no row to donate
as its master and the bundle gates it at load.

`BOX REMEMBER` hangs its row in Gen1BillsBox's popup, and Gen1BillsBox lives in
[Gen1WildUI](https://github.com/wild1walker/Gen1WildUI). That lookup crosses the
split, and needs Gen1WildUI 1.3.0 or newer — the version whose Gen1BillsBox
publishes the provider registry. Without it the party row still works.

### Fixed

- **`mod.find` handed back the wrong shape, and cross-mod integrations went
  quietly dead.** The engine's own returns a handle — `{ id, version, exports }`
  — and mods read it that way. The bundle's registry answered with the exports
  table itself, so `dex.exports` was nil and the integration simply did nothing
  rather than failing. Gen151's Pokédex catch hints had never registered inside
  this bundle. Handles now match the engine's, `tools/build.py` writes the
  version map they carry, and the shape is pinned by a test.

## 1.3.0

**`BATTLE XP BAR` has moved out of this bundle.** It is `XP BAR` in
[Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI) now, which ships in
[Gen1WildUI](https://github.com/wild1walker/Gen1WildUI) — a battle UI feature,
in the battle UI mod.

The move is a bug fix, not a tidy-up. From here the bar was drawn by a wrapper
around `battle.draw`, which runs after **every** link on `battle.overlay`
however high a priority they carry — so it could not be drawn over by anything
and had to clip itself instead. It clipped to `x=88`, which is where the
*vanilla* move panel ends; Gen1BattleUI draws a fourteen-tile panel that ends
at 112, and the twenty-four pixels between were a blue line lying across that
panel's PP row every time a move menu was open. Raising Gen1BattleUI's hook
priority did nothing, because priority was never what decided the order.

Inside Gen1BattleUI the bar and the panel are drawn by one function, bar
first, so the panel covers it the way it covers anything else beneath it — and
a panel that changes width takes the covering with it, which no clip could
have done.

- If you run **Gen1WildUI**, the bar is there and on by default, as it was
  here. Its row is `XP BAR` under `BATTLE MENUS`.
- If you run **this bundle alone**, the bar is gone. That is the cost of the
  move and it is a real one.
- `qol_exp_bar` is retired rather than reused. A key that means something new
  to a save that already has it set is worse than a key that is absent.
- The 3D-battle path is **not** carried over. It drew into another mod's
  canvas through a handshake with that mod's `snapHUDs`, and the handshake
  decided whether the path was taken at all; ported without it, the path would
  be taken whenever that mod was loaded, which is worse than not having it.
- The faint guard moved with the feature — the bar still stops when your
  Pokémon goes down and the engine clears the HUD from under it.

## 1.2.0

Follows [Gen1AutoSave](https://github.com/wild1walker/Gen1AutoSave) to **1.4.0**
(from 1.3.4). Everything else is already on its newest release.

It brings one new row, which appears under `AUTO SAVE` on its own — the bundle
reads each feature's schema at load, so an upstream that adds an option needs
no change here:

| Row | Ships |
|---|---|
| `HEAL CONFLICTS` | on |

No option key was renamed or removed, and `enabled` — the row this bundle uses
as AUTO SAVE's master switch — is still honoured, so the switch keeps working.

### Fixed

- CI ran each vendored mod's own test suite from the wrong directory. Several
  reach their subject with a relative `loadfile("../main.lua")`, so they failed
  on a nil call wherever else they were invoked from, and the step reported
  warnings that said nothing about the mod. Gen1AutoSave's five all pass from
  their own directory.

## 1.1.0

### Fixed

- **The shared-EXP line no longer collides with the continue arrow.** Gen 1's
  battle box draws character *i* at `x = 8 + (i-1)*8`, so the eighteenth lands
  on x=144 — and the blinking arrow is drawn at exactly that column. The line
  read `amongst the party!`, which is eighteen characters, so the bang and the
  arrow rendered as one blob in the corner. It is now `amongst the party`.

- **`EASY HM USE` did nothing when switched on.** It — and `BATTLE XP BAR` and
  `CAUGHT MARKER` with it — had *two* switches: the bundle's, which only
  decided whether to install the feature, and the feature's own row, which
  decided whether it did anything. Turning the feature on installed something
  still set to OFF, and the row that actually mattered sat one screen down
  saying the opposite. Each feature's own row is now its master, the way
  `AREA BANNER`'s already was, so there is one switch — and a live one, with
  no relaunch.

### Changed

Four features that shipped off now ship on:

| Feature | Was | Now |
|---|---|---|
| `BATTLE XP BAR` | off | **on** |
| `CAUGHT MARKER` | off | **on** (`ON (Gen2)`) |
| `AREA BANNER` | off | **on**, 3 seconds |
| `EASY HM USE` | off | **on** |

These only affect a save that has never carried the setting; a stored choice,
including OFF, is untouched. All four switch live now — none of them are among
the rows the menu marks with an asterisk. `EASY HM USE`'s sub-rows are unchanged — `WATER
INTERACTION` already shipped `FISH FIRST`, `REPEL PROMPT` already shipped on,
and `CUT GRASS` inherits the master until it is set.

## 1.0.0

First release. The quality-of-life half of the Gen1Wild index, consolidated
into one installable mod.

### Features

Each of these is a row in `OPTION > GEN1WILD QOL`, switched on or off by
itself, with its own settings one press of A away:

| Feature | From | Ships |
|---|---|---|
| SPRINT | [Gen1Sprint](https://github.com/wild1walker/Gen1Sprint) | on |
| AUTO SAVE | [Gen1AutoSave](https://github.com/wild1walker/Gen1AutoSave) | on |
| AUTO CONTINUE | [Gen1AutoContinue](https://github.com/wild1walker/Gen1AutoContinue) | on |
| SOUND | [Gen1SoundQOL](https://github.com/wild1walker/Gen1SoundQOL) | on |
| FOLLOWERS | [Gen1Follower](https://github.com/wild1walker/Gen1Follower) | on |
| ALL 151 | [Gen151](https://github.com/wild1walker/Gen151) | on |
| EXP SHARE ‡ | originally [exp_share](https://github.com/ShaneMcGovernIE/exp_share) | on, GEN 5+ |
| BATTLE XP BAR ‡ | originally [Quality of Life](https://github.com/unxpected-uxp/pokemon-gen1-recomp-mod-qol) | off |
| CAUGHT MARKER ‡ | Quality of Life | off |
| AREA BANNER ‡ | Quality of Life | off |
| EASY HM USE ‡ | Quality of Life | off |
| MENU LAYOUT † | [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) | on |
| MOD MANAGER † | [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu) | on |

‡ Maintained in this repository rather than tracked upstream: the source is
under `maintained/` and edits go straight in. The credit for what these do
still belongs to their original authors, named in the README.

† Carried by Gen1WildUI as well. With both bundles installed exactly one sets
it up, and its settings live under a shared id so they do not move when the
other bundle is the one that wins.

### Changed from upstream

- **EXP SHARE defaults to GEN 5+** rather than OFF. The fighters keep their
  full experience and every living bench Pokémon gains half a fighter's share.
  Seeded once, on a save that has never carried the setting; a stored choice is
  never overwritten.
- **AREA BANNER is redrawn.** Upstream's banner is the dialogue box's exact
  geometry — twenty tiles wide, four tall, flush with the bottom of the screen
  — with one line of text in it. It is now a plaque sized to the name it
  carries, anchored top-left by default, sliding in and out from its edge.
  `POSITION` moves it; `BOTTOM` restores upstream's placement.
- **The XP bar stops drawing when your Pokémon faints.** Upstream's keeps
  going: the engine clears the player HUD the moment the mon goes down, but
  the bar's guards (`safari`, `demo`, `showPlayerBack`, the intro slide) are
  all still false, so it carries on painting a blue stripe over the empty
  space the HUD was cleared from. The caught-indicator feature in the same mod
  already guards its own side with `not battle.enemy.fainted`; this is the
  matching predicate for the player side, applied without editing the vendored
  file.
- **The four Quality of Life features are separate rows** rather than one
  submenu, because wanting easy HM use is no reason to want an XP bar.
- **EXP SHARE is configured in the bundle menu**, not on the engine's own
  OPTIONS screen, so every feature in this bundle has one home.
