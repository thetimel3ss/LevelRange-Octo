# Fishing requirements

The World Map shows an area's minimum **effective** fishing skill, including
equipment and lure bonuses. It is not the skill needed to prevent fish from
escaping. Some waters and pools within a zone can have different requirements,
so a single number cannot describe every fishing spot in that zone.

## Sources

- An [OctoWoW developer's 2 August 2026 patch discussion](https://octowow.st/forum/viewtopic.php?t=1257)
  gives 330 for Moonwhisper Coast and Tel'Abim, 205 for Gillijim's Isle and
  Lapidis Isle, and 130 for Grim Reaches, Balor and Northwind. The developer
  identifies these as the minimum skill to catch a fish, not the skill needed
  to stop escapes. This is specific to OctoWoW; it is not a live server query.
- For original zones, [El's Extreme Anglin' historical zone research](https://oatcookies.neocities.org/archives/zone-base-fishing-skill)
  gives minimum skills of 55, 130, 205 and 330 for the zones in the table.
  Waters the source says can be fished below skill 1 are shown as 1, the
  practical minimum trained fishing skill. The source is historical and was
  compiled across Vanilla and The Burning Crusade; its values have not been
  independently verified on OctoWoW. The OctoWoW developer above says the
  server uses Vanilla fishing brackets, but this does not establish every
  original zone's current server value.
- The [Turtle WoW fishing page](https://turtle-wow.fandom.com/wiki/Fishing)
  lists broad suggested skill ranges, not precise minimums for casting. These
  ranges were not converted into exact minimums.

Winterspring's 330 is from the historical source. Azshara and Feralas use
their general-water value of 205; some named waters require 330. Stranglethorn
Vale similarly includes higher-skill waters. Silithus and Burning Steppes have
limited fishing locations. Gilneas, Hyjal and other custom areas without a
specific usable minimum are intentionally omitted, as are Badlands and
Blasted Lands, for which the historical source found no fishable water.

The inspected OctoWoW client/addon APIs expose map and character information,
but no documented function to ask the server for an arbitrary selected zone's
fishing requirement. Client-side data cannot establish server-side fishing
rules. No live fishing tests were performed, and the addon does not claim to
query the server. Revisit these values if OctoWoW publishes updates or in-game
tests establish different requirements.
