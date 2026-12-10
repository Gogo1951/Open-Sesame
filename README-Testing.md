# Open Sesame // Test Plan

Open Sesame opens clams, containers and unlocked lockboxes in your bags and empties corpses without the loot window. This is its final release, so most of all we want to know that the farewell pointing players to GogoLoot shows up and that nothing else broke.

**Play on Classic Era, Season of Discovery, WoW Forever and TBC Anniversary.** If something looks wrong, tell us the check number and what you saw on [Discord](https://discord.gg/eh8hKq992Q).

## What's New

1. Log in without GogoLoot installed: a popup says Open Sesame is now part of GogoLoot, and an End of Support line prints in chat, even with the welcome message turned off.
2. Hover the mini-map button: a menu opens where you can turn Auto-Opening and Speedy Loot on and off, with any locked boxes in your bags listed at the top.
3. With Speedy Loot on, loot a Bind on Pickup item: the loot window stays up so you can accept it.
4. Loot a green or better: one chime plays, and no loot pop-ups appear on screen.
5. Put an item on the Ignore List from `/os`: Speedy Loot still loots it, and Auto-Opening leaves it sealed in your bags.
6. On a Rogue, hover a locked box: its Lockpicking number is green when you can pick it and red when you can't (white on WoW Forever).
7. On Season of Discovery, check that clams open and the Ignore List shows every item's name and icon.
8. On WoW Forever, fight for a while with Auto-Opening on and a clam in your bags: no errors, and the clam opens once combat ends.

## Everything Else

9. Put a few clams in your bags: they open on their own within a few seconds.
10. Fill your bags to fewer than four free slots: Auto-Opening pauses, and picks up again once you make room.
11. Unlock a locked box, then move your cursor off it: it opens on its own.
12. With Speedy Loot on, loot a corpse: everything lands in your bags and the loot window never shows.
13. Type `/os`, then click Open Sesame Options in the mini-map menu: both open the settings.
14. Try both again in combat: the settings stay shut and chat says why.
