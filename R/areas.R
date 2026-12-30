#' Estimar para áreas pequeñas (Fay-Herriot)
#'
#' Mejora estimaciones directas por municipio (o por cualquier área) que la
#' muestra no alcanza a sostener, combinándolas con un modelo de regresión
#' sobre variables de contexto. Es el modelo de Fay y Herriot (1979), el que
#' usan las oficinas de estadística para áreas pequeñas: en cada área, la
#' estimación final pesa más la encuesta cuando es precisa y más el modelo
#' cuando no lo es. Las áreas sin muestra reciben la predicción sintética del
#' modelo.
#'
#' La varianza del efecto de área se estima por máxima verosimilitud
#' restringida (REML) y el error cuadrático medio, con la aproximación de
#' Prasad y Rao corregida para REML (Datta y Lahiri, 2000).
#'
#' @param directas Data frame con una fila por área: la clave, la estimación
#'   directa y su error estándar, como la salida de [estimar()] con `por`.
#' @param covariables Nombres de las covariables. Si no están en `directas` y
#'   la clave es municipal, se toman de `contextoMX::contexto_municipal`.
#' @param area,estimacion,error Columnas con la clave del área, la
#'   estimación directa y su error estándar.
#' @param areas Opcional: vector con todas las claves para las que quieres
#'   resultado, también las que no tienen muestra. Por omisión, las de
#'   `directas`; con covariables de contextoMX y `areas = "todas"`, los
#'   2,469 municipios.
#' @param mensajes Si es `TRUE`, resume cuánto mejoró la precisión.
#' @return Un data frame por área con `directa`, `ee_directa`, `cv_directa`,
#'   `eblup`, `ee_eblup`, `cv_eblup`, `gamma` (peso de la encuesta), `tipo`
#'   (`"modelo"` o `"sintética"`) y `precision`. El atributo `"modelo"` trae
#'   los coeficientes, la varianza de área y la correlación entre la
#'   estimación directa y la del modelo.
#' @references Fay, R. E. y Herriot, R. A. (1979). Estimates of income for
#'   small places. *Journal of the American Statistical Association*, 74,
#'   269-277.
#' @examples
#' set.seed(2)
#' m <- 60
#' x <- rnorm(m)
#' verdad <- 50 + 8 * x + rnorm(m, 0, 3)
#' ee <- runif(m, 2, 9)
#' directas <- data.frame(area = sprintf("A%02d", 1:m), estimacion = verdad + rnorm(m, 0, ee),
#'                        error_estandar = ee, x = x)
#' r <- estimar_areas(directas, "x")
#' head(r)
#' @export
estimar_areas <- function(directas, covariables, area = NULL, estimacion = "estimacion",
                          error = "error_estandar", areas = NULL, mensajes = TRUE) {
  if (is.null(area)) area <- intersect(c("cvegeo", "area", "cve_ent", names(directas)[1]), names(directas))[1]
  for (v in c(area, estimacion, error)) if (!v %in% names(directas)) cli::cli_abort("No encontr\u00e9 la columna {.field {v}}.")
  d <- directas[, c(area, estimacion, error, intersect(covariables, names(directas))), drop = FALSE]
  names(d)[1:3] <- c(".area", ".y", ".se")
  d$.area <- as.character(d$.area); d$.y <- numero_seguro(d$.y, estimacion); d$.se <- numero_seguro(d$.se, error)
  if (anyNA(d$.area)) cli::cli_abort("{.field {area}} tiene \u00e1reas sin nombre.")
  if (anyDuplicated(d$.area)) {
    txt <- y_lista(utils::head(unique(d$.area[duplicated(d$.area)]), 4))
    cli::cli_abort(c("Hay \u00e1reas repetidas en {.arg directas}: {txt}.", "i" = "El modelo necesita una fila por \u00e1rea; si estimaste por m\u00e1s de una variable, filtra primero."))
  }
  faltan <- setdiff(covariables, names(d))
  base <- data.frame(.area = unique(c(if (identical(areas, "todas")) character() else areas, d$.area)))
  if (length(faltan)) {
    necesita("contextoMX")
    ctx <- contextoMX::contexto_municipal
    malas <- setdiff(faltan, names(ctx))
    if (length(malas)) { txt <- y_lista(malas); cli::cli_abort("No encontr\u00e9 estas covariables en tus datos ni en contextoMX: {txt}.") }
    if (identical(areas, "todas")) base <- data.frame(.area = ctx$cvegeo)
    if (!all(d$.area %in% ctx$cvegeo)) cli::cli_abort("Para usar covariables de contextoMX, {.field {area}} debe ser la clave municipal de 5 d\u00edgitos.")
    cov_ctx <- ctx[, c("cvegeo", faltan)]; names(cov_ctx)[1] <- ".area"
  } else cov_ctx <- NULL
  todo <- merge(base, d, by = ".area", all.x = TRUE)
  if (!is.null(cov_ctx)) todo <- merge(todo, cov_ctx, by = ".area", all.x = TRUE)
  todo <- todo[order(todo$.area), ]
  X_all <- stats::model.matrix(stats::as.formula(paste("~", paste0("`", covariables, "`", collapse = "+"))),
                               stats::model.frame(stats::as.formula(paste("~", paste0("`", covariables, "`", collapse = "+"))), todo, na.action = stats::na.pass))
  con_cov <- stats::complete.cases(X_all)
  muestra <- con_cov & !is.na(todo$.y) & !is.na(todo$.se) & todo$.se > 0
  if (sum(muestra) <= ncol(X_all) + 2) cli::cli_abort("Hay muy pocas \u00e1reas con estimaci\u00f3n directa v\u00e1lida para ajustar el modelo.")
  y <- todo$.y[muestra]; D <- todo$.se[muestra]^2; X <- X_all[muestra, , drop = FALSE]
  ajuste <- function(s2) {
    v <- s2 + D; Vi <- 1 / v
    XtVX <- crossprod(X, X * Vi)
    b <- solve(XtVX, crossprod(X, y * Vi))
    r <- y - X %*% b
    ll <- -0.5 * (sum(log(v)) + as.numeric(determinant(XtVX)$modulus) + sum(r^2 * Vi))
    list(ll = ll, b = b, XtVX = XtVX)
  }
  s2 <- stats::optimize(function(s) -ajuste(s)$ll, c(0, max(stats::var(y), 1e-8) * 10),
                        tol = max(stats::var(y), 1e-8) * 1e-9)$minimum
  aj <- ajuste(s2); b <- aj$b; invX <- solve(aj$XtVX)
  vs2 <- 2 / sum(1 / (s2 + D)^2)
  todo$directa <- todo$.y; todo$ee_directa <- todo$.se
  todo$eblup <- NA_real_; todo$mse <- NA_real_; todo$gamma <- NA_real_; todo$tipo <- NA_character_
  xb <- as.numeric(X_all[con_cov, , drop = FALSE] %*% b)
  todo$eblup[con_cov] <- xb
  g2 <- rowSums((X_all[con_cov, , drop = FALSE] %*% invX) * X_all[con_cov, , drop = FALSE])
  todo$mse[con_cov] <- s2 + g2  # sint\u00e9ticas: sin la incertidumbre de s2
  todo$tipo[con_cov] <- "sint\u00e9tica"
  im <- which(muestra)
  gam <- s2 / (s2 + D)
  todo$gamma[im] <- gam
  todo$eblup[im] <- gam * y + (1 - gam) * todo$eblup[im]
  g1 <- gam * D
  g2m <- (1 - gam)^2 * rowSums((X %*% invX) * X)
  g3 <- D^2 / (s2 + D)^3 * vs2
  todo$mse[im] <- g1 + g2m + 2 * g3
  todo$tipo[im] <- "modelo"
  todo$ee_eblup <- sqrt(todo$mse)
  todo$cv_directa <- 100 * todo$ee_directa / abs(todo$directa)
  todo$cv_eblup <- 100 * todo$ee_eblup / abs(todo$eblup)
  todo$precision <- calificar(todo$cv_eblup)
  out <- todo[, c(".area", "directa", "ee_directa", "cv_directa", "eblup", "ee_eblup", "cv_eblup", "gamma", "tipo", "precision")]
  names(out)[1] <- area
  rownames(out) <- NULL
  attr(out, "modelo") <- list(coeficientes = stats::setNames(as.numeric(b), colnames(X)),
                              ee_coeficientes = stats::setNames(sqrt(diag(invX)), colnames(X)),
                              varianza_area = s2, n_areas = sum(muestra),
                              correlacion = stats::cor(y, as.numeric(X %*% b)))
  if (isTRUE(mensajes)) {
    mejora <- stats::median(1 - out$cv_eblup[im] / out$cv_directa[im], na.rm = TRUE)
    bajas_antes <- sum(out$cv_directa[im] > 30, na.rm = TRUE); bajas_despues <- sum(out$cv_eblup[im] > 30, na.rm = TRUE)
    txt <- paste0("Modelo de Fay-Herriot con ", sum(muestra), " \u00e1reas con muestra y ", length(covariables),
                  pl(length(covariables), " covariable", " covariables"), ".")
    avisar(TRUE, "v" = "{txt}")
    txt <- paste0("El coeficiente de variaci\u00f3n baj\u00f3 ", round(100 * mejora), " % en la mediana de las \u00e1reas; las de precisi\u00f3n baja pasaron de ",
                  bajas_antes, " a ", bajas_despues, ".")
    avisar(TRUE, "i" = "{txt}")
    nulas <- sum(!is.na(out$directa) & out$tipo %in% "sint\u00e9tica")
    if (nulas) avisar(TRUE, "!" = "{nulas} \u00e1rea{if (nulas == 1) '' else 's'} con muestra no tiene{if (nulas == 1) '' else 'n'} error est\u00e1ndar utilizable y no entr{if (nulas == 1) '\u00f3' else 'aron'} al ajuste: su resultado viene s\u00f3lo del modelo.")
    vacias <- sum(is.na(out$eblup))
    if (vacias) avisar(TRUE, "!" = "{vacias} \u00e1rea{if (vacias == 1) '' else 's'} qued{if (vacias == 1) '\u00f3' else 'aron'} sin estimaci\u00f3n porque le{if (vacias == 1) '' else 's'} falta alguna covariable.")
    ns <- sum(is.na(out$directa) & out$tipo %in% "sint\u00e9tica", na.rm = TRUE)
    if (ns) {
      txt <- paste0(ns, pl(ns, " \u00e1rea sin muestra recibi\u00f3", " \u00e1reas sin muestra recibieron"), " la predicci\u00f3n del modelo: depende por completo de las covariables.")
      avisar(TRUE, "!" = "{txt}")
    }
  }
  out
}
