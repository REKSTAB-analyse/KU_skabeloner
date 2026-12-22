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
- **Farvefamilier** (`familier`): Rød, Blå, Petroleum, Grøn og Grå med tre faste toner hver (mørk, mellem, lys). Hent dem med `ku_farve()`.
- **Gradueret** (`gradueret`): Rød, Blå, Teal og Grøn med fire trin (100-400) fra lys til mørk, fra "Farver til nyt webdesign". Brug `ku_farver()` til at få `n` farver i en gradient.

### Primære farver

| Farve | Hex |
|---|---|
| KU-rød | $\color{#901A1E}\blacksquare$ `#901A1E` |
| KU-grå | $\color{#666666}\blacksquare$ `#666666` |
| KU-sort | $\color{#1D1D1D}\blacksquare$ `#1D1D1D` |

### Farvefamilier

| Familie | Mørk | Mellem | Lys |
|---|---|---|---|
| Rød | $\color{#901A1E}\blacksquare$ `#901A1E` | $\color{#C73028}\blacksquare$ `#C73028` | $\color{#DB3B0A}\blacksquare$ `#DB3B0A` |
| Blå | $\color{#122947}\blacksquare$ `#122947` | $\color{#425570}\blacksquare$ `#425570` | $\color{#BAC7D9}\blacksquare$ `#BAC7D9` |
| Petroleum | $\color{#0A5963}\blacksquare$ `#0A5963` | $\color{#197F8E}\blacksquare$ `#197F8E` | $\color{#B7D7DE}\blacksquare$ `#B7D7DE` |
| Grøn | $\color{#39641C}\blacksquare$ `#39641C` | $\color{#4B8325}\blacksquare$ `#4B8325` | $\color{#BECAA8}\blacksquare$ `#BECAA8` |
| Grå | $\color{#3D3D3D}\blacksquare$ `#3D3D3D` | $\color{#666666}\blacksquare$ `#666666` | $\color{#E1DFDF}\blacksquare$ `#E1DFDF` |


### Gradueret (nyt webdesign)

| Palet | 100 | 200 | 300 | 400 |
|---|---|---|---|---|
| Rød | $\color{#F4E9EA}\blacksquare$ `#F4E9EA` | $\color{#EDCFD4}\blacksquare$ `#EDCFD4` | $\color{#C73028}\blacksquare$ `#C73028` | $\color{#A5000C}\blacksquare$ `#A5000C` |
| Blå | $\color{#F0F4F7}\blacksquare$ `#F0F4F7` | $\color{#AFCDE3}\blacksquare$ `#AFCDE3` | $\color{#2C6694}\blacksquare$ `#2C6694` | $\color{#103F65}\blacksquare$ `#103F65` |
| Teal | $\color{#E2EEF1}\blacksquare$ `#E2EEF1` | $\color{#B7D7DE}\blacksquare$ `#B7D7DE` | $\color{#2A7481}\blacksquare$ `#2A7481` | $\color{#0E5969}\blacksquare$ `#0E5969` |
| Grøn | $\color{#E9F0ED}\blacksquare$ `#E9F0ED` | $\color{#B0CABE}\blacksquare$ `#B0CABE` | $\color{#446C5A}\blacksquare$ `#446C5A` | $\color{#244C3A}\blacksquare$ `#244C3A` |


## Kom i gang

Der skal ikke downloades noget. Scriptet hentes direkte fra GitHub og henter selv `ku_farver.json`. R kræver pakken `jsonlite`. Python bruger kun standardbiblioteket.

### R

```r
source(paste0("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/main/farver/ku_farver.R"))

ku_farve("primaer", "roed")    # "#901A1E" (KU-rød)
ku_farve("primaer", "sort")    # "#1D1D1D" (KU-sort)
ku_farve("petroleum", "lys")   # "#B7D7DE"
ku_farver(5, "teal")           # 5 farver, lys til mørk
```

### Python

```python
import urllib.request

URL = ("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/main/farver/ku_farver.py")
exec(urllib.request.urlopen(URL).read())

ku_farve("primaer", "roed")    # "#901A1E" (KU-rød)
ku_farve("primaer", "sort")    # "#1D1D1D" (KU-sort)
ku_farve("petroleum", "lys")   # "#B7D7DE"
ku_farver(5, "teal")           # 5 farver, lys til mørk
```

### Fast version eller lokal kopi

- `main` i adressen er den officielle version. Skift til `dev` for at teste ændringer.
- Ligger `ku_farver.json` i den mappe, koden køres fra, bruges den lokale fil i stedet for GitHub-versionen.
- Vil man hellere have en lokal kopi, lægges `ku_farver.json` og R- eller Python-filen i samme mappe som dokumentet. Brug så `source("ku_farver.R")` eller `from ku_farver import ku_farve, ku_farver`.
- GitHub cacher filer i op til fem minutter efter en ændring.

## Eksempler

Eksemplerne ligger i mappen [`eksempler`](eksempler/) og henter funktionerne direkte fra GitHub. Kør dem fra mappen `eksempler`. De gemmer billederne i den mappe, de køres fra.

### Gradient: mørkere farve ved højere værdi

`ku_farver(n, "blaa")` giver `n` farver fra lys til mørk. Søjlerne er sorteret, så den højeste er mørkest.

| R (ggplot2) | Python (matplotlib) |
|---|---|
| ![Søjlediagram i R](eksempler/eksempel_soejler_r.png) | ![Søjlediagram i Python](eksempler/eksempel_soejler_py.png) |

### Navngivne farver: KU-rød og KU-grå

`ku_farve("primaer", "roed")` og `ku_farve("primaer", "graa")` giver de to primære farver.

| R (ggplot2) | Python (matplotlib) |
|---|---|
| ![Linjediagram i R](eksempler/eksempel_linjer_r.png) | ![Linjediagram i Python](eksempler/eksempel_linjer_py.png) |

Hele koden findes i [`eksempler.R`](eksempler/eksempler.R) og [`eksempler.py`](eksempler/eksempler.py).

## Funktionerne

### `ku_farve(familie, tone = "moerk")`

Én navngiven farve. `familie` er `"primaer"`, `"roed"`, `"blaa"`, `"petroleum"`, `"groen"` eller `"graa"`. For `primaer` er `tone` `"roed"`, `"graa"` eller `"sort"`. For de andre familier er `tone` `"moerk"`, `"mellem"` eller `"lys"`.

### `ku_farver(n, palette = "blaa", fra = 2, til = 4)`

`n` farver fra den graduerede palet (`"roed"`, `"blaa"`, `"teal"` eller `"groen"`), blandet lineært mellem trinene. `fra` og `til` er trin på skalaen 1-4 (1 = 100, 4 = 400) og kan være decimaltal.

- Trin 100 er næsten hvidt og forsvinder på hvid baggrund. Derfor starter funktionen som standard ved trin 2. Sæt `fra = 1` for hele skalaen.
- `ku_farver(1, ...)` giver det mørkeste trin.
- Gradienten er til sekventielle data. KU's designguide tillader ikke at blande temaer, så der findes ingen officiel palet til kategorier med forskellig farve.
- Mellemfarverne er regnet ud, så tilgængelighedskravene i designguiden gælder kun de fire officielle trin. Tjek kontrasten, hvis farverne bruges til tekst.

Navnene kan også skrives med æ, ø og å (`"rød"`, `"blå"`, `"grøn"`, `"grå"`, `"mørk"`, `"primær"`).

## Ret farverne

Farverne rettes kun i `ku_farver.json`. R og Python bruger så de nye farver med det samme.

- Filen skal være gyldig JSON. Der må ikke stå komma efter det sidste element i en blok, og alle navne skal stå i dobbelte citationstegn.
- Nøgler, der starter med `_` (f.eks. `_kilde`), er noter og bliver sprunget over.
- Ret i `dev`, test med `dev` i adressen, og merge derefter til `main`.
- Brugerne henter fra `main`. GitHub cacher i op til fem minutter.