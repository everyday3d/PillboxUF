-- What's new, shown in the What's new window. Made from CHANGELOG.md by tools\make_whatsnew.ps1: do not edit by hand.
local ADDON, ns = ...
ns.NewsData = {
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
    { version = "0.10.1", changes = {
        "Fully restart the game after updating (this version adds a new file).",
        "One What's new window for all of my addons. After an update it opens by itself and lists every addon you have installed, each with its logo. Open it any time with /pillbox new.",
        "A shout out to the guild Leave it to Cleaver.",
    } },
    { version = "0.10.0", changes = {
        "Fully restart the game after updating (this version adds a new file).",
        "Your interrupt on the target's cast bar: your class's spell shows beside the bar when the cast can be stopped, with its cooldown. Off until you tick it, along with the target's cast bar.",
        "Mana call-out: pick the spell \"low\" is measured by, with the button under the tick box.",
        "/pillbox mana why and /pillbox mana test open a window that shows what the call-out sees.",
        "The mana call-out stayed quiet, because the game keeps your mana number from addons. It now goes by whether you can still afford your class's big heal, or the spell you pick. It says when you drink, and when you are done.",
    } },
}
