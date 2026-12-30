#' Armar el diseño muestral
#'
#' Convierte una tabla de [leer_encuesta()] o [marcar_encuesta()] en un
#' diseño del paquete survey con las unidades primarias de muestreo, los
#' estratos y el factor de expansión que corresponden a esa encuesta. Con
#' eso, los errores estándar respetan el muestreo por conglomerados, que es
#' lo que casi siempre se omite.
#'
#' @param datos Tabla con el atributo `"encuestasMX"`.
#' @param filtro Opcional: expresión lógica para quedarse con una
#'   subpoblación, por ejemplo `edad >= 18`. Se aplica después de armar el
#'   diseño, como debe ser, para no subestimar los errores.
#' @param mensajes Si es `TRUE`, dice qué diseño armó.
#' @return Un objeto `survey.design`.
#' @examples
#' x <- data.frame(upm = rep(1:20, each = 5), est_dis = rep(1:4, each = 25),
#'                 factor = 100, ing_cor = 1:100)
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' d <- disenar(x)
#' @export
disenar <- function(datos, filtro = NULL, mensajes = TRUE) {
  a <- attr(datos, "encuestasMX")
  if (is.null(a)) cli::cli_abort(c("No s\u00e9 de qu\u00e9 encuesta es esta tabla.",
                                   "i" = "L\u00e9ela con {.fn leer_encuesta} o m\u00e1rcala con {.fn marcar_encuesta}."))
  reg <- registro_de(a)
  if (!isTRUE(reg$diseno)) {
    con <- crear_registro(); con <- con[con$encuesta == a$encuesta & con$edicion == a$edicion[1] & con$diseno, "tabla"]
    if (!length(con)) cli::cli_abort(c("El INEGI no public\u00f3 las variables del dise\u00f1o muestral de la {etiqueta_encuesta(a)}.",
                                       "i" = "Puedes describir la muestra con su factor de expansi\u00f3n, pero no calcular bien los errores."))
    txt <- y_lista(con)
    cli::cli_abort(c("La tabla {.val {a$tabla}} no trae las variables del dise\u00f1o muestral.",
                     "i" = "\u00danela con {.fn unir_tablas} a una que s\u00ed las trae: {txt}."))
  }
  datos[[reg$factor]] <- numero_seguro(datos[[reg$factor]], reg$factor)
  sin_factor <- is.na(datos[[reg$factor]]) | datos[[reg$factor]] <= 0
  if (any(sin_factor)) datos <- datos[!sin_factor, , drop = FALSE]
  if (!nrow(datos)) cli::cli_abort("Ning\u00fan registro tiene factor de expansi\u00f3n en {.field {reg$factor}}.")
  # paste() volver\u00eda "NA" una UPM m\u00e1s y juntar\u00eda ah\u00ed hogares de todo el pa\u00eds
  for (v in c(reg$upm, reg$estrato)) {
    n <- sum(is.na(datos[[v]]) | trimws(as.character(datos[[v]])) %in% c("", "NA"))
    if (n) cli::cli_abort(c("{.field {v}} est\u00e1 vac\u00eda en {n} registro{if (n == 1) '' else 's'} con factor de expansi\u00f3n.",
                            "i" = "Sin UPM y estrato el error est\u00e1ndar sale mal. Revisa la lectura del archivo antes de seguir."))
  }
  ola <- if (isTRUE(a$apilada)) datos$.edicion else ""
  # En encuestas transversales, cada edici\u00f3n es una muestra distinta; en las de panel
  # (ENOE) las mismas UPM vuelven en varias olas y se dejan como un solo conglomerado.
  panel <- isTRUE(reg$panel) && (!isTRUE(a$apilada) || isTRUE(a$panel_unido))
  datos$.estrato <- if (panel) as.character(datos[[reg$estrato]]) else paste(ola, datos[[reg$estrato]])
  datos$.upm <- if (panel) paste(datos[[reg$estrato]], datos[[reg$upm]]) else paste(ola, datos[[reg$estrato]], datos[[reg$upm]])
  # Clave numérica única por UPM y estrato: ya está anidada, y así survey no cruza todos los
  # estratos con todas las UPM, que en la Intercensal ocupa varios GB de memoria.
  datos$.upm <- match(datos$.upm, unique(datos$.upm))
  # También el estrato: survey anterior a 4.4-3 calcula mal los de texto con una sola UPM
  datos$.estrato <- match(datos$.estrato, unique(datos$.estrato))
  datos$.factor <- datos[[reg$factor]]
  op <- options(survey.lonely.psu = "adjust"); on.exit(options(op), add = TRUE)
  d <- survey::svydesign(ids = ~.upm, strata = ~.estrato, weights = ~.factor, data = datos)
  if (identical(a$encuesta, "ensanut")) d$ensanut_anios <- a$edicion
  attr(d, "encuestasMX") <- a
  filtro <- substitute(filtro)
  if (!is.null(filtro)) {
    quedan <- eval(filtro, d$variables, parent.frame())
    if (!is.logical(quedan) || length(quedan) != nrow(d$variables)) cli::cli_abort("{.arg filtro} debe dar verdadero o falso para cada registro.")
    n <- sum(is.na(quedan))
    if (n) avisar(mensajes, "!" = "{n} registro{if (n == 1) '' else 's'} no tiene{if (n == 1) '' else 'n'} el dato que pide el filtro y qued{if (n == 1) '\u00f3' else 'aron'} fuera.")
    d <- d[!is.na(quedan) & quedan, ]
  }
  if (isTRUE(mensajes)) {
    txt <- paste0(etiqueta_encuesta(a), ": ", num(length(unique(datos$.upm))), " UPM en ",
                  num(length(unique(datos$.estrato))), " estratos, factor ", reg$factor, ".")
    avisar(TRUE, "v" = "{txt}")
    if (any(sin_factor)) {
      n <- sum(sin_factor)
      avisar(TRUE, "i" = "Quit\u00e9 {n} registro{if (n == 1) '' else 's'} sin factor de expansi\u00f3n.")
    }
  }
  d
}
