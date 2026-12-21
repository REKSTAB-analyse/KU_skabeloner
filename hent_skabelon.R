mappe <- Sys.getenv("QUARTO_DOCUMENT_PATH", unset = getwd())
skabelon <- get0("SKABELON", ifnotfound = "ku_skabelon.tex")
opdater <- isTRUE(get0("OPDATER"))

filer <- skabelon
if (endsWith(skabelon, ".tex")) filer <- c(skabelon, "KU_logo.png")

for (navn in filer) {
  dest <- file.path(mappe, navn)
  if (file.exists(dest) && !opdater) {
    message("Bruger lokal kopi af ", navn)
  } else {
    tmp <- tempfile()
    download.file(paste0(base_url, "/", navn), tmp, quiet = TRUE, mode = "wb")
    file.copy(tmp, dest, overwrite = TRUE)
    message(navn, " hentet fra GitHub")
    }
  }
