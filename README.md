# KU_skabeloner

Skabeloner, der matcher KU's formater: LaTeX-skabeloner til Quarto og en PowerPoint-skabelon. De bruges i REKSTAB Analyse til sagsnotater, rapporter og præsentationer.

| Skabelon | Fil | Bruges til |
|---|---|---|
| Sagsnotat | `ku_skabelon.tex` | Sagsnotater, indstillinger, notater |
| Rapport | `ku_rapportskabelon.tex` | Rapporter med forside og indhold |
| Præsentation | `ku_skabelon.pptx` | PowerPoint-filer lavet med Python |

'KU_logo.png' (KU-seglet) bruges af begge LaTeX-skabeloner.


Mappen [`farver`](farver/) indeholder KU's officielle farver som JSON og funktioner til R og Python, så figurer kan bruge farverne.

## Krav 

- Quarto med LuaLaTeX (f.eks. via TinyTex)
- Skrifttyperne Times New Roman, Arial og Open Sans skal være installerede (Open Sans bruges til figurtitler og figurnoter)
- Enten R eller Python til at hente skabelonen - man behøver kun den ene. 

## Kom i gang

Opret en tom '.qmd'-fil i en mappe. Skabelonen og logoet hentes automatisk fra GitHub, første gang dokumentet renderes. 

### Sagsnotat

```yaml
---
titel: "Titel på notatet"
sagsbehandler: "Fornavn Efternavn"
email: "xxx@xxx.ku.dk"
koncern: "Stab"
enhed: "Enhed"
telefon: 12 34 56 78        # valgfri
modtager: "Modtager"        # valgfri
dokumenttype: "SAGSNOTAT"   # valgfri
format: 
    pdf:
        template: "ku_skabelon.tex"
        latex_engine: lualatex
        highlight-style: none
        fig-cap-location: top
execute:
  echo: false
  warning: false
  message: false
crossref:
  sec-prefix: "afsnit"
  fig-prefix: "figur"
  fig-title: "Figur"
lang: da
---
```
Sæt `SKABELON = "ku_skabelon.tex"` i hentechunket (se nedenfor).


### Rapport
```yaml
---
title: "Rapportens titel"   # OBS: title, ikke titel
undertitel: "Undertitel"    # valgfri
dato: "Oktober 2026"        # valgfri, ellers dagens dato
afsender: ""                # valgfri, standard kan ændres i skabelonen
forsidebillede: ""          # valgfri .png
format: 
    pdf:
        template: "ku_rapportskabelon.tex"
        latex_engine: lualatex
        toc: true
        highlight-style: none
        fig-cap-location: top
        number-sections: false  # true for at tilføje sektionsnumre
        number-depth: 3         # valgfri
execute:
  echo: false
  warning: false
  message: false
crossref:
  sec-prefix: "afsnit"
  fig-prefix: "figur"
  fig-title: "Figur"
lang: da
---
```

Sæt `SKABELON = "ku_rapportskabelon.tex"` i hentechunket (se nedenfor).

- '#', '##' og '###' giver overskrift 1, 2 og 3. Alle kommer med i indholdet.
- Overskrifterne er som standard ikke nummererede, jf. Word-skabelonen. Sæt `number-sections: true` for at få sektionsnumre. `number-depth` angiver, hvor dybt der nummereres (standard 3).
- Er `number-sections: false` eller `number-depth: 0`, tilføjes der ikke sektionsnumre.
- Enkelte overskrifter kan fravælges med `{.unnumbered}`, f.eks. `## Resumé {.unnumbered}`.
- '####' findes ikke i Word-skabelonen og har derfor ikke et særligt format.

### Præsentation

`ku_skabelon.pptx` bruges af Python-scripts, der laver PowerPoint med
`python-pptx`, f.eks. [Survey_bot](https://github.com/REKSTAB-analyse/Survey_bot).
Brug Python-hentechunket nedenfor i selve scriptet (ikke i en '.qmd') med
`SKABELON = "ku_skabelon.pptx"`. Skabelonen gemmes i mappen angivet i
`QUARTO_DOCUMENT_PATH`, ellers i den mappe, scriptet køres fra. Så kan stien
bruges til `Presentation(...)`:

```python
sti = os.path.join(skabelon_mappe, SKABELON)
```

### Figurer

Figurtitlen ("Figur 1: ...") står over figuren, og figurnoten står under figuren uden nummer. Det kræver `fig-cap-location: top` i YAML (se ovenfor).

Figur fra en billedfil:

````markdown
Tekst før figuren.

![Figurtitel](sti/til/figur.png){#fig-navn}

\figurnote{Tekst til figurnoten.}

Tekst efter figuren.
````

Figur fra en kodechunk:

````markdown
```{r}
#| label: fig-navn
#| fig-cap: "Figurtitel"
plot(...)
```

\figurnote{Tekst til figurnoten.}
````

- Figuren skal stå alene i sit afsnit, med en tom linje før og efter. Står `\figurnote` lige efter billedet uden tom linje, forsvinder figurtitlen.
- `\figurnote{...}` er valgfri. Uden den vises kun figurtitlen.
- Figurtitlen er fed Open Sans, og figurnoten er kursiv Open Sans.
- Skriv procenttegn som `\%` i figurnoten, ellers fejler renderingen.
- Figurer bliver stående, hvor de er skrevet, og store billeder skaleres ned, så de passer til siden.


### Henvisninger

`crossref` i YAML bestemmer ordene, når man henviser til figurer og afsnit:

- `fig-prefix`: ordet i brødteksten. `@fig-navn` giver "figur 1".
- `fig-title`: ordet foran figurtitlen, f.eks. "Figur 1: ...".
- `sec-prefix`: `@sec-navn` giver "afsnit" for en overskrift med `{#sec-navn}`.

Afsnitshenvisninger får kun et nummer, hvis overskrifterne er nummererede. Det kræver `number-sections: true` i rapportens YAML. I sagsnotatet og i rapporter uden nummerering bliver der kun skrevet "afsnit".


## Hentechunket

Øverst i '.qmd'-filen lige efter YAML. Vælg den version, der passer til dit kodesprog. `SKABELON` er `"ku_skabelon.tex"` (sagsnotat), `"ku_rapportskabelon.tex"` (rapport) eller `"ku_skabelon.pptx"` (PowerPoint).

### R
````
```{r}
#| label: hent skabelon
#| include: false
#| echo: false

SKABELON <- "ku_rapportskabelon.tex"
BRANCH   <- "main"  # <- skift kun denne linje, f.eks. til "dev", hvis I tester
OPDATER  <- FALSE   # <- TRUE: overskriv lokale kopier med seneste fra GitHub
base_url <- paste0(
  "https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/", BRANCH
)
source(paste0(base_url, "/hent_skabelon.R"))
```
````

### Python 
````
```{python}
#| label: hent skabelon
#| include: false
#| echo: false

import urllib.request

SKABELON = "ku_rapportskabelon.tex"
BRANCH = "main"  # <- skift kun denne linje, f.eks. til "dev", hvis I tester
OPDATER = False  # <- True: overskriv lokale kopier med seneste fra GitHub
base_url = f"https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/{BRANCH}"
exec(urllib.request.urlopen(f"{base_url}/hent_skabelon.py").read())
```
````

### Sådan virker det
- Findes skabelonen allerede i mappen med '.qmd'-filen (eller scriptet), bruges den lokale version. Logoet hentes kun til de to '.tex'-skabeloner.
- Sæt `OPDATER = True` (Python) eller `OPDATER <- TRUE` (R) i hentechunket for at overskrive de lokale filer med den nyeste version fra GitHub. Sæt den tilbage til `False`/`FALSE` bagefter.
- GitHub cacher filer i op til fem minutter efter ændring.

## Vedligeholdelse

1. Ret i branchen 'dev' og test med `BRANCH = "dev"` i hentechunket.
2. Når rettelserne virker, merges 'dev' til 'main'.
3. Brugerne henter fra 'main'.
