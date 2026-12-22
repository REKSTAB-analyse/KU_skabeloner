import urllib.request
import matplotlib.pyplot as plt

URL = ("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/main/farver/ku_farver.py")
exec(urllib.request.urlopen(URL).read())   # giver ku_farve() og ku_farver()

# Eksempeldata
soejler = {"A": 120, "B": 180, "C": 240, "D": 310, "E": 420}
aar = list(range(2020, 2026))
linjer = {
    "Gruppe 1": [210, 235, 260, 255, 290, 310],
    "Gruppe 2": [180, 175, 190, 200, 195, 215]
    }

# 1. Gradient: mørkere farve ved højere værdi
grupper = sorted(soejler, key=soejler.get)
fig, ax = plt.subplots(figsize=(6, 3.6))
ax.bar(grupper, [soejler[g] for g in grupper],
       color=ku_farver(len(grupper), "blaa"), width=0.7)
ax.set_title("Antal pr. gruppe (eksempeldata)")
ax.set_ylabel("Antal")
fig.tight_layout()
fig.savefig("eksempel_soejler_py.png", dpi=500)

# 2. Navngivne farver: KU-rød og KU-grå
fig, ax = plt.subplots(figsize=(6, 3.6))
for navn, farve in [("Gruppe 1", ku_farve("primaer", "roed")),
                    ("Gruppe 2", ku_farve("petroleum", "mellem"))]:
    ax.plot(aar, linjer[navn], color=farve, marker="o", linewidth=2.4, label=navn)
ax.set_title("Udvikling over tid (eksempeldata)",
             color=ku_farve("primaer", "sort"))
ax.set_ylabel("Antal")
ax.legend(loc="lower center", bbox_to_anchor=(0.5, -0.3), ncol=2, frameon=False)
fig.tight_layout()
fig.savefig("eksempel_linjer_py.png", dpi=500)


