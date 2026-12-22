# WildAttune

> **[Download WildAttune 16001-53 - Latest Stable](https://github.com/uncle-bone/WildAttune/releases/download/v16001-53/WildAttune-16001-53.zip)** ([release notes](https://github.com/uncle-bone/WildAttune/releases/tag/v16001-53))

**Latest stable release: WildAttune 16001-53 for World of Warcraft Forever (interface 16001).** The package contains one install folder, `WildAttune`.

WildAttune is an attunement and dungeon quest tracker for WoW Forever, based on Attune 16001-52 by Cixi Delmont (Antoine Desmarets). It tracks raid attunements, keys, dungeon quests, class quests and the Tier 0.5 dungeon set upgrade chain. It has its own saved settings and reads your Attune settings and progress once on the first login.

Original Attune code, data and art are (c) 2019-2026 Antoine Desmarets (Cixi Delmont / Gaya Greyhoof). See `WildAttune/NOTICE.txt`.

## Downloads

Install the `WildAttune` folder from the ZIP into your `Interface/AddOns` folder. Do not install the ZIP file itself.

- [WildAttune 16001-53](https://github.com/uncle-bone/WildAttune/releases/download/v16001-53/WildAttune-16001-53.zip)

If you used Attune before, WildAttune copies your settings and progress once on the first login when Attune is installed. WildAttune then uses `WildAttune_DB`. You can remove Attune after the import. If Attune is not installed, copy `WTF/Account/<Account>/SavedVariables/Attune.lua` to `WildAttune.lua` in the same folder. For the last viewed attunement and tree expand state, also copy `WTF/Account/<Account>/<Realm>/<Character>/SavedVariables/Attune.lua` to `WildAttune.lua` in that character folder.

## What's new in 16001-53

First WildAttune build, based on Attune 16001-52.

- The addon is now **WildAttune**. It has its own saved settings (`WildAttune_DB`, `WildAttuneLastViewed`, `WildAttuneTreeExpandStatus`), chat prefixes, frames and minimap button.
- One-time import of Attune settings, progress, last viewed attunement and tree expand state on the first login. `/wildattune importattune` copies them again and asks for a reload (`/reload`).
- Added a new WildAttune icon to the addon list.
- `/wildattune` opens the main window. `/wattune` and `/attune` also work.
- Attunement and quest data are the same as Attune 16001-52.

## Commands

- `/wildattune` - open or close the main window (also `/wattune`, `/attune`)
- `/wildattune help` - show help in chat
- `/wildattune survey` - run an attunement survey for players who have the addon
- `/wildattune sync` - sync data with your target
- `/wildattune importattune` - copy Attune settings again, then reload (`/reload`)

## Notes

- Lua 5.1 syntax checks passed for every addon file.
- Live in-game behavior was not tested.
- The upload button still points to the Attune upload page on warcraftratings.com.
