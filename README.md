# CS:S Deathmatch for the EsportAdria panel

Private copy of [alliedmodders/cssdm](https://github.com/alliedmodders/cssdm) (GPL, see `license.txt`). All credit for the plugin goes to David "BAILOPAN" Anderson, AlliedModders and the other names in `credits.txt`.

Changes here:

- `dm_equipment.sp` reads `addons/sourcemod/configs/cssdm/cssdm.equip.txt` first, where the panel writes its settings. `cfg/cssdm/cssdm.equip.txt` is only read when that file is missing.
- The file has a `Rules` section for the plugin's cvars and the time limit, and a weapon can be written as `"ak47" "yes"`. `Rules` is applied last on every map, so it wins over `cssdm.cfg`, a map's `.cssdm.cfg` and `server.cfg`.
- `dm_basics.sp` turns ammo refill off and on correctly while the server runs.
- `scripts/build-release.sh` builds the release zip from the upstream 2.1.6 release, without the 64-bit and CS:GO files.

A server needs an image that links a plugin's own folder in `cfg/`.
