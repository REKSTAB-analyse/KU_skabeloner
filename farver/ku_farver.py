import json
import urllib.request 
from pathlib import Path 

URL = ("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/main/farver/ku_farver.json")

_ALIAS = {"rød": "roed", "blå": "blaa", "grøn": "groen", "grå": "graa",
          "mørk": "moerk", "primær": "primaer"}
_cache = {}

def _palet(sti=None):
    # Lokal ku_farver.json bruges, hvis den findes, ellers hentes den fra GitHub
    if sti is None:
        sti = "ku_farver.json" if Path("ku_farver.json").exists() else URL
    if sti not in _cache:
        if sti.startswith("http"):
            with urllib.request.urlopen(sti) as svar:
                tekst = svar.read().decode("utf-8")
        else:
            tekst = Path(sti).read_text(encoding="utf-8")
        _cache[sti] = json.loads(tekst)
    return _cache[sti]

def ku_farve(familie, tone="moerk", sti=None):
    """Én navngiven farve fra KU's farver.

    familie: "primaer" (tone: "roed", "graa" eller "sort") eller en af 
        farvefamilierne "roed", "blaa", "petroleum", "groen", "graa".
    tone: "moerk", "mellem" eller "lys"    
    """
    familie = _ALIAS.get(familie, familie)
    tone = _ALIAS.get(tone, tone)
    palet = _palet(sti)
    try:
        if familie == "primaer":
            return palet["primaer"][tone]
        return palet["familier"][familie][tone]
    except KeyError:
        raise ValueError(f"ukendt farve: {familie!r}, {tone!r}") from None

def ku_farver(n, palette="blaa", fra=2, til=4, sti=None):
    """n farver fra KU's webpalette (gradueret fra lys til mørk).

    palette: "roed", "blaa", "teal" eller "groen".
    fra, til: trin på skalaen 1-4 (1 = 100, 4 = 400); 2 springer det
        næsten hvide trin 100 over. Kan være decimaltal, f.eks. 2.5.
    """
    palette = _ALIAS.get(palette, palette)
    paletter = {k: v for k, v in _palet(sti)["gradueret"].items()
                if not k.startswith("_")}
    if palette not in paletter:
        raise ValueError(f"palette skal være en af {list(paletter)}")
    if int(n) != n or n < 1:
        raise ValueError("n skal være et helt tal på mindst 1")
    if not (1 <= fra <= 4 and 1 <= til <= 4):
        raise ValueError("fra og til skal ligge mellem 1 og 4")
    trin = [[int(h[i:i + 2], 16) for i in (1, 3, 5)] for h in paletter[palette]]
    n = int(n)
    if n == 1:
        pos = [til]
    else:
        pos = [fra + (til - fra) * i / (n - 1) for i in range(n)]
    farver = []
    for p in pos:
        k = min(int(p - 1), 2) # hvilket af de tre intervaller
        t = p - 1- k
        rgb = [int(a + (b - a) * t + 0.5) for a, b in zip(trin[k], trin[k + 1])]
        farver.append("#{:02X}{:02X}{:02X}".format(*rgb))
    return farver


