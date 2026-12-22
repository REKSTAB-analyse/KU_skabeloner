library(ggplot2)
source(paste0("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/",
              "main/farver/ku_farver.R"))

# Eksempeldata
soejler <- data.frame(
  gruppe = c("A", "B", "C", "D", "E"),
  antal  = c(120, 180, 240, 310, 420)
)
linjer <- data.frame(
  aar    = rep(2020:2025, 2),
  antal  = c(210, 235, 260, 255, 290, 310, 180, 175, 190, 200, 195, 215),
  gruppe = rep(c("Gruppe 1", "Gruppe 2"), each = 6)
)

# 1. Gradient: mørkere farve ved højere værdi
soejler <- soejler[order(soejler$antal), ]
soejler$farve <- ku_farver(nrow(soejler), "blaa")
soejler$gruppe <- factor(soejler$gruppe, levels = soejler$gruppe)

p1 <- ggplot(soejler, aes(gruppe, antal, fill = farve)) +
  geom_col(width = 0.7) +
  scale_fill_identity() +
  labs(title = "Antal pr. gruppe (eksempeldata)", x = NULL, y = "Antal") +
  theme_minimal(base_size = 12) +
  theme(panel.grid.major.x = element_blank(),
        plot.title = element_text(face = "bold"))
ggsave("eksempel_soejler_r.png", p1, width = 6, height = 3.6, dpi = 150,
       bg = "white")

# 2. Navngivne farver: KU-rød og KU-grå
p2 <- ggplot(linjer, aes(aar, antal, colour = gruppe)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  scale_colour_manual(values = c("Gruppe 1" = ku_farve("primaer", "roed"),
                                 "Gruppe 2" = ku_farve("petroleum", "mellem"))) +
  labs(title = "Udvikling over tid (eksempeldata)", x = NULL, y = "Antal",
       colour = NULL) +
  theme_minimal(base_size = 12) +
  theme(plot.title = element_text(colour = ku_farve("primaer", "sort")),
        legend.position = "bottom")
ggsave("eksempel_linjer_r.png", p2, width = 6, height = 3.6, dpi = 150,
       bg = "white")