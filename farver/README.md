# KU-farver

KU's farver som en JSON-fil og funktioner til R og Python, så figurer kan bruge de officielle farver. 

Farverne stammer fra [KU's designguide](https://www.ku.dk/designguide/farver). 

| Fil | Indhold |
|---|---|
| `ku_farver.json` | Alle farver. Det er her, farverne rettes. |
| `ku_farver.R` | `ku_farve()` og `ku_farver()` til R (kræver `jsonlite`) |
| `ku_farver.py` | `ku_farve()` og `ku_farver()` til Python |

## Tre paletter

- **Primære farver** (`primaer`): KU-rød, KU-grå og KU-sort. Hent dem med `ku_farve("primaer", ...)`.
- **Farvefamilier** (`familier`): Rød, Blå, Petroleum, Grøn, Grå og Hvid/Gul med tre faste toner hver (mørk, mellem, lys). Hent dem med `ku_farve()`.
- **Gradueret** (`gradueret`): Rød, Blå, Teal og Grøn med fire trin (100-400) fra lys til mørk, fra "Farver til nyt webdesign". Brug `ku_farver()` til at få `n` farver i en gradient.

### Primære farver

| Farve | Hex |
|---|---|
| KU-rød | `#901A1E` |
| KU-grå | `#666666` |
| KU-sort | `#1D1D1D` |

### Farvefamilier

| Familie | Mørk | Mellem | Lys |
|---|---|---|---|
| Rød | `#901A1E` | `#C73028` | `#DB3B0A` |
| Blå | `#122947` | `#425570` | `#BAC7D9` |
| Petroleum | `#0A5963` | `#197F8E` | `#B7D7DE` |
| Grøn | `#39641C` | `#4B8325` | `#BECAA8` |
| Grå | `#3D3D3D` | `#666666` | `#E1DFDF` |
| Hvid/Gul | Hvid `#FFFFFF` | Champagne `#FEFAF2` | Gul `#FFBD38` |

### Gradueret (nyt webdesign)

| Palet | 100 | 200 | 300 | 400 |
|---|---|---|---|---|
| Rød | `#F4E9EA` | `#EDCFD4` | `#C73028` | `#A5000C` |
| Blå | `#F0F4F7` | `#AFCDE3` | `#2C6694` | `#103F65` |
| Teal | `#E2EEF1` | `#B7D7DE` | `#2A7481` | `#0E5969` |
| Grøn | `#E9F0ED` | `#B0CABE` | `#446C5A` | `#244C3A` |

## Kom i gang

Læg `ku_farver.json` og R- eller Python-filen i samme mappe som dokumentet. R kræver pakken `jsonlite`. Python bruger kun standardbiblioteket.

### R

```r
source("ku_farver.R")

ku_farve("primaer", "roed")    # "#901A1E" (KU-rød)
ku_farve("primaer", "sort")    # "#1D1D1D" (KU-sort)
ku_farve("petroleum", "lys")   # "#B7D7DE"
ku_farver(5, "teal")           # 5 farver, lys til mørk
```

### Python

```python
from ku_farver import ku_farve, ku_farver

ku_farve("primaer", "roed")    # "#901A1E" (KU-rød)
ku_farve("primaer", "sort")    # "#1D1D1D" (KU-sort)
ku_farve("petroleum", "lys")   # "#B7D7DE"
ku_farver(5, "teal")           # 5 farver, lys til mørk
```

## Funktionerne

### `ku_farve(familie, tone = "moerk")`

Én navngiven farve. `familie` er `"primaer"`, `"roed"`, `"blaa"`, `"petroleum"`, `"groen"`, `"graa"` eller `"hvid_gul"`. For `primaer` er `tone` `"roed"`, `"graa"` eller `"sort"`. For de andre familier er `tone` `"moerk"`, `"mellem"` eller `"lys"`, og for `hvid_gul` er den `"hvid"`, `"champagne"` eller `"gul"`.

### `ku_farver(n, palette = "blaa", fra = 2, til = 4)`

`n` farver fra den graduerede palet (`"roed"`, `"blaa"`, `"teal"` eller `"groen"`), blandet lineært mellem trinene. `fra` og `til` er trin på skalaen 1-4 (1 = 100, 4 = 400) og kan være decimaltal.

- Trin 100 er næsten hvidt og forsvinder på hvid baggrund. Derfor starter funktionen som standard ved trin 2. Sæt `fra = 1` for hele skalaen.
- `ku_farver(1, ...)` giver det mørkeste trin.
- Gradienten er til sekventielle data. KU's designguide tillader ikke at blande temaer, så der findes ingen officiel palet til kategorier med forskellig farve.
- Mellemfarverne er regnet ud, så tilgængelighedskravene i designguiden gælder kun de fire officielle trin. Tjek kontrasten, hvis farverne bruges til tekst.

Navnene kan også skrives med æ, ø og å (`"rød"`, `"blå"`, `"grøn"`, `"grå"`, `"mørk"`, `"primær"`).