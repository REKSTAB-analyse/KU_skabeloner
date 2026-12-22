# Kræver pakken jsonlite. Farverne ligger i ku_farver.json.
.ku_alias <- c("rød" = "roed", "blå" = "blaa", "grøn" = "groen",
               "grå" = "graa", "mørk" = "moerk", "primær" = "primaer")
.ku_alias_til <- function(x) if (x %in% names(.ku_alias)) .ku_alias[[x]] else x
.ku_cache <- new.env()
.ku_url <- paste0("https://raw.githubusercontent.com/REKSTAB-analyse/KU_skabeloner/main/farver/ku_farver.json")

.ku_palet <- function(sti = NULL) {
  # Lokal ku_farver.json bruges, hvis den findes, ellers hentes den fra GitHub
  if (is.null(sti)) {
    sti <- if (file.exists("ku_farver.json")) "ku_farver.json" else .ku_url
  }
  if (is.null(.ku_cache[[sti]])) .ku_cache[[sti]] <- jsonlite::fromJSON(sti)
  .ku_cache[[sti]]
}

# Én navngiven farve fra KU's farver.
# familie: "primaer" (tone: "roed", "graa" eller "sort"), eller en af
#   farvefamilierne "roed", "blaa", "petroleum", "groen", "graa", "hvid_gul".
# tone: "moerk", "mellem" eller "lys" (hvid_gul: "hvid", "champagne", "gul").
ku_farve <- function(familie, tone = "moerk", sti = NULL) {
  familie <- .ku_alias_til(familie)
  tone <- .ku_alias_til(tone)
  palet <- .ku_palet(sti)
  farve <- if (familie == "primaer") palet$primaer[[tone]] else
    palet$familier[[familie]][[tone]]
  if (is.null(farve)) stop("ukendt farve: ", familie, ", ", tone)
  farve
}

# n farver fra KU's webpalette (gradueret fra lys til mørk).
# palette: "roed", "blaa", "teal" eller "groen".
# fra, til: trin på skalaen 1-4 (1 = 100, 4 = 400); 2 springer det næsten
#   hvide trin 100 over. Kan være decimaltal, f.eks. 2.5.
ku_farver <- function(n, palette = "blaa", fra = 2, til = 4,
                      sti = NULL) {
  palette <- .ku_alias_til(palette)
  paletter <- .ku_palet(sti)$gradueret
  paletter <- paletter[!startsWith(names(paletter), "_")]
  if (!palette %in% names(paletter)) {
    stop("palette skal være en af: ", paste(names(paletter), collapse = ", "))
  }
  if (length(n) != 1 || n != round(n) || n < 1) {
    stop("n skal være et helt tal på mindst 1")
  }
  if (fra < 1 || fra > 4 || til < 1 || til > 4) {
    stop("fra og til skal ligge mellem 1 og 4")
  }
  trin <- grDevices::col2rgb(paletter[[palette]])   # 3 x 4 matrix
  pos <- if (n == 1) til else fra + (til - fra) * (0:(n - 1)) / (n - 1)
  vapply(pos, function(p) {
    k <- min(floor(p - 1), 2) + 1      # hvilket af de tre intervaller
    t <- p - 1 - (k - 1)
    rgb <- floor(trin[, k] + (trin[, k + 1] - trin[, k]) * t + 0.5)
    sprintf("#%02X%02X%02X", rgb[1], rgb[2], rgb[3])
  }, character(1))
}