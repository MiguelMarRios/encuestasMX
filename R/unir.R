#' Unir tablas de una misma encuesta
#'
#' Une dos tablas de la misma encuesta y edición con las llaves que define
#' el INEGI (por ejemplo `folioviv`, `foliohog` y `numren` en la ENIGH). La
#' tabla de unidades más finas (personas) recibe las columnas de la más
#' gruesa (hogares o viviendas), sin duplicar a nadie: si la tabla gruesa
#' tiene llaves repetidas, la función se detiene en lugar de multiplicar
#' renglones. Avisa cuántos registros no encontraron pareja.
#'
#' El resultado conserva el diseño muestral de la tabla que lo trae, así que
#' puedes pasarlo directo a [disenar()].
#'
#' @param x,y Tablas de [leer_encuesta()] de la misma encuesta y edición.
#' @param columnas Opcional: columnas de la tabla gruesa que quieres traer.
#'   Por omisión, todas las que no estén ya en la fina.
#' @param mensajes Si es `TRUE`, narra la unión.
#' @return La tabla fina con las columnas de la gruesa.
#' @examples
#' hog <- marcar_encuesta(data.frame(folioviv = c("1", "2"), foliohog = "1", upm = c("a", "b"),
#'                                   est_dis = "1", factor = c(10, 20), ing_cor = c(100, 200)),
#'                        "enigh", 2024, "concentrado")
#' per <- marcar_encuesta(data.frame(folioviv = c("1", "1", "2"), foliohog = "1",
#'                                   numren = c("01", "02", "01"), edad = c(40, 12, 70)),
#'                        "enigh", 2024, "poblacion")
#' unir_tablas(per, hog)
#' @export
unir_tablas <- function(x, y, columnas = NULL, mensajes = TRUE) {
  ax <- attr(x, "encuestasMX"); ay <- attr(y, "encuestasMX")
  if (is.null(ax) || is.null(ay)) cli::cli_abort("Las dos tablas deben venir de {.fn leer_encuesta} o {.fn marcar_encuesta}.")
  if (ax$encuesta != ay$encuesta || !identical(as.character(ax$edicion), as.character(ay$edicion)) ||
      !identical(ax$trimestre, ay$trimestre))
    cli::cli_abort("S\u00f3lo se unen tablas de la misma encuesta y edici\u00f3n; para varias ediciones usa {.fn apilar_ediciones}.")
  # La misma persona se llama llavesde en una tabla y llavemod en otra
  x <- misma_llave(x); y <- misma_llave(y)
  rx <- registro_de(ax, ax$tabla); ry <- registro_de(ay, ay$tabla)
  kx <- sin_sinonimo(llaves_de(rx)); ky <- sin_sinonimo(llaves_de(ry))
  if (length(ky) > length(kx)) { t <- x; x <- y; y <- t; t <- rx; rx <- ry; ry <- t; t <- kx; kx <- ky; ky <- t; t <- ax; ax <- ay; ay <- t }
  llaves <- intersect(kx, ky)
  extra <- intersect(c("tipo", "mes_cal"), intersect(names(x), names(y)))
  llaves <- c(llaves, if (ax$encuesta == "enoe") extra)
  faltan <- setdiff(llaves, intersect(names(x), names(y)))
  if (length(faltan)) { txt <- y_lista(faltan); cli::cli_abort("A alguna de las tablas le faltan las llaves {txt}.") }
  norm <- function(d) do.call(paste, c(lapply(d[llaves], function(v) sub("^0+(?=.)", "", trimws(as.character(v)), perl = TRUE)), sep = "\r"))
  kxv <- norm(x); kyv <- norm(y)
  if (anyDuplicated(kyv)) {
    n <- sum(duplicated(kyv))
    cli::cli_abort(c("La tabla {.val {ay$tabla}} tiene {n} llave{if (n == 1) '' else 's'} repetida{if (n == 1) '' else 's'}: unirla duplicar\u00eda registros.",
                     "i" = "Una tabla con varios renglones por unidad (como {.val ingresos}) se resume antes de unirla."))
  }
  traer <- if (is.null(columnas)) setdiff(names(y), names(x)) else setdiff(columnas, llaves)
  noesta <- setdiff(traer, names(y))
  if (length(noesta)) { txt <- y_lista(noesta); cli::cli_abort("La tabla {.val {ay$tabla}} no tiene {txt}.") }
  i <- match(kxv, kyv)
  out <- x
  for (v in traer) out[[v]] <- y[[v]][i]
  a <- ax
  if (!isTRUE(rx$diseno) && isTRUE(ry$diseno)) a$diseno_de <- ay$tabla
  attr(out, "encuestasMX") <- a
  if (isTRUE(mensajes)) {
    sin <- sum(is.na(i)); sobran <- sum(!kyv %in% kxv)
    txt <- paste0("Un\u00ed ", length(traer), pl(length(traer), " columna", " columnas"), " de ", ay$tabla, " a ", num(nrow(x)),
                  " registros de ", ax$tabla, " con ", y_lista(llaves), ".")
    avisar(TRUE, "v" = "{txt}")
    if (sin) avisar(TRUE, "!" = "{num(sin)} registro{if (sin == 1) '' else 's'} de {ax$tabla} no encontr\u00f3 pareja en {ay$tabla}.")
    if (sobran) avisar(TRUE, "i" = "{num(sobran)} unidad{if (sobran == 1) '' else 'es'} de {ay$tabla} no tiene{if (sobran == 1) '' else 'n'} registros en {ax$tabla}.")
  }
  out
}

sin_sinonimo <- function(k) { k[k %in% c("llavemod", "llaveper")] <- "llavesde"; k }

misma_llave <- function(d) {
  v <- intersect(c("llavemod", "llaveper"), names(d))
  if (length(v) && !"llavesde" %in% names(d)) d$llavesde <- d[[v[1]]]
  d
}
