# 🗺️ LevelRange — OctoWoW

A lightweight World Map enhancement for **World of Warcraft 1.12**, adapted and maintained for **OctoWoW**.

LevelRange shows **zone level ranges, faction status, dungeons, raids, and minimum skill for Fishing, Survival, Mining and Herbalism** on the World Map.

> This fork includes support for OctoWoW zones, dungeons and raids while preserving the original LevelRange experience.

## 📦 Installation

1. Download the addon.
2. Make sure the addon folder is named `LevelRange-Octo`.
3. Copy it to:

   `World of Warcraft\Interface\AddOns\LevelRange-Octo`

4. Restart the game.
5. Make sure **LevelRange** is enabled in the AddOns menu.

Open the World Map and move your cursor over a zone to display its LevelRange information.

## ✨ Features

- Displays recommended **zone level ranges** on the World Map.
- Shows whether a zone is:
  - Alliance
  - Horde
  - Contested
- Displays available **dungeons** and their recommended level ranges.
- Displays available **raids**.
- Shows minimum effective **Fishing skill requirements** where available.
  Fishing spots within a zone can have different requirements.
- Shows the minimum **Survival skill for woodcutting**. Where a
  zone has several tree types, the tooltip shows the lowest skill needed to
  cut at least one type.
- Shows the minimum **Mining** and **Herbalism** skill line per zone when enough locations are recorded.
- Open the in-game options with `/lr` and close them with **Esc** or **Close**.
- Individual toggles for:
  - Level ranges
  - Dungeons
  - Raids
  - PvP diplomacy
  - Fishing requirements
  - Survival requirements
  - Mining requirements
  - Herbalism requirements
- Support for original Vanilla zones and instances.
- Additional OctoWoW zones, dungeons and raids.
- FlightMap-compatible tooltip positioning.
- Lightweight and designed specifically for the World Map.

### Mining and Herbalism

The tooltip shows the lowest skill required by a resource that has at least **8 distinct locations** and accounts for at least **5% of the recorded locations for its profession in that zone**. A profession line is omitted when no resource meets both thresholds. Both lines are enabled by default and can be toggled independently in `/lr`. Preferences are saved per character.

## 🐙 OctoWoW support

The addon includes additional content for the OctoWoW environment, including zones such as:

- Thalassian Highlands
- Blackstone Island
- Gilneas
- Gillijim's Isle
- Lapidis Isle
- Tel'Abim
- Scarlet Enclave
- Hyjal
- Grim Reaches
- Northwind
- Balor
- Moonwhisper Coast

It also includes custom OctoWoW dungeons and raids such as:

- The Crescent Grove
- Gilneas City
- Hateforge Quarry
- Karazhan Crypt
- Stormwind Vault
- Caverns of Time: The Black Morass
- Stormwrought Ruins
- Dragonmaw Retreat
- Windhorn Canyon
- Frostmane Hollow
- Emerald Sanctum
- Lower Karazhan Halls
- Tower of Karazhan
- Timbermaw Hold

## ⚙️ Commands

| Command | Description |
|---|---|
| `/lr` | Open the LevelRange options window |
| `/levelrange` | Long version of `/lr` |
| `/lr toggle` | Toggle the LevelRange tooltip |
| `/lr instances` | Toggle dungeon information |
| `/lr fishing` | Toggle fishing skill requirements |
| `/lr survival` | Toggle the minimum Survival skill for woodcutting |

## 🌍 Localization

LevelRange includes localization support for:

- English
- French
- German
- Spanish
- Portuguese
- Chinese

## 🔧 Compatibility

- World of Warcraft 1.12
- Interface version `11200`
- OctoWoW
- FlightMap-compatible

## 📜 Version

Current version:

**2.5.0**

### 2.5.0

- Added minimum Mining and Herbalism skill lines with a location-count filter and independent `/lr` checkboxes.
- Added **Esc** support for closing the options window.

### 2.4.0

- Added minimum Survival skill for woodcutting in 50 zones, with a checkbox in `/lr` and the `/lr survival` toggle.
- Clarified the minimum Fishing requirement label and localized the new raid names.
- Added `Tower of Karazhan` to Deadwind Pass and `Blackwing Lair` to Burning Steppes. Timbermaw Hold now appears in both Azshara and Moonwhisper Coast.
- Removed the optional `myAddOns` integration.
- Includes [EduanGaming's Fishing data and Spanish Moonwhisper Coast fix](https://octowow.st/git/Dusk/LevelRange-Octo/pulls/1).

### 2.3.1

- Fixed the `/lr` options window.
- Removed the requirement for the `myAddOns` addon.

### 2.3.0

- Added Moonwhisper Coast.
- Added Windhorn Canyon.
- Added Frostmane Hollow.
- Added Timbermaw Hold.

The complete historical changelog remains available in [`Readme.txt`](Readme.txt).

## 📜 Project identity & licensing

LevelRange-Octo is an independent community-maintained fork with this known
GitHub ancestry:

- [Tenyar97/LevelRange-Turtle](https://github.com/Tenyar97/LevelRange-Turtle)
- [Spartelfant/LevelRange-Turtle](https://github.com/Spartelfant/LevelRange-Turtle)
- this maintained fork

The original LevelRange source by **Philip Hughes (Bull3t)** contains an
explicit license granting unlimited permission to use, reproduce and copy the
work, subject to accepting responsibility and liability for damage arising
from use.

Compatibility with **World of Warcraft**, **Turtle WoW**, **OctoWoW** or
**FlightMap** does not imply affiliation, endorsement or sponsorship.

For details, see:

- [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
- [PROJECT_IDENTITY.md](PROJECT_IDENTITY.md)
- [Docs/CODE_PROVENANCE.md](Docs/CODE_PROVENANCE.md)
- [LICENSES/](LICENSES/)

## 🙏 Credits

Original **LevelRange** addon by **Bull3t**.

Additional development and maintenance by:

- Tenyar97
- rado-boy
- blehz
- rafacc87
- Diginfotek
- Spartelfant
- EduanGaming
- Timeless

OctoWoW adaptation and maintenance by **Dusk-92**.

Thanks to **Dhask** for allowing the use of FlightMap-related compatibility work.
