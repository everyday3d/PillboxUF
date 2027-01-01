# Changelog

## 0.19.1

### Fixed
- The game no longer blocks its own commands, such as /invite and /ginvite, because of this addon.

## 0.19.0

Fully quit and restart the game after updating (there are new files).

### New
- Seven health bar textures: liquid glass, brushed steel, dragon scale, cracked ice, stitched leather, oak grain and molten rock. Pick one under Unit frames in the options, or /pb texture.
- Share your setup: your layout and switches as one line of text, to copy to a friend or another character (Extras in the options, or /pb share). Undo puts yours back.

## 0.18.1

### Fixed
- The XP ring round your portrait shows your XP on top of your rested XP.

## 0.18.0

Fully quit and restart the game after updating (there are new files).

### New
- Every profession has its own cast bar: smithing, alchemy, cooking, tailoring, engineering, mining, herbalism, skinning, leatherworking, enchanting, first aid and fishing.

### Changed
- Rested XP is easier to tell from the XP you have.

## 0.17.1

### Fixed
- Cast bar art is no longer cut off at the top and bottom, on every spell. The bar is a little taller.

## 0.17.0

Fully quit and restart the game after updating (there are new files).

### New
- Breath, fatigue and feign death get their own bars with moving art. Drag them where you like.
- Flights get a sky bar, coloured for the city you are flying to.
- Bubbles drift up your mana, embers rise in rage and sparks crackle on energy.
- Switches to turn the new bar art off.

## 0.16.0

Fully quit and restart the game after updating (there are new files).

### New
- A themed cast bar over your mana bar: taller, with moving art, a bright leading edge, and the spell's name and time on top.
- Every spell you cast or channel has its own look, for all nine classes. Anything not listed wears your talent spec's look.
- Drag it off your frame (options open, frames unlocked) to have it on its own, bigger, with the spell's icon.
- Switches to turn it off and get the plain bar back.

## 0.15.0

### New
- Dispel buttons on the party and raid frames, working in combat, with an optional key.
- Main tank frames, a threat line and a tank mode that shows who pulled a mob off you.
- A list of enemy casts to interrupt first, with a warning on the icon (/pb kick).
- A green arrow on your portrait when your finished quests are enough to level.

### Changed
- On your frame and the party and raid squares, Ctrl + right-click dispels and plain right-click opens the menu.
- Rounder corners on windows, buttons and panels, and switches where there were still tick boxes.

## 0.14.0

### Changed
- The settings screen is rebuilt: a title band, wider spot buttons around the sample square, and switches in two columns for party and raid, unit frames and extras.
- Fully quit and restart the game after updating (there is a new file).

## 0.13.1

### Fixed
- A long name on the player or target frame no longer runs into the health number.

## 0.13.0

Fully restart the game after updating (this version adds new files).

### New
- Focus frame: a small frame for your focus, with its buffs and debuffs. It takes the place of the game's (untick it under Extras to get that back).
- Elite, rare and boss targets get a crest and rim: gold, silver, or red iron with a skull. It can be turned off.
- Hover the experience bar or ring for the details, including what your finished quests would give.
- The Bonus XP effect shows on the player frame with the time left.

## 0.12.0

Fully restart the game after updating (this version adds a new file).

### New
- The options are in three tabs now (Party and raid, Unit frames, Extras), so they are not crowded.
- The skin is picked from a list with a preview: point at a name to see that skin on the player frame, click to choose it.
- Experience as a ring round the player's portrait (an option under Player frame): experience in purple, rested in blue, so the bars get the room the strip used.
- `/pb` opens the options too, like `/pillbox` and `/pbuf`.

### Changed
- The experience strip is thicker and brighter, on a dark track, so it is easier to see.

## 0.11.0

Fully restart the game after updating (this version adds new files).

### New
- A Glass skin for the unit frames: a dark frosted panel with a thin teal rim and glow, a soft shine across the top and a matching ring round the portrait. Pick it with the Skin button in the options, or `/pillbox skin glass`.

## 0.10.1

Fully restart the game after updating (this version adds a new file).

### New
- One What's new window for all of my addons. After an update it opens by itself and lists every addon you have installed, each with its logo. Open it any time with `/pillbox new`.
- A shout out to the guild Leave it to Cleaver.

## 0.10.0

Fully restart the game after updating (this version adds a new file).

### New
- Your interrupt on the target's cast bar: your class's spell shows beside the bar when the cast can be stopped, with its cooldown. Off until you tick it, along with the target's cast bar.
- Mana call-out: pick the spell "low" is measured by, with the button under the tick box.
- `/pillbox mana why` and `/pillbox mana test` open a window that shows what the call-out sees.

### Fixed
- The mana call-out stayed quiet, because the game keeps your mana number from addons. It now goes by whether you can still afford your class's big heal, or the spell you pick. It says when you drink, and when you are done.

## 0.9.0

### New
- **Mana call-out:** in a five man party, your group is told when a fight leaves you low on mana or you sit to drink, and told to go once you are back to 90%. Off until ticked in the options (or `/pillbox mana`); pick the level on the button beside it.

## 0.8.0

Fully restart the game after updating (this version adds a new file).

### New
- **Swing timer for melee:** a bar that fills between your auto attacks, with a second one for an off hand. Off until you tick "Swing timer (melee)" under Extras, or type `/pillbox swing`. It shows while you are swinging, and you can drag it where you like. The game has a swing timer of its own: switch that off if you see two.

## 0.7.5

Fully restart the game after updating (this version adds a new file).

### New
- **`/pillbox debug`:** prints your version and any errors from the addon since you logged in, ready to screenshot for a bug report.

## 0.7.4

### Changed
- **Flight bar:** it is now twelve glowing cells in green on a dark backing, lighting one by one as the ride goes with the next one pulsing. On a route not flown before, one bright cell sweeps to and fro while the time counts up. The words on it have a dark outline so they read clearly.

## 0.7.3

### New
- **Flight in the mana bar:** on a flight path your mana bar fills as the ride goes, with the place you are flying to and the time left on it. Point at it for the details. The first time you fly a route it is timed, and the bar glows and counts up; after that it fills. Untick it with "Flight in the mana bar" in the settings.

### Changed
- **Aggro:** a square with aggro now gets a light red outline instead of a light red fill, so the square stays clear.

## 0.7.2

### Fixed
- **Errors in combat:** hiding the game's cast bar and combo points, and closing the settings with Escape, no longer leave the game's code tainted.

## 0.7.1

Fully restart the game after updating (this version adds a new file).

### New
- **Version line in the settings:** shows which version is running and whether a newer one has been seen. An addon cannot look it up online, so it learns of a newer version from players in your group or guild who run one, and says so in chat once.


## 0.7.0

Full restart needed after updating.

### New
- **Skins for the unit frames:** Liquid capsule, Royal gryphon, Dragonfire, Tavern oak, Frostbound and Arcane. Pick one with the Skin button in the options or `/pillbox skin`. Classic is still the one you start with.
- **Ready checks cover the whole frame** with a big tick or cross, so you can see it at a glance.
- **Lively 3D portraits:** the faces talk, laugh and nod, roar as a fight starts, cheer when you level and lie down when dead. On to start with.

## 0.6.1

A `/reload` is enough after updating.

### Fixed
- **Raid marks now show** on your frame, your target, target of target and pet, on top of the portrait.

## 0.6.0

A `/reload` is enough after updating.

### New
- **Overheal mark:** when a heal on the way is bigger than the missing health, a red mark shows at the right end of the health bar, growing with the amount wasted. It comes with incoming heals.

## 0.5.1

A `/reload` is enough after updating.

### Fixed
- **Incoming heals now show.** The pale green stretch was being drawn underneath the health bar's background.

### New
- **`/pillbox heals`** says what the game reports about heals on the way, and **`/pillbox healtest`** draws a sample on your frame.

## 0.5.0

A `/reload` is enough after updating.

### New
Two new options, both off until you tick them.
- **Res on the way:** a dead player someone is already resurrecting says "res coming", with an icon on party and raid squares.
- **Energy tick spark:** for rogues and cat druids, a spark on the energy bar that times your energy ticks.

## 0.4.0

A `/reload` is enough after updating.

### New
Four extras. All are off until you tick them under Extras in the options.
- **Missing class buffs** on party and raid squares: a small icon for Fortitude, Intellect, Mark of the Wild or a blessing that someone lacks and your group can cast.
- **Target's cast bar**, in the target's mana bar.
- **Combo points** on the target frame, for rogues and cat druids.
- **Pet frame**, with a hunter pet's mood.

## 0.3.0

A `/reload` is enough after updating.

### New
- **Incoming heals.** A pale green stretch past the end of a health bar shows the heals being cast on that unit, yours and everyone else's. It is on every Pillbox frame. Untick "Show heals on the way" in the options if you would rather not see it.

## 0.2.0

A `/reload` is enough after updating.

### New
- **Keep the game's party and raid frames** if you like: untick "Use Pillbox's party and raid frames" in the options, then /reload.
- Hover over any option to see what it does.

### Changed
- Bigger letters in the options window.
- Bigger health numbers on the player and target frames.

## 0.1.0

First release.

### New
- Pill-shaped player, target and target of target frames with 3D or flat portraits and class coloured health bars.
- Cast bar in the mana bar, mana tick spark, experience and rested strip, and a Zzz while gaining rested experience.
- Buffs and debuffs with a clock sweep and tooltips. Right-click drops one of your buffs. Each frame can swap which side they sit on.
- Big gold-ringed buffs on your target that you can dispel, click to cast (Priest, Shaman, Warlock, Hunter).
- Compact party and raid frames with separate 10, 25 and 40-man layouts.
- You pick what the border, centre and corners show: dispels, debuffs, aggro, raid marks, ready checks, leader, tank and healer.
- Light red square on anyone with aggro, and fading for players out of range.
- Drag frames where you want them, with a gray box showing where the raid will sit, and previews for 5, 10, 25 or 40 players.
- Options with `/pillbox` or under Options > AddOns.
