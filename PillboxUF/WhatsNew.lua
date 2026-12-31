-- What's new, shown in the What's new window. Made from CHANGELOG.md by tools\make_whatsnew.ps1: do not edit by hand.
local ADDON, ns = ...
ns.NewsData = {
    { version = "0.19.0", changes = {
        "Fully quit and restart the game after updating (there are new files).",
        "Seven health bar textures: liquid glass, brushed steel, dragon scale, cracked ice, stitched leather, oak grain and molten rock. Pick one under Unit frames in the options, or /pb texture.",
        "Share your setup: your layout and switches as one line of text, to copy to a friend or another character (Extras in the options, or /pb share). Undo puts yours back.",
    } },
    { version = "0.18.1", changes = {
        "The XP ring round your portrait shows your XP on top of your rested XP.",
    } },
    { version = "0.18.0", changes = {
        "Fully quit and restart the game after updating (there are new files).",
        "Every profession has its own cast bar: smithing, alchemy, cooking, tailoring, engineering, mining, herbalism, skinning, leatherworking, enchanting, first aid and fishing.",
        "Rested XP is easier to tell from the XP you have.",
    } },
    { version = "0.17.1", changes = {
        "Cast bar art is no longer cut off at the top and bottom, on every spell. The bar is a little taller.",
    } },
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
}
