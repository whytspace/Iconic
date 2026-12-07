"""Paths, logging and the icon manifest scan shared by the scripts in scripts/."""

import csv
import functools
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, ".cache")
WAGO_CACHE = os.path.join(CACHE, "wago")
ICON_CACHE = os.path.join(CACHE, "icons")
# Per client, the icons its install can read, written by extract_icons.py.
READABLE_ICONS = os.path.join(CACHE, "readable_icons.json")
# File ID -> hash of the icon's picture, written by build_colors.py.
ICON_PICTURES = os.path.join(CACHE, "icon_pictures.json")
BRANCHES = ("wow", "wowf", "wow_classic_era", "wow_anniversary", "wow_classic")
# The clients whose pickers list icons that have no file name.
UNNAMED_BRANCHES = ("wow", "wowf")

# The Interface\Icons files Blizzard's pickers list by name (checked against in-game exports).
PICKER_NAME = re.compile(r"(inv|ability|spell)_", re.IGNORECASE)


def log(*args):
    print(*args, file=sys.stderr, flush=True)


def manifest_icons(rows):
    """(file ID, file name without .blp) of every Interface\\Icons file in ManifestInterfaceData rows."""
    for row in rows:
        if row["FilePath"].lower().replace("/", "\\").startswith("interface\\icons"):
            yield int(row["ID"]), re.sub(r"\.blp$", "", row["FileName"], flags=re.IGNORECASE)


def _int(value):
    try:
        return int(value)
    except (TypeError, ValueError):
        return 0


# Item class:subclass of housing decor, whose icons are 3D renders the pickers leave out.
HOUSING_DECOR = (20, 0)


def unnamed_icon_ids(tables, named):
    """File IDs of item and spell icons that have no file name in `named` (the pickers list them by ID only),
    leaving out icons only housing decor uses. `tables` maps a table name to its rows."""
    appearance_icon = {_int(r["ID"]): _int(r["DefaultIconFileDataID"]) for r in tables["ItemAppearance"]}
    item_appearance = {}
    for row in sorted(tables["ItemModifiedAppearance"], key=lambda r: _int(r["OrderIndex"]), reverse=True):
        item_appearance[_int(row["ItemID"])] = _int(row["ItemAppearanceID"])
    used = {_int(r["SpellIconFileDataID"]) for r in tables["SpellMisc"]}
    for row in tables["Item"]:
        if (_int(row["ClassID"]), _int(row["SubclassID"])) != HOUSING_DECOR:
            used.add(_int(row["IconFileDataID"]))
            used.add(appearance_icon.get(item_appearance.get(_int(row["ID"])), 0))
    return {i for i in used if i and i not in named}


def picture_twins(ids, names):
    """Twin -> kept file ID for the icons of `ids` whose picture an icon Blizzard's pickers list, or one with a lower
    file ID, shows too. `names` maps file IDs to file names; icons without one are listed by the pickers."""
    if not os.path.exists(ICON_PICTURES):
        sys.exit(f"missing {ICON_PICTURES}; run scripts/build_colors.py first")
    with open(ICON_PICTURES, encoding="utf-8") as handle:
        pictures = {int(k): v for k, v in json.load(handle).items()}

    def listed(file_id):
        name = names.get(file_id, "")
        return not name or PICKER_NAME.match(name)

    twins, kept = {}, {}
    for file_id in sorted(ids, key=lambda i: (not listed(i), i)):
        picture = pictures.get(file_id)
        # Listed icons stay even as duplicates: the pickers show them anyway.
        if listed(file_id) or picture is None or picture not in kept:
            kept.setdefault(picture, file_id)
        else:
            twins[file_id] = kept[picture]
    return twins


def without_duplicates(ids, names):
    """`ids` without their picture twins (picture_twins)."""
    return set(ids) - picture_twins(ids, names).keys()


@functools.lru_cache
def cached_unnamed_icon_ids(branches=BRANCHES):
    """unnamed_icon_ids over the cached wago tables of every branch."""
    named = cached_icon_names(branches)
    ids = set()
    for branch in branches:
        tables = {}
        for table in ("Item", "ItemAppearance", "ItemModifiedAppearance", "SpellMisc"):
            path = os.path.join(WAGO_CACHE, f"{branch}-{table}.csv")
            if not os.path.exists(path):
                sys.exit(f"missing {path}; run scripts/build_data.py first")
            with open(path, encoding="utf-8", newline="") as handle:
                tables[table] = list(csv.DictReader(handle))
        ids |= unnamed_icon_ids(tables, named)
    return ids


def cached_icon_names(branches=BRANCHES, missing_ok=False):
    """File ID -> file name of every Interface\\Icons file in the cached manifests, the first branch's name winning.
    With `missing_ok`, a branch not downloaded yet is skipped."""
    names = {}
    for branch in branches:
        path = os.path.join(WAGO_CACHE, f"{branch}-ManifestInterfaceData.csv")
        if not os.path.exists(path):
            if missing_ok:
                continue
            sys.exit(f"missing {path}; run scripts/build_data.py first")
        with open(path, encoding="utf-8", newline="") as handle:
            for file_id, name in manifest_icons(csv.DictReader(handle)):
                names.setdefault(file_id, name)
    return names
