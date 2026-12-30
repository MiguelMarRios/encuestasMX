#' Crear una bitácora de análisis
#'
#' Copia una plantilla de Quarto con las secciones que hacen reproducible un
#' análisis con encuestas: pregunta, fuente, decisiones de limpieza, diseño,
#' estimaciones, ficha metodológica y versiones de los paquetes.
#'
#' @param archivo Ruta del `.qmd` que se va a crear.
#' @param encuesta,edicion,tabla Opcionales: llenan la lectura de datos.
#' @param titulo,autor Opcionales: llenan el encabezado.
#' @return La ruta, de forma invisible.
#' @examples
#' f <- tempfile(fileext = ".qmd")
#' crear_bitacora(f, "enoe", 2025, "sdem", titulo = "Desocupación por estado")
#' @export
crear_bitacora <- function(archivo, encuesta = "ENCUESTA", edicion = "EDICION", tabla = "TABLA",
                           titulo = "An\u00e1lisis", autor = "") {
  if (file.exists(archivo)) cli::cli_abort("Ya existe {.file {archivo}}; no lo sobrescribo.")
  x <- readLines(system.file("plantillas", "analisis.qmd", package = "encuestasMX"), encoding = "UTF-8")
  x <- gsub("TITULO", titulo, x, fixed = TRUE)
  x <- gsub("AUTOR", autor, x, fixed = TRUE)
  x <- gsub('"ENCUESTA", EDICION, "TABLA"', sprintf('"%s", %s, "%s"', encuesta, edicion, tabla), x, fixed = TRUE)
  writeLines(x, archivo, useBytes = TRUE)
  cli::cli_inform(c("v" = "Cre\u00e9 {.file {archivo}}.", "i" = "Llena cada secci\u00f3n y renderiza con Quarto."))
  invisible(archivo)
}

#' Ficha metodológica de un diseño
#'
#' Resume, en una tabla lista para un anexo, la fuente y el diseño muestral
#' de un análisis: encuesta, edición, tabla, registros, UPM, estratos,
#' factor, criterio de precisión, fecha y versiones de los paquetes.
#'
#' @param diseno Un diseño de [disenar()].
#' @param confianza Nivel de confianza que usaste.
#' @return Un data frame de dos columnas, `concepto` y `valor`.
#' @examples
#' x <- data.frame(upm = rep(1:10, each = 3), est_dis = rep(1:2, each = 15),
#'                 factor = 10, ing_cor = 1:30)
#' d <- disenar(marcar_encuesta(x, "enigh", 2024, "concentrado"), mensajes = FALSE)
#' ficha_metodologica(d)
#' @export
ficha_metodologica <- function(diseno, confianza = 0.90) {
  if (!inherits(diseno, "survey.design")) cli::cli_abort("{.arg diseno} debe venir de {.fn disenar}.")
  a <- attr(diseno, "encuestasMX")
  reg <- registro_de(a)
  v <- diseno$variables
  version <- function(p) if (requireNamespace(p, quietly = TRUE)) as.character(utils::packageVersion(p)) else "no instalado"
  data.frame(
    concepto = c("Fuente", "Tabla", "Unidad de an\u00e1lisis", "Registros en el an\u00e1lisis", "Poblaci\u00f3n representada",
                 "Unidades primarias de muestreo", "Estratos", "Factor de expansi\u00f3n", "Niveles de representatividad",
                 "Comparabilidad", "Varianza", "Nivel de confianza", "Criterio de precisi\u00f3n", "Fecha",
                 "Versiones"),
    valor = c(paste("INEGI,", etiqueta_encuesta(a)), a$tabla, reg$unidad, num(nrow(v)), num(round(sum(stats::weights(diseno)))),
              num(length(unique(v$.upm))), num(length(unique(v$.estrato))), reg$factor, reg$niveles, reg$serie,
              "Linealizaci\u00f3n de Taylor con conglomerados y estratos; estratos con una sola UPM centrados en la media",
              paste0(round(100 * confianza), " %"),
              "CV < 15 % alta; 15 a 30 % moderada; > 30 % baja",
              format(Sys.Date()),
              paste0("R ", getRversion(), ", encuestasMX ", version("encuestasMX"), ", survey ", version("survey"),
                     ", importinegi ", version("importinegi")))
  )
}
