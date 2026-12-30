calificar <- function(cv) {
  out <- ifelse(is.na(cv), "sin dato", ifelse(cv < 15, "alta", ifelse(cv <= 30, "moderada", "baja")))
  factor(out, levels = c("alta", "moderada", "baja", "sin dato"))
}

#' Estimar con precisión
#'
#' Calcula medias, proporciones, totales o razones con su error estándar,
#' intervalo de confianza y coeficiente de variación, en total o por grupos.
#' Califica la precisión como lo hace el INEGI: alta con un coeficiente de
#' variación menor a 15 %, moderada entre 15 y 30 %, y baja arriba de 30 %.
#'
#' Los casos sin dato no entran al cálculo, y la función dice cuántos son y qué
#' parte de la población representan. También avisa si un código de "no sabe",
#' como 99, está entrando como si fuera una cantidad.
#'
#' @param diseno Un diseño de [disenar()].
#' @param variable Nombre de la variable a estimar. Si es lógica o toma solo
#'   valores 0 y 1, se estima una proporción (en %). Si viene de
#'   [codificar()], el porcentaje de cada respuesta.
#' @param por Opcional: variables para estimar por grupos (por ejemplo
#'   `"cve_ent"`).
#' @param tipo `"media"`, `"total"` o, con `denominador`, `"razon"`. Por
#'   omisión, media (o proporción).
#' @param denominador Para razones: variable del denominador. La razón es la
#'   suma ponderada de `variable` entre la de `denominador`.
#' @param escala Multiplicador del resultado. Las proporciones y las razones
#'   se dan en % (100); usa `1e5` para tasas por 100 mil.
#' @param confianza Nivel de confianza. El INEGI publica al 90 %.
#' @param mensajes Si es `TRUE`, avisa cuántas estimaciones son poco
#'   precisas.
#' @return Un data frame con los grupos, `estimacion`, `error_estandar`,
#'   `cv` (en %), `li`, `ls`, `n_muestra` y `precision`. Donde hay una sola
#'   UPM, o todos los casos son iguales, el error queda vacío y la precisión
#'   es "sin dato": ahí no se puede medir. El intervalo de una proporción no
#'   sale de 0 a 100.
#' @examples
#' set.seed(1)
#' x <- data.frame(upm = rep(1:40, each = 10), est_dis = rep(1:4, each = 100),
#'                 factor = 50, ing_cor = rlnorm(400, 10), urbano = rbinom(400, 1, .7),
#'                 region = rep(c("norte", "sur"), 200))
#' d <- disenar(marcar_encuesta(x, "enigh", 2024, "concentrado"), mensajes = FALSE)
#' estimar(d, "ing_cor")
#' estimar(d, "urbano", por = "region")
#' @export
estimar <- function(diseno, variable, por = NULL, tipo = c("media", "total", "razon"), denominador = NULL,
                    escala = NULL, confianza = 0.90, mensajes = TRUE) {
  if (!inherits(diseno, "survey.design")) cli::cli_abort("{.arg diseno} debe venir de {.fn disenar}.")
  tipo <- if (!is.null(denominador)) "razon" else match.arg(tipo)
  v <- diseno$variables
  for (x in c(variable, denominador, por)) if (!x %in% names(v)) cli::cli_abort("No encontr\u00e9 la variable {.field {x}}.")
  en <- diseno$ensanut_anios
  if (length(en) && any(por %in% c("entidad", "cve_ent", "estado", "desc_ent")) && !all(2021:2024 %in% en))
    cli::cli_warn(c("!" = "La ENSANUT de un solo a\u00f1o no representa a los estados: el INSP junta 2020 o 2021 a 2024.",
                    "i" = "Usa {.code ensanutMX::apilar_ensanut(2021:2024)}, o estima por {.field region}."))
  if (isTRUE(mensajes)) avisar_faltantes(diseno, variable, denominador, por, tipo)
  if (is.factor(v[[variable]]) && tipo == "media") {
    r <- estimar_respuestas(diseno, variable, por, confianza, escala)
    if (isTRUE(mensajes)) {
      nb <- sum(r$precision == "baja")
      avisar(TRUE, "v" = "Porcentaje de cada respuesta de {variable} entre quienes contestaron.")
      if (nb) avisar(TRUE, "!" = "{nb} estimaci{if (nb == 1) '\u00f3n tiene' else 'ones tienen'} precisi\u00f3n baja: no las publiques sin advertirlo.")
    }
    return(r)
  }
  # S\u00f3lo las columnas necesarias: survey copia la tabla en cada grupo
  diseno$variables <- diseno$variables[unique(c(variable, denominador, por))]
  diseno$variables[[variable]] <- a_numero(v[[variable]], variable)
  if (!is.null(denominador)) diseno$variables[[denominador]] <- a_numero(v[[denominador]], denominador)
  binaria <- all(diseno$variables[[variable]] %in% c(0, 1, NA))
  if (is.null(escala)) escala <- if (tipo == "razon" || (tipo == "media" && binaria)) 100 else 1
  f <- stats::as.formula(paste0("~`", variable, "`"))
  fd <- if (!is.null(denominador)) stats::as.formula(paste0("~`", denominador, "`"))
  calc <- function(d) {
    e <- switch(tipo,
      media = survey::svymean(f, d, na.rm = TRUE),
      total = survey::svytotal(f, d, na.rm = TRUE),
      razon = survey::svyratio(f, fd, d, na.rm = TRUE))
    if (tipo == "razon") c(stats::coef(e), sqrt(as.numeric(stats::vcov(e)))) else c(stats::coef(e), survey::SE(e))
  }
  op <- options(survey.lonely.psu = "adjust"); on.exit(options(op), add = TRUE)
  z <- stats::qnorm(1 - (1 - confianza) / 2)
  if (is.null(por)) {
    r <- calc(diseno)
    out <- data.frame(estimacion = r[1], error_estandar = r[2], n_muestra = sum(!is.na(diseno$variables[[variable]])))
  } else {
    byf <- stats::as.formula(paste0("~", paste0("`", por, "`", collapse = "+")))
    fun <- switch(tipo, media = survey::svymean, total = survey::svytotal, razon = survey::svyratio)
    args <- list(formula = f, by = byf, design = diseno, FUN = fun, na.rm = TRUE, keep.var = TRUE, vartype = "se", drop.empty.groups = TRUE)
    if (tipo == "razon") args$denominator <- fd
    b <- do.call(survey::svyby, args)
    out <- as.data.frame(b)[, por, drop = FALSE]
    for (p in por) out[[p]] <- as.character(out[[p]])
    est <- as.numeric(stats::coef(b)); se <- as.numeric(survey::SE(b))
    n <- stats::aggregate(list(n = !is.na(diseno$variables[[variable]])), diseno$variables[por], sum)
    for (p in por) n[[p]] <- as.character(n[[p]])
    out$estimacion <- est; out$error_estandar <- se
    out$n_muestra <- n$n[match(llave_grupo(out, por), llave_grupo(n, por))]
  }
  out$estimacion <- out$estimacion * escala
  out$error_estandar <- out$error_estandar * escala
  # Una sola UPM, o todos con la misma respuesta, da error cero. No es precisi\u00f3n perfecta: es que no se puede medir
  usan <- !is.na(diseno$variables[[variable]]) & (if (is.null(denominador)) TRUE else !is.na(diseno$variables[[denominador]]))
  grupo <- if (is.null(por)) rep("todo", length(usan)) else llave_grupo(diseno$variables, por)
  upms <- tapply(as.character(diseno$cluster[[1]])[usan], grupo[usan], function(z) length(unique(z)))
  k <- as.integer(upms[if (is.null(por)) "todo" else llave_grupo(out, por)])
  por_registro <- nrow(diseno$cluster) && !anyDuplicated(diseno$cluster[[1]])
  sin_error <- is.na(out$estimacion) | is.na(k) | (k < 2 & !por_registro) | out$error_estandar <= 1e-9 * abs(out$estimacion)
  sin_error[is.na(sin_error)] <- TRUE
  out$error_estandar[sin_error] <- NA
  out$cv <- 100 * out$error_estandar / abs(out$estimacion)
  out$li <- out$estimacion - z * out$error_estandar
  out$ls <- out$estimacion + z * out$error_estandar
  if (tipo == "media" && binaria) { out$li <- pmax(out$li, 0); out$ls <- pmin(out$ls, escala) }
  out$precision <- calificar(out$cv)
  out <- out[, c(por, "estimacion", "error_estandar", "cv", "li", "ls", "n_muestra", "precision")]
  rownames(out) <- NULL
  if (isTRUE(mensajes)) {
    nb <- sum(out$precision == "baja"); nm <- sum(out$precision == "moderada")
    que <- switch(tipo, media = if (binaria) "Proporci\u00f3n" else "Media", total = "Total", razon = "Raz\u00f3n")
    txt <- paste0(que, " de ", variable, if (!is.null(denominador)) paste0(" entre ", denominador) else "",
                  if (!is.null(por)) paste0(" en ", nrow(out), " grupos") else "",
                  ", con intervalos al ", round(100 * confianza), " %.")
    avisar(TRUE, "v" = "{txt}")
    if (nb > 0) {
      txt <- paste0(nb, pl(nb, " estimaci\u00f3n tiene", " estimaciones tienen"),
                    " precisi\u00f3n baja (coeficiente de variaci\u00f3n mayor a 30 %): no las publiques sin advertirlo.")
      avisar(TRUE, "!" = "{txt}")
    }
    if (any(sin_error)) avisar(TRUE, "!" = "{sum(sin_error)} estimaci{if (sum(sin_error) == 1) '\u00f3n no tiene' else 'ones no tienen'} error est\u00e1ndar: hay una sola UPM o todos los casos son iguales. No significa que sea{if (sum(sin_error) == 1) '' else 'n'} exacta{if (sum(sin_error) == 1) '' else 's'}.")
    if (nm > 0) {
      txt <- paste0(nm, pl(nm, " estimaci\u00f3n tiene", " estimaciones tienen"), " precisi\u00f3n moderada: \u00fasalas con cautela.")
      avisar(TRUE, "i" = "{txt}")
    }
  }
  out
}

llave_grupo <- function(d, por) do.call(paste, c(unname(lapply(d[por], as.character)), sep = "\r"))

# Lo que survey quita con na.rm = TRUE se dice, con el peso que representa
avisar_faltantes <- function(diseno, variable, denominador, por, tipo) {
  v <- diseno$variables; w <- as.numeric(stats::weights(diseno, "sampling")); a <- attr(diseno, "encuestasMX")
  vacio <- function(x) is.na(x) | (is.character(x) & trimws(as.character(x)) == "")
  dice <- function(que, donde, cola) {
    if (!any(que) || all(que)) return(invisible())
    p <- formatC(100 * sum(w[que]) / sum(w), format = "f", digits = 1); n <- num(sum(que))
    txt <- paste0(n, pl(sum(que), " caso", " casos"), " (", p, " % de la poblaci\u00f3n) sin dato en ", y_lista(donde), ": ", cola)
    avisar(TRUE, "!" = "{txt}")
  }
  falta <- Reduce(`|`, lapply(v[c(variable, denominador)], vacio))
  dice(falta, c(variable, denominador), if (tipo == "total") "el total no los cuenta, as\u00ed que queda por debajo del real." else "no entran al c\u00e1lculo.")
  if (!is.null(por)) dice(!falta & Reduce(`|`, lapply(v[por], is.na)), por, "no aparecen en ning\u00fan grupo.")
  if (tipo == "total" && isTRUE(a$apilada) && !identical(a$encuesta, "ensanut") && !".edicion" %in% por && length(unique(v$.edicion)) > 1)
    avisar(TRUE, "!" = "Hay varias ediciones juntas y el total las suma. Usa {.code por = \".edicion\"} para verlas por separado.")
  # C\u00f3digos como 9 o 99 "no sabe" entrar\u00edan al promedio como si fueran cantidades
  if (!is.null(a) && !isTRUE(a$codificada)) {
    dic <- tryCatch(dic_de(v, obligatorio = FALSE), error = function(e) NULL)
    if (is.null(dic)) { m <- v[0, , drop = FALSE]; attr(m, "encuestasMX") <- a; dic <- tryCatch(dic_de(m, obligatorio = FALSE), error = function(e) NULL) }
    if (!is.null(dic)) for (x in c(variable, denominador)) {
      k <- dic$codigos[dic$codigos$variable == x, ]; k <- llave_codigo(k$valor[clase_especial(k$etiqueta) != ""])
      k <- setdiff(k[!is.na(k)], "0"); n <- if (length(k)) sum(llave_codigo(v[[x]]) %in% k) else 0
      if (n) { txt <- paste0(num(n), pl(n, " caso trae", " casos traen"), " en ", x, " un c\u00f3digo de \u201cno sabe\u201d o \u201cno aplica\u201d (", y_lista(k), ") y est\u00e1 entrando como n\u00famero.")
        avisar(TRUE, "!" = "{txt}", "i" = "Usa {.fn codificar} antes de {.fn disenar}.") }
    }
  }
  invisible()
}

# Una variable de codificar() es un factor: se estima el porcentaje de cada respuesta
estimar_respuestas <- function(diseno, variable, por, confianza, escala) {
  x <- droplevels(diseno$variables[[variable]]); niveles <- levels(x)
  if (length(niveles) > 60) cli::cli_abort(c("{.field {variable}} tiene {length(niveles)} respuestas distintas.", "i" = "Agr\u00fapalas antes de estimar."))
  if (!length(niveles)) cli::cli_abort("{.field {variable}} no tiene respuestas v\u00e1lidas.")
  r <- lapply(niveles, function(z) {
    d <- diseno; d$variables$.respuesta <- as.numeric(x == z)
    e <- estimar(d, ".respuesta", por = por, tipo = "media", escala = if (is.null(escala)) 100 else escala, confianza = confianza, mensajes = FALSE)
    cbind(respuesta = z, e)
  })
  r <- do.call(rbind, r)
  r <- r[c(por, "respuesta", setdiff(names(r), c(por, "respuesta")))]
  if (!is.null(por)) r <- r[do.call(order, c(unname(as.list(r[por])), list(match(r$respuesta, niveles)))), ]
  rownames(r) <- NULL
  r
}

a_numero <- function(x, nombre) {
  if (is.logical(x)) return(as.numeric(x))
  if (is.factor(x)) x <- as.character(x)
  y <- suppressWarnings(as.numeric(x))
  if (sum(is.na(y)) > sum(is.na(x) | x %in% c("", " "))) {
    cli::cli_abort(c("La variable {.field {nombre}} no es num\u00e9rica.",
                     "i" = "Para una proporci\u00f3n convi\u00e9rtela antes en 0 y 1 o en l\u00f3gica (por ejemplo, {.code sexo == 2})."))
  }
  y
}
