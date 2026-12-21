-- What's new, shown in the What's new window. Made from CHANGELOG.md by tools\make_whatsnew.ps1: do not edit by hand.
local ADDON, ns = ...
ns.NewsData = {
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
    { version = "0.9.0", changes = {
        "Mana call-out: in a five man party, your group is told when a fight leaves you low on mana or you sit to drink, and told to go once you are back to 90%. Off until ticked in the options (or /pillbox mana); pick the level on the button beside it.",
    } },
    { version = "0.8.0", changes = {
        "Fully restart the game after updating (this version adds a new file).",
        "Swing timer for melee: a bar that fills between your auto attacks, with a second one for an off hand. Off until you tick \"Swing timer (melee)\" under Extras, or type /pillbox swing. It shows while you are swinging, and you can drag it where you like. The game has a swing timer of its own: switch that off if you see two.",
    } },
    { version = "0.7.5", changes = {
        "Fully restart the game after updating (this version adds a new file).",
        "/pillbox debug: prints your version and any errors from the addon since you logged in, ready to screenshot for a bug report.",
    } },
    { version = "0.7.4", changes = {
        "Flight bar: it is now twelve glowing cells in green on a dark backing, lighting one by one as the ride goes with the next one pulsing. On a route not flown before, one bright cell sweeps to and fro while the time counts up. The words on it have a dark outline so they read clearly.",
    } },
    { version = "0.7.3", changes = {
        "Flight in the mana bar: on a flight path your mana bar fills as the ride goes, with the place you are flying to and the time left on it. Point at it for the details. The first time you fly a route it is timed, and the bar glows and counts up; after that it fills. Untick it with \"Flight in the mana bar\" in the settings.",
        "Aggro: a square with aggro now gets a light red outline instead of a light red fill, so the square stays clear.",
    } },
}
