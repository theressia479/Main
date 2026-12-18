"""Update TTD_Value.ua from the Vaulted Values X value list.

Rule (same as the file header): normal = Duped Value, else Value;
shiny = Shiny Duped Value, else Shiny Value. Ranges use the low end.
Keys, order, rarity and comments in the file are kept; only numbers change.
"""
import json
import re
import sys
import urllib.request

URL = ("https://ttd.vaultedvaluesx.com/api/value-lists/live"
       "?hubId=b38950b8-1946-48ad-82c7-6f9ab07e1219"
       "&listId=f87e010b-1069-4567-b259-f70c9b1cad97&surface=default")
MAX_INT = 2**63 - 1

# File key -> site name, where the site spells the unit differently.
ALIASES = {
    "ThumbUpSpeakerman": "Thumbs Up Speakerman",
    "ThumbUpSpeakerMan": "Thumbs Up Speakerman",
    "CalendarSpeakerman": "Calender Speakerman",
    "DetectiveCameraman": "Detective Camerman",
    "ScarecrowCameraman": "Scarescrow Cameraman",
    "PuppetMasterTVMan": "Puppet Master TV",
    "ScientistTVMan": "Scientist TV",
    "TitanSpeakerman3": "Titan Speakerman 3.0",
    "BossToilet5": "Boss Toilet 5.0",
    "UpgradedCameraSpider": "Upgraded Cameraman Spider",
    "FuturisticTitanTVMan": "Futuristic Tv Titan man",
    "AirplaneToiletUnit": "Airplane Toilet",
    "CamoToiletUnit": "Camo Toilet",
    "FlamethrowerToiletUnit": "Flamethrower Toilet",
    "MafiaToiletUnit": "Mafia Toilet",
    "MutantToiletUnit": "Mutant Toilet",
    "RocketLauncherToiletUnit": "Rocket Launcher Toilet",
    "ScientistToiletUnit": "Scientist Toilet",
    "StriderToiletUnit": "Strider Toilet",
}

ROW = re.compile(r'^(\["([^"]+)"\] = \{)(-?\d+)(,.*)$')


def norm(name):
    return re.sub(r"[^a-z0-9]", "", name.lower())


def parse(v):
    """Number from a site value; None if empty (None, N/A, negative). Raises on garbage."""
    if isinstance(v, dict):
        v = v.get("low")
    if v is None or isinstance(v, bool):
        return None
    if isinstance(v, (int, float)):
        return None if v < 0 else int(v)
    s = str(v).replace(" ", "").replace(",", "").lower()
    if s in ("", "n/a", "na", "-"):
        return None
    s = re.split(r"[-–]", s)[0]  # range: take the low end
    m = re.fullmatch(r"(\d+(?:\.\d+)?)([kmb]?)", s)
    if not m:
        raise ValueError(v)
    return int(round(float(m[1]) * {"": 1, "k": 1e3, "m": 1e6, "b": 1e9}[m[2]]))


def fetch():
    req = urllib.request.Request(URL, headers={
        "x-vvx-live-shape": "shared-variants",
        "User-Agent": "Mozilla/5.0 (TTD_Value updater)",
    })
    with urllib.request.urlopen(req, timeout=60) as r:
        data = json.load(r)
    items = data.get("items")
    # Trust boundary: refuse to touch the file if the response looks wrong.
    if not isinstance(items, list) or len(items) < 100:
        sys.exit(f"Unexpected API response ({type(items).__name__}, {len(items or [])} items); file not changed")
    return items


def build_index(items):
    index, clashes = {}, set()
    for it in items:
        k = norm(it.get("name", ""))
        if k in index:
            clashes.add(k)
        index[k] = {f["id"]: f.get("value") for f in it.get("displayFields", [])}
    for k in clashes:  # two site entries, same name: ambiguous, leave the file alone
        del index[k]
    return index, clashes


def pick(fields, shiny):
    order = ("shinyDuped", "shinyValue") if shiny else ("dupedValue", "value")
    for fid in order:
        v = parse(fields.get(fid))
        if v is not None:
            return v
    return None


def update(text, index):
    out, changed, missing, bad = [], 0, [], []
    for line in text.splitlines(keepends=True):
        body = line.rstrip("\r\n")
        m = ROW.match(body)
        if not m:
            out.append(line)
            continue
        key, old = m[2], int(m[3])
        shiny = key.endswith("-Shiny")
        base = key[:-6] if shiny else key
        fields = index.get(norm(ALIASES.get(base, base)))
        if fields is None:
            missing.append(key)
            out.append(line)
            continue
        try:
            new = pick(fields, shiny)
        except ValueError as e:
            bad.append(f"{key}: {e}")
            new = None
        if new is None or new > MAX_INT or new == old:
            out.append(line)
            continue
        out.append(f"{m[1]}{new}{m[4]}{line[len(body):]}")
        changed += 1
    return "".join(out), changed, missing, bad


def main(path):
    items = fetch()
    index, clashes = build_index(items)
    with open(path, encoding="utf-8", newline="") as f:
        text = f.read()
    new_text, changed, missing, bad = update(text, index)

    file_keys = {norm(ALIASES.get(b, b)) for b in
                 (k[:-6] if k.endswith("-Shiny") else k for k in re.findall(r'^\["([^"]+)"\]', text, re.M))}
    new_on_site = sorted(it["name"] for it in items if norm(it.get("name", "")) not in file_keys)

    print(f"Site items: {len(items)}, values changed: {changed}")
    if clashes:
        print("Skipped (duplicate names on site):", sorted(clashes))
    if bad:
        print("Skipped (unreadable value on site):", bad)
    print(f"File units not on site ({len(missing)}), kept as is")
    if new_on_site:
        print("On site but not in file (add by hand with the in-game unit name):", new_on_site)

    if new_text != text:
        with open(path, "w", encoding="utf-8", newline="") as f:
            f.write(new_text)


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--selftest":
        assert parse("4 000 000 - 5 000 000") == 4000000
        assert parse("550K-650k") == 550000 and parse("1.5M") == 1500000
        assert parse({"low": 7, "high": 9}) == 7 and parse(-2) is None and parse("N/A") is None
        assert pick({"dupedValue": -2, "value": 5}, False) == 5
        assert pick({"shinyDuped": 3, "shinyValue": 9}, True) == 3
        t = '["A"] = {1, "Basic"},\n["A-Shiny"] = {2, "Basic"},\n-- c\n["Z"] = {0, "Rares"},\n'
        out, n, miss, _ = update(t, {"a": {"value": 10, "shinyValue": {"low": 20, "high": 30}}})
        assert out == '["A"] = {10, "Basic"},\n["A-Shiny"] = {20, "Basic"},\n-- c\n["Z"] = {0, "Rares"},\n' and n == 2 and miss == ["Z"]
        print("selftest ok")
    else:
        main(sys.argv[1] if len(sys.argv) > 1 else "TTD_Value.ua")
