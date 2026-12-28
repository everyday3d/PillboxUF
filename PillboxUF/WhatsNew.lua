-- What's new, shown in the What's new window. Made from CHANGELOG.md by tools\make_whatsnew.ps1: do not edit by hand.
local ADDON, ns = ...
ns.NewsData = {
    { version = "0.17.0", changes = {
        "Fully quit and restart the game after updating (there are new files).",
        "Breath, fatigue and feign death get their own bars with moving art. Drag them where you like.",
        "Flights get a sky bar, coloured for the city you are flying to.",
        "Bubbles drift up your mana, embers rise in rage and sparks crackle on energy.",
        "Switches to turn the new bar art off.",
    } },
    { version = "0.16.0", changes = {
        "Fully quit and restart the game after updating (there are new files).",
        "A themed cast bar over your mana bar: taller, with moving art, a bright leading edge, and the spell's name and time on top.",
        "Every spell you cast or channel has its own look, for all nine classes. Anything not listed wears your talent spec's look.",
        "Drag it off your frame (options open, frames unlocked) to have it on its own, bigger, with the spell's icon.",
        "Switches to turn it off and get the plain bar back.",
    } },
    { version = "0.15.0", changes = {
        "Dispel buttons on the party and raid frames, working in combat, with an optional key.",
        "Main tank frames, a threat line and a tank mode that shows who pulled a mob off you.",
        "A list of enemy casts to interrupt first, with a warning on the icon (/pb kick).",
        "A green arrow on your portrait when your finished quests are enough to level.",
        "On your frame and the party and raid squares, Ctrl + right-click dispels and plain right-click opens the menu.",
        "Rounder corners on windows, buttons and panels, and switches where there were still tick boxes.",
    } },
    { version = "0.14.0", changes = {
        "The settings screen is rebuilt: a title band, wider spot buttons around the sample square, and switches in two columns for party and raid, unit frames and extras.",
        "Fully quit and restart the game after updating (there is a new file).",
    } },
    { version = "0.13.1", changes = {
        "A long name on the player or target frame no longer runs into the health number.",
    } },
    { version = "0.13.0", changes = {
        "Fully restart the game after updating (this version adds new files).",
        "Focus frame: a small frame for your focus, with its buffs and debuffs. It takes the place of the game's (untick it under Extras to get that back).",
        "Elite, rare and boss targets get a crest and rim: gold, silver, or red iron with a skull. It can be turned off.",
        "Hover the experience bar or ring for the details, including what your finished quests would give.",
        "The Bonus XP effect shows on the player frame with the time left.",
    } },
    { version = "0.12.0", changes = {
        "Fully restart the game after updating (this version adds a new file).",
        "The options are in three tabs now (Party and raid, Unit frames, Extras), so they are not crowded.",
        "The skin is picked from a list with a preview: point at a name to see that skin on the player frame, click to choose it.",
        "Experience as a ring round the player's portrait (an option under Player frame): experience in purple, rested in blue, so the bars get the room the strip used.",
        "/pb opens the options too, like /pillbox and /pbuf.",
        "The experience strip is thicker and brighter, on a dark track, so it is easier to see.",
    } },
    { version = "0.11.0", changes = {
        "Fully restart the game after updating (this version adds new files).",
        "A Glass skin for the unit frames: a dark frosted panel with a thin teal rim and glow, a soft shine across the top and a matching ring round the portrait. Pick it with the Skin button in the options, or /pillbox skin glass.",
    } },
}
