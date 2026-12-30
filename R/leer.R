url_envipe <- function(edicion)
  sprintf("https://www.inegi.org.mx/contenidos/programas/envipe/%d/microdatos/bd_envipe_%d_csv.zip", edicion, edicion)

carpeta_cache <- function() {
  d <- getOption("encuestasMX.carpeta", tools::R_user_dir("encuestasMX", "cache"))
  dir.create(d, recursive = TRUE, showWarnings = FALSE)
  d
}

#' Leer una encuesta del INEGI
#'
#' Descarga (o toma de tu disco) una tabla de microdatos y la deja lista para
#' [disenar()]: nombres de columna en minúsculas y la identificación de la
#' encuesta guardada en la tabla, para que las demás funciones sepan qué
#' diseño muestral usar. La ENIGH, la ENOE y la Intercensal se descargan con
#' el paquete importinegi; las demás, directamente del sitio del INEGI.
#'
#' @param encuesta Clave de la encuesta: `"enigh"`, `"enoe"`, `"ensu"`,
#'   `"endutih"`, `"endireh"`, `"envipe"`... [resumen_encuestas()] da la lista,
#'   con su tema y sus ediciones. `"ensanut"` usa el paquete ensanutMX.
#' @param edicion Año de la edición. En la ENVIPE es el año del
#'   levantamiento (la ENVIPE 2026 mide los delitos de 2025).
#' @param tabla Tabla de microdatos; ver [encuestas_disponibles()].
#' @param trimestre Para la ENOE y la ENSU: 1, 2, 3 o 4.
#' @param estado Para la Intercensal: estados a descargar (por omisión,
#'   todo el país, unos 730 MB).
#' @param archivo Opcional: ruta a un zip o csv del INEGI que ya tengas. Así
#'   no se descarga nada.
#' @param codificar Si es `TRUE`, entrega la tabla ya codificada con [codificar()];
#'   por omisión entrega los datos crudos, que son los que usan
#'   [calcular_indicador()] y [armonizar()].
#' @param mensajes Si es `TRUE`, narra lo que hizo.
#' @return Un data frame con la tabla y el atributo `"encuestasMX"`.
#' @examplesIf interactive()
#' hogares <- leer_encuesta("enigh", 2024, "concentrado")
#' personas <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
#' @export
leer_encuesta <- function(encuesta, edicion, tabla, trimestre = NULL, estado = NULL, archivo = NULL, codificar = FALSE, mensajes = TRUE) {
  encuesta <- tolower(encuesta); tabla <- tolower(tabla)
  if (encuesta %in% c("enoe", "ensu") && is.null(trimestre)) cli::cli_abort("Para la {toupper(encuesta)} indica el {.arg trimestre} (1 a 4).")
  reg <- buscar_registro(encuesta, edicion, tabla, trimestre)
  d <- if (reg$lectura == "abiertos") leer_abiertos(reg, trimestre, archivo)
       else if (!is.null(archivo)) leer_archivo(archivo, tabla)
       else switch(reg$lectura,
         importinegi = leer_importinegi(encuesta, edicion, tabla, trimestre, estado),
         inegi = leer_inegi(encuesta, edicion, tabla),
         ensanutMX = return(leer_con_ensanutMX(edicion, tabla, codificar, mensajes)))
  d <- as.data.frame(d)
  names(d) <- tolower(names(d))
  revisar_diseno(d, reg)
  attr(d, "encuestasMX") <- list(encuesta = encuesta, edicion = edicion, tabla = tabla, trimestre = trimestre)
  if (isTRUE(mensajes)) {
    nombre <- etiqueta_encuesta(attr(d, "encuestasMX"))
    txt <- paste0("Le\u00ed ", nombre, ", tabla ", tabla, ": ", num(nrow(d)), " registros de ", reg$unidad, ".")
    avisar(TRUE, "v" = "{txt}")
    if (!reg$validada) avisar(TRUE, "i" = "Las cifras oficiales de esta edici\u00f3n todav\u00eda no est\u00e1n verificadas en las pruebas del paquete.")
    if (!codificar && !is.null(dic_de(d, obligatorio = FALSE))) avisar(TRUE, "i" = "Son los c\u00f3digos originales. {.fn revisar_datos} busca errores y {.fn codificar} pone las respuestas.")
  }
  if (isTRUE(codificar)) d <- codificar(d, mensajes = mensajes)
  d
}

leer_con_ensanutMX <- function(edicion, tabla, codificar, mensajes) {
  necesita("ensanutMX")
  getExportedValue("ensanutMX", "leer_ensanut")(edicion, tabla, codificar = codificar, mensajes = mensajes)
}

leer_importinegi <- function(encuesta, edicion, tabla, trimestre, estado) {
  necesita("importinegi")
  switch(encuesta,
    enigh = importinegi::enigh_ns(year = edicion, tabla = tabla),
    enigh_nc = importinegi::enigh_nc(year = edicion, tabla = tabla),
    enigh_tradicional = importinegi::enigh_tradicional(year = edicion, tabla = tabla),
    enoe = importinegi::enoe(year = edicion, trimestre = paste0("trim", trimestre))[[tabla]],
    intercensal = importinegi::cpv_intercensal(edicion, base = "muestra", estado = estado, tabla = tabla))
}

leer_inegi <- function(encuesta, edicion, tabla) leer_archivo(descargar(url_envipe(edicion)), tabla)

# Datos abiertos: cada zip trae sus tablas en carpetas; el registro guarda la ruta de cada una
leer_abiertos <- function(reg, trimestre, archivo = NULL) {
  a <- registro_abiertos
  a <- a[a$encuesta == reg$encuesta & a$edicion == reg$edicion & a$tabla == reg$tabla & (is.na(a$trimestre) | a$trimestre == as.character(trimestre %||% "")), ][1, ]
  if (is.null(archivo)) archivo <- descargar(paste0("https://www.inegi.org.mx/contenidos/programas/", a$url))
  if (!file.exists(archivo)) cli::cli_abort("No existe {.file {archivo}}.")
  if (!grepl("[.]zip$", archivo, ignore.case = TRUE)) return(leer_csv(archivo))
  dentro <- utils::unzip(archivo, list = TRUE)$Name
  # Algunos zips traen nombres de carpeta con acentos en otra codificaci\u00f3n
  limpio <- gsub("\\", "/", texto_valido(dentro), fixed = TRUE)
  f <- dentro[basename(limpio) == basename(a$archivo) & !grepl("dicci|catalogo", dirname(limpio), ignore.case = TRUE)]
  if (!length(f)) {
    cli::cli_abort(c("El zip no trae {.file {basename(a$archivo)}}.", "i" = "Usa el de datos abiertos: {.url https://www.inegi.org.mx/contenidos/programas/{a$url}}."))
  }
  tmp <- tempfile(); dir.create(tmp); on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
  leer_csv(utils::unzip(archivo, files = f[1], exdir = tmp, junkpaths = TRUE))
}

descargar <- function(url) {
  zip <- file.path(carpeta_cache(), basename(url))
  # El INEGI contesta con una p\u00e1gina web cuando el archivo no est\u00e1: se comprueba que sea un zip
  es_zip <- function(f) file.exists(f) && file.size(f) > 4 && identical(readBin(f, "raw", 2), charToRaw("PK"))
  if (es_zip(zip)) return(zip)
  cli::cli_inform(c("i" = "Descargando {.file {basename(url)}} del INEGI (s\u00f3lo la primera vez)..."))
  op <- options(timeout = max(600, getOption("timeout"))); on.exit(options(op), add = TRUE)
  parcial <- paste0(zip, ".parcial")
  ok <- tryCatch(utils::download.file(url, parcial, mode = "wb", quiet = TRUE), error = function(e) 1, warning = function(w) 1)
  if (!identical(as.integer(ok), 0L) || !es_zip(parcial)) {
    unlink(parcial)
    cli::cli_abort(c("No pude descargar {.url {url}}.", "i" = "B\u00e1jalo a mano y p\u00e1salo en {.arg archivo}."))
  }
  file.rename(parcial, zip)
  zip
}

leer_archivo <- function(archivo, tabla) {
  if (!file.exists(archivo)) cli::cli_abort("No existe {.file {archivo}}.")
  if (grepl("\\.zip$", archivo, ignore.case = TRUE)) {
    dentro <- utils::unzip(archivo, list = TRUE)$Name
    f <- dentro[tolower(tools::file_path_sans_ext(basename(dentro))) == tabla]
    if (!length(f)) f <- grep(paste0(tabla, ".*\\.csv$"), dentro, ignore.case = TRUE, value = TRUE)
    if (!length(f)) {
      txt <- y_lista(basename(dentro))
      cli::cli_abort(c("No encontr\u00e9 la tabla {.val {tabla}} en el zip.", "i" = "Trae: {txt}."))
    }
    tmp <- tempfile(); dir.create(tmp)
    on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
    utils::unzip(archivo, files = f[1], exdir = tmp)
    archivo <- file.path(tmp, f[1])
  }
  leer_csv(archivo)
}

leer_csv <- function(f) {
  if (requireNamespace("data.table", quietly = TRUE)) {
    leer <- function(...) data.table::fread(f, colClasses = "character", showProgress = FALSE, na.strings = NULL, strip.white = TRUE, ...)
    # fill = TRUE gasta ocho veces m\u00e1s memoria: s\u00f3lo si alg\u00fan rengl\u00f3n viene incompleto
    d <- as.data.frame(tryCatch(leer(), warning = function(w) leer(fill = TRUE), error = function(e) leer(fill = TRUE)))
  } else d <- utils::read.csv(f, colClasses = "character", check.names = FALSE, na.strings = character())
  names(d) <- trimws(gsub("\ufeff|^\u00ef\u00bb\u00bf|\"", "", texto_valido(names(d))))
  # Unos archivos vienen en UTF-8 y otros en Latin-1; algunos traen un salto de l\u00ednea dentro de cada celda
  for (v in names(d)) {
    u <- unique(d[[v]]); n <- trimws(texto_valido(u), whitespace = "[ \t\r\n]")
    if (!identical(u, n)) d[[v]] <- n[match(d[[v]], u)]
  }
  d
}

etiqueta_encuesta <- function(a) {
  nombre <- nombres_encuestas()[[a$encuesta]]
  if (a$encuesta == "enoe" && a$edicion[1] %in% 2020:2022 && !isTRUE(a$trimestre == 1) && !isTRUE(a$apilada)) nombre <- "ENOEN"
  if (isTRUE(a$apilada)) return(paste0(nombre, " ", y_lista(a$olas)))
  paste0(nombre, " ", a$edicion, if (!is.null(a$trimestre)) paste0(", trimestre ", a$trimestre) else "")
}

#' Marcar una tabla como encuesta del INEGI
#'
#' Si leíste los microdatos por tu cuenta, indica de qué encuesta son para
#' que [disenar()] use el diseño correcto. Pasa los nombres de columna a
#' minúsculas.
#'
#' @param datos Un data frame con los microdatos.
#' @inheritParams leer_encuesta
#' @return `datos`, con el atributo `"encuestasMX"`.
#' @examples
#' x <- data.frame(UPM = c("1", "2"), EST_DIS = "1", FACTOR = c(10, 20), ING_COR = c(1, 2))
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' attr(x, "encuestasMX")
#' @export
marcar_encuesta <- function(datos, encuesta, edicion, tabla, trimestre = NULL) {
  encuesta <- tolower(encuesta); tabla <- tolower(tabla)
  reg <- buscar_registro(encuesta, edicion, tabla, trimestre)
  names(datos) <- tolower(names(datos))
  revisar_diseno(datos, reg)
  attr(datos, "encuestasMX") <- list(encuesta = encuesta, edicion = edicion, tabla = tabla, trimestre = trimestre)
  datos
}
