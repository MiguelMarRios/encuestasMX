# Genera data/margenes_poblacion.rda: la población de 18 años o más de cada estado por sexo,
# grupo de edad, escolaridad y tamaño de localidad, estimada con la Encuesta Intercensal
# 2025 del INEGI. Sirve como objetivo para calibrar encuestas con calibrar().
#
# Uso, desde la raíz del paquete:
#   Rscript data-raw/margenes.R /ruta/a/carpeta_con_eic2025_micro_XX_csv.zip
suppressPackageStartupMessages(library(data.table))
D <- commandArgs(TRUE)[1]
n <- function(x) suppressWarnings(as.numeric(x))
edades <- c("18 a 29", "30 a 44", "45 a 59", "60 y m\u00e1s")
escol <- c("B\u00e1sica o menos", "Media superior", "Superior")
tamanos <- c("Menos de 2,500", "2,500 a 14,999", "15,000 a 99,999", "100,000 y m\u00e1s")

reparte <- function(cat, w) {
  # Los casos sin dato (NA) se reparten en proporción a los que s\u00ed lo tienen
  t <- tapply(w, cat, sum); t[is.na(t)] <- 0
  t / sum(t) * sum(w)
}

filas <- lapply(sprintf("%02d", 1:32), function(e) {
  z <- file.path(D, sprintf("eic2025_micro_%s_csv.zip", e))
  f <- grep("^personas.*\\.csv$", utils::unzip(z, list = TRUE)$Name, value = TRUE, ignore.case = TRUE)
  p <- fread(cmd = sprintf("unzip -p '%s' '%s'", z, f), select = c("FACTOR", "SEXO", "EDAD", "NIVACAD", "TAMLOC"),
             colClasses = "character")
  p[, `:=`(w = n(FACTOR), edad = n(EDAD))]
  p <- p[!is.na(edad) & edad >= 18 & edad < 999]
  sexo <- factor(ifelse(n(p$SEXO) == 3, "Mujer", "Hombre"), levels = c("Mujer", "Hombre"))
  edad <- factor(as.character(cut(p$edad, c(17, 29, 44, 59, Inf), labels = edades)), levels = edades)
  na <- n(p$NIVACAD)
  esc <- factor(ifelse(na %in% c(0:3, 6), escol[1], ifelse(na %in% c(4, 5, 7, 8, 9), escol[2], ifelse(na %in% 10:14, escol[3], NA))), levels = escol)
  tl <- n(p$TAMLOC)
  tam <- factor(ifelse(tl == 1, tamanos[1], ifelse(tl == 2, tamanos[2], ifelse(tl %in% 3:4, tamanos[3], ifelse(tl == 5, tamanos[4], NA)))), levels = tamanos)
  arma <- function(var, x) { t <- reparte(x, p$w); data.table(cve_ent = e, variable = var, categoria = names(t), total = as.numeric(t)) }
  rbind(arma("sexo", sexo), arma("edad", edad), arma("escolaridad", esc), arma("tamano_localidad", tam))
})
m <- rbindlist(filas)
m[, total := round(total)]
m[, total := { t <- total; obj <- sum(m$total[m$cve_ent == cve_ent[1] & m$variable == "sexo"]); t[which.max(t)] <- t[which.max(t)] + obj - sum(t); t },
  by = .(cve_ent, variable)]
margenes_poblacion <- as.data.frame(m)
margenes_poblacion$nombre_estado <- territorioMX::as_nombre_estado(margenes_poblacion$cve_ent)
margenes_poblacion <- margenes_poblacion[, c("cve_ent", "nombre_estado", "variable", "categoria", "total")]
chk <- aggregate(total ~ cve_ent + variable, margenes_poblacion, sum)
stopifnot(all(tapply(chk$total, chk$cve_ent, function(v) diff(range(v))) == 0), nrow(margenes_poblacion) == 32 * 13)
save(margenes_poblacion, file = "data/margenes_poblacion.rda", compress = "xz")
message("Adultos en viviendas particulares: ", format(sum(margenes_poblacion$total[margenes_poblacion$variable == "sexo"]), big.mark = ","))
