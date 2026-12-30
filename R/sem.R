#' Modelos de ecuaciones estructurales y factoriales con diseño de encuesta
#'
#' Ajusta un modelo de lavaan tomando en cuenta ponderadores, UPM **y
#' estratos**, también con preguntas ordinales (escalas Likert, sí/no). Es lo
#' que hacía el paquete lavaan.survey, ahora retirado de CRAN, extendido a
#' variables ordinales, que aquél no manejaba.
#'
#' Con ítems ordinales, el modelo se ajusta a los umbrales y las correlaciones
#' policóricas (WLSMV). La función calcula la matriz de covarianzas de esos
#' estadísticos según el diseño de la muestra y se la da a lavaan. Por eso
#' quedan corregidos los errores estándar y también la ji cuadrada, el CFI, el
#' TLI y el RMSEA, que salen en las versiones `.scaled`.
#'
#' @section Métodos:
#' * `"linealizacion"`: series de Taylor. Exacta y rápida. Se usa cuando todas
#'   las variables son ordinales, o todas continuas, sin covariables.
#' * `"replicas"`: vuelve a calcular los estadísticos con ponderadores
#'   réplica (bootstrap que respeta estratos y UPM). Se usa cuando hay
#'   covariables o se mezclan variables ordinales y continuas. Tarda más y
#'   depende de la semilla.
#'
#' @section Límites:
#' * Los casos con algún dato faltante en el modelo se excluyen, pero su UPM
#'   sigue contando en la varianza.
#' * Con `group`, lavaan supone grupos independientes. Si los grupos conviven
#'   en las mismas UPM (hombres y mujeres, por ejemplo), las pruebas *entre*
#'   grupos son aproximadas.
#' * Los índices de ajuste con WLSMV tienden a verse mejor que con ML: los
#'   puntos de corte usuales no están pensados para ellos.
#'
#' @param diseno Diseño de [disenar()], [disenar_calibrado()] o
#'   `survey::svydesign()`.
#' @param modelo Modelo en sintaxis de lavaan.
#' @param ordinales Nombres de las variables ordinales; `TRUE` si todas lo son.
#'   Pueden ser factores (en su orden) o números.
#' @param metodo `"auto"`, `"linealizacion"` o `"replicas"`.
#' @param replicas Número de réplicas.
#' @param mensajes Si es `TRUE`, resume lo que hizo.
#' @param ... Otros argumentos de `lavaan::sem()`, como `group`,
#'   `group.equal` o `std.lv`.
#' @return Un objeto de lavaan: funcionan `summary()`,
#'   `standardizedSolution()`, `fitMeasures()` y `lavTestLRT()`.
#' @references Oberski D (2014). \doi{10.18637/jss.v057.i01}.
#'
#'   Muthén B, Satorra A (1995). Complex sample data in structural equation
#'   modeling. *Sociological Methodology* 25, 267-316.
#' @seealso [correlacion_policorica()]
#' @examplesIf requireNamespace("lavaan", quietly = TRUE)
#' # Encuesta inventada: 60 UPM en 6 estratos y cuatro preguntas ordinales
#' set.seed(1)
#' upm <- rep(1:60, each = 10)
#' f <- rnorm(60, 0, 0.5)[upm] + rnorm(600)
#' d <- data.frame(upm, estrato = ceiling(upm / 10), peso = runif(600, 1, 3))
#' for (i in 1:4) d[[paste0("p", i)]] <- as.integer(cut(f + rnorm(600), c(-Inf, -1, 0.3, Inf)))
#' s <- survey::svydesign(~upm, strata = ~estrato, weights = ~peso, data = d)
#' m <- ajustar_sem(s, "factor =~ p1 + p2 + p3 + p4", ordinales = TRUE)
#' lavaan::fitMeasures(m, c("cfi.scaled", "rmsea.scaled"))
#' @export
ajustar_sem <- function(diseno, modelo, ordinales = NULL, metodo = c("auto", "linealizacion", "replicas"), replicas = 300,
                        mensajes = TRUE, ...) {
  revisar_lavaan()
  if (!inherits(diseno, "survey.design2")) cli::cli_abort("{.arg diseno} debe venir de {.fn disenar} o {.fn survey::svydesign}.")
  metodo <- match.arg(metodo); extra <- list(...)
  mal <- intersect(names(extra), c("data", "sampling.weights", "cluster", "ordered", "estimator", "NACOV", "WLS.V", "sample.cov", "se", "test", "missing"))
  if (length(mal)) { txt <- y_lista(mal); cli::cli_abort("El dise\u00f1o ya decide {txt}: qu\u00edtalo de la llamada.") }
  tab <- lavaan::lavaanify(modelo, warn = FALSE)
  v <- lavaan::lavNames(tab, "ov"); x <- lavaan::lavNames(tab, "ov.x"); g <- extra$group
  falta <- setdiff(c(v, g), names(diseno$variables))
  if (length(falta)) { txt <- y_lista(falta); cli::cli_abort("El dise\u00f1o no tiene {txt}.") }
  if (isTRUE(ordinales)) ordinales <- setdiff(v, x)
  if (length(setdiff(ordinales, v))) { txt <- y_lista(setdiff(ordinales, v)); cli::cli_abort("Estas variables ordinales no est\u00e1n en el modelo: {txt}.") }
  if (length(intersect(ordinales, x))) { txt <- y_lista(intersect(ordinales, x)); cli::cli_abort(c("Una covariable no puede ser ordinal: {txt}.", "i" = "Convi\u00e9rtela en variables de 0 y 1, o trata la escala como n\u00famero.")) }

  d <- diseno$variables[c(v, g)]
  for (z in ordinales) d[[z]] <- a_orden(d[[z]], z)
  for (z in setdiff(v, ordinales)) d[[z]] <- a_numero(d[[z]], z)
  w <- as.numeric(stats::weights(diseno, "sampling")); w[!is.finite(w)] <- 0
  usa <- stats::complete.cases(d) & w > 0
  if (sum(usa) < 50) cli::cli_abort("Quedan {sum(usa)} casos completos: son muy pocos para este modelo.")
  caso <- if (length(ordinales) && !length(x) && setequal(ordinales, v)) "ordinal" else if (!length(ordinales) && !length(x)) "continuo" else "mixto"
  if (metodo == "auto") metodo <- if (caso == "mixto") "replicas" else "linealizacion"
  if (metodo == "linealizacion" && caso == "mixto") cli::cli_abort("Con covariables o variables mezcladas usa {.code metodo = \"replicas\"}.")

  dat <- d[usa, , drop = FALSE]; dat$.w <- w[usa]
  base <- c(list(model = modelo, data = dat, sampling.weights = ".w"), if (length(ordinales)) list(ordered = ordinales, estimator = "WLSMV") else list(estimator = "MLR"), extra)
  # Una pasada sin ajustar, para saber qu\u00e9 estad\u00edsticos usa lavaan y en qu\u00e9 orden
  vacio <- function(p) { b <- base; b$data$.w <- p; do.call(lavaan::sem, c(b, list(do.fit = FALSE, se = "none", test = "none", baseline = FALSE, h1 = FALSE))) }
  f0 <- suppressWarnings(vacio(dat$.w))
  grupos <- if (is.null(g)) "" else lavaan::lavInspect(f0, "group.label")
  cual <- if (is.null(g)) rep(1L, sum(usa)) else match(as.character(dat[[g]]), grupos)
  nobs <- lavaan::lavInspect(f0, "nobs")
  obs <- lista_g(lavaan::lavInspect(f0, "wls.obs"), length(grupos))

  if (metodo == "linealizacion") {
    ov <- lavaan::lavNames(f0, "ov")
    V <- lapply(seq_along(grupos), function(j) {
      fila <- which(usa)[cual == j]
      U <- if (caso == "ordinal") influencia_ordinal(d[fila, ov, drop = FALSE], w[fila], obs[[j]]) else influencia_continua(d[fila, ov, drop = FALSE], w[fila], length(obs[[j]]))
      todo <- matrix(0, nrow(d), ncol(U)); todo[fila, ] <- U
      var_diseno(todo, diseno)
    })
  } else {
    r <- suppressWarnings(survey::as.svrepdesign(diseno, type = "subbootstrap", replicates = replicas, compress = FALSE))
    W <- as.matrix(stats::weights(r, "analysis"))[usa, , drop = FALSE]
    R <- lapply(seq_len(ncol(W)), function(i) {
      # Un caso que no sali\u00f3 en la r\u00e9plica pesa casi cero: quitarlo cambiar\u00eda las categor\u00edas presentes
      p <- pmax(W[, i], max(dat$.w) * 1e-8)
      tryCatch(lista_g(lavaan::lavInspect(suppressWarnings(vacio(p)), "wls.obs"), length(grupos)), error = function(e) NULL)
    })
    bien <- !vapply(R, is.null, TRUE)
    if (mean(bien) < 0.9) cli::cli_abort("Fallaron {sum(!bien)} de {replicas} r\u00e9plicas: alguna categor\u00eda tiene muy pocos casos. J\u00fantala con la de al lado.")
    V <- lapply(seq_along(grupos), function(j) stats::cov(do.call(rbind, lapply(R[bien], `[[`, j))))
  }
  G <- Map(function(a, n) a * n, V, nobs)
  if (any(vapply(G, function(a) any(diag(a) <= 0 | !is.finite(diag(a))), TRUE)))
    cli::cli_abort("Un estad\u00edstico no tiene varianza: revisa que cada variable tenga al menos dos categor\u00edas con casos en cada grupo.")
  args <- base
  args$NACOV <- if (length(G) == 1) G[[1]] else G
  if (length(ordinales)) {
    P <- lapply(G, function(a) diag(1 / diag(a), nrow(a))); args$WLS.V <- if (length(P) == 1) P[[1]] else P
  } else {
    S <- lista_g(lavaan::lavInspect(f0, "sampstat"), length(grupos)); una <- function(k) { z <- lapply(S, function(s) s[[k]]); if (length(z) == 1) z[[1]] else z }
    args$data <- args$sampling.weights <- args$group <- NULL
    args$sample.cov <- una("cov"); args$sample.mean <- una("mean"); args$sample.nobs <- nobs; args$sample.cov.rescale <- FALSE; args$estimator <- "MLM"
  }
  m <- do.call(lavaan::sem, args)
  if (!lavaan::lavInspect(m, "converged")) cli::cli_warn("El modelo no convergi\u00f3: no uses estas estimaciones.")
  if (isTRUE(mensajes)) {
    fuera <- sum(w > 0) - sum(usa)
    cli::cli_inform(c("v" = "Ajust\u00e9 el modelo con {num(sum(usa))} casos{if (length(grupos) > 1) paste0(' en ', length(grupos), ' grupos') else ''}, {length(unique(diseno$cluster[, 1]))} UPM y {length(unique(diseno$strata[, 1]))} estrato{?s}.",
                      "i" = "{if (length(ordinales)) 'Correlaciones polic\u00f3ricas (WLSMV)' else 'Variables continuas (ML)'}; varianzas del dise\u00f1o por {if (metodo == 'replicas') paste(sum(bien), 'r\u00e9plicas') else 'linealizaci\u00f3n'}.",
                      if (fuera) c("!" = "Qued{if (fuera == 1) '\u00f3' else 'aron'} fuera {num(fuera)} caso{if (fuera == 1) '' else 's'} con datos faltantes."),
                      "i" = "Reporta los \u00edndices {.field .scaled}: son los que toman en cuenta el dise\u00f1o."))
  }
  m
}

#' Correlaciones policóricas con diseño de encuesta
#'
#' Correlación entre preguntas ordinales (tetracórica si son de sí o no), con
#' el error estándar que corresponde al diseño de la muestra.
#'
#' @inheritParams ajustar_sem
#' @param variables Dos o más variables ordinales del diseño.
#' @param confianza Nivel del intervalo. Se calcula con la transformación de
#'   Fisher, para que no pase de -1 o 1.
#' @return Un data frame con cada par: `correlacion`, `error_estandar`, `li`,
#'   `ls` y `efecto_diseno` (cuántas veces crece la varianza respecto a una
#'   muestra simple del mismo tamaño).
#' @examplesIf requireNamespace("lavaan", quietly = TRUE)
#' set.seed(1)
#' upm <- rep(1:40, each = 10); f <- rnorm(400)
#' d <- data.frame(upm, a = cut(f + rnorm(400), 3, FALSE), b = cut(f + rnorm(400), 4, FALSE))
#' correlacion_policorica(survey::svydesign(~upm, weights = ~1, data = d), c("a", "b"))
#' @export
correlacion_policorica <- function(diseno, variables, confianza = 0.95) {
  revisar_lavaan()
  if (!inherits(diseno, "survey.design2")) cli::cli_abort("{.arg diseno} debe venir de {.fn disenar} o {.fn survey::svydesign}.")
  falta <- setdiff(variables, names(diseno$variables))
  if (length(falta)) { txt <- y_lista(falta); cli::cli_abort("El dise\u00f1o no tiene {txt}.") }
  if (length(unique(variables)) < 2) cli::cli_abort("Hacen falta al menos dos variables.")
  d <- diseno$variables[unique(variables)]; for (z in names(d)) d[[z]] <- a_orden(d[[z]], z)
  w <- as.numeric(stats::weights(diseno, "sampling")); w[!is.finite(w)] <- 0
  usa <- stats::complete.cases(d) & w > 0; dat <- d[usa, ]; dat$.w <- w[usa]
  f0 <- lavaan::lavCor(dat, ordered = names(d), sampling.weights = ".w", output = "fit", se = "none", test = "none", baseline = FALSE)
  U <- influencia_ordinal(dat[names(d)], dat$.w, as.numeric(lavaan::lavInspect(f0, "wls.obs")))
  todo <- matrix(0, nrow(d), ncol(U)); todo[usa, ] <- U
  k <- choose(length(d), 2); i <- ncol(U) - k + seq_len(k)
  ee <- sqrt(diag(var_diseno(todo, diseno))[i]); p <- dat$.w / sum(dat$.w)
  simple <- colSums((U[, i, drop = FALSE] / p)^2 * p) / nrow(dat)
  r <- as.numeric(lavaan::lavInspect(f0, "wls.obs"))[i]; q <- stats::qnorm((1 + confianza) / 2); par <- pares(length(d))
  data.frame(variable_1 = names(d)[par[, 1]], variable_2 = names(d)[par[, 2]], correlacion = r, error_estandar = ee,
             li = tanh(atanh(r) - q * ee / (1 - r^2)), ls = tanh(atanh(r) + q * ee / (1 - r^2)), efecto_diseno = ee^2 / simple)
}

revisar_lavaan <- function() {
  if (!requireNamespace("pbivnorm", quietly = TRUE)) cli::cli_abort("Para esto instala {.pkg pbivnorm}.")
  if (!requireNamespace("lavaan", quietly = TRUE) || utils::packageVersion("lavaan") < "0.6.17") cli::cli_abort("Para esto instala {.pkg lavaan} 0.6-17 o posterior: {.code install.packages(\"lavaan\")}.")
}
lista_g <- function(x, n) if (n == 1 && !(is.list(x) && length(x) == 1 && is.numeric(x[[1]]) && is.null(names(x)))) list(x) else x
a_orden <- function(x, v) {
  y <- if (is.factor(x)) as.integer(droplevels(x)) else suppressWarnings(as.numeric(as.character(x)))
  if (all(is.na(y))) cli::cli_abort("No pude ordenar las respuestas de {.field {v}}: convi\u00e9rtela en factor con sus niveles en orden.")
  y <- match(y, sort(unique(y)))
  if (max(y, na.rm = TRUE) < 2) cli::cli_abort("{.field {v}} tiene una sola respuesta.")
  if (max(y, na.rm = TRUE) > 12) cli::cli_abort("{.field {v}} tiene {max(y, na.rm = TRUE)} valores distintos: tr\u00e1tala como continua.")
  y
}
# Mismo orden que lavaan: columna por columna del tri\u00e1ngulo inferior
pares <- function(p) { m <- which(lower.tri(diag(p)), arr.ind = TRUE); cbind(m[, 2], m[, 1]) }

var_diseno <- function(U, diseno) {
  op <- options(survey.lonely.psu = "adjust"); on.exit(options(op))
  V <- survey::svyrecvar(U, diseno$cluster, diseno$strata, diseno$fpc, postStrata = diseno$postStrata)
  V <- as.matrix(V); dimnames(V) <- NULL; V
}

# Influencia de cada caso en umbrales y correlaciones polic\u00f3ricas (estimador en dos pasos), ya multiplicada por su peso.
# Su total, con la varianza del dise\u00f1o, da la matriz de covarianzas de los estad\u00edsticos.
influencia_ordinal <- function(d, w, obs) {
  p <- ncol(d); n <- nrow(d); w <- w / sum(w); Y <- lapply(d, function(y) match(y, sort(unique(y)))); K <- vapply(Y, max, 1L)
  ini <- cumsum(c(0, K - 1))
  tau <- lapply(seq_len(p), function(i) stats::qnorm(cumsum(rowsum(w, Y[[i]])[, 1])[seq_len(K[i] - 1)]))
  esperado <- unlist(tau); m <- length(esperado) + choose(p, 2)
  if (length(obs) != m || max(abs(obs[seq_along(esperado)] - esperado)) > 1e-4)
    cli::cli_abort("lavaan devolvi\u00f3 los estad\u00edsticos en un orden que no reconozco. Reporta este caso con tu versi\u00f3n de lavaan.")
  rho <- obs[-seq_along(esperado)]
  IT <- lapply(seq_len(p), function(i) { P <- stats::pnorm(tau[[i]]); vapply(seq_len(K[i] - 1), function(k) ((Y[[i]] <= k) - P[k]) / stats::dnorm(tau[[i]][k]), numeric(n)) })
  par <- pares(p)
  IR <- vapply(seq_len(nrow(par)), function(h) {
    i <- par[h, 1]; j <- par[h, 2]; r <- max(min(rho[h], 0.999), -0.999); s <- sqrt(1 - r^2)
    a <- c(-Inf, tau[[i]], Inf); b <- c(-Inf, tau[[j]], Inf); z <- expand.grid(a = a, b = b)
    dif <- function(x) { x <- matrix(x, length(a)); x <- x[-1, , drop = FALSE] - x[-nrow(x), , drop = FALSE]; x[, -1, drop = FALSE] - x[, -ncol(x), drop = FALSE] }
    # En los extremos, la acumulada bivariada es 0 o la marginal
    F2 <- ifelse(z$a == -Inf | z$b == -Inf, 0, ifelse(z$a == Inf, stats::pnorm(z$b), ifelse(z$b == Inf, stats::pnorm(z$a), NA)))
    q <- is.na(F2); F2[q] <- pbivnorm::pbivnorm(z$a[q], z$b[q], r)
    f2 <- ifelse(is.finite(z$a) & is.finite(z$b), exp(-(z$a^2 - 2 * r * z$a * z$b + z$b^2) / (2 * s^2)) / (2 * pi * s), 0)
    PI <- pmax(dif(F2), 1e-10); dr <- dif(f2)
    A <- sum(dr^2 / PI)
    # Derivada de cada celda respecto a los umbrales
    B1 <- vapply(seq_len(K[i] - 1), function(k) { t <- tau[[i]][k]; e <- stats::dnorm(t) * diff(stats::pnorm((b - r * t) / s)); sum(dr[k, ] / PI[k, ] * e) - sum(dr[k + 1, ] / PI[k + 1, ] * e) }, 0)
    B2 <- vapply(seq_len(K[j] - 1), function(k) { t <- tau[[j]][k]; e <- stats::dnorm(t) * diff(stats::pnorm((a - r * t) / s)); sum(dr[, k] / PI[, k] * e) - sum(dr[, k + 1] / PI[, k + 1] * e) }, 0)
    as.numeric((dr / PI)[cbind(Y[[i]], Y[[j]])] - IT[[i]] %*% B1 - IT[[j]] %*% B2) / A
  }, numeric(n))
  cbind(do.call(cbind, IT), IR) * w
}

# Medias y covarianzas
influencia_continua <- function(d, w, m) {
  X <- as.matrix(d); w <- w / sum(w); Z <- sweep(X, 2, colSums(X * w)); p <- ncol(X)
  i <- which(lower.tri(diag(p), diag = TRUE), arr.ind = TRUE)
  S <- vapply(seq_len(nrow(i)), function(h) { z <- Z[, i[h, 1]] * Z[, i[h, 2]]; z - sum(z * w) }, numeric(nrow(X)))
  U <- if (m == ncol(S)) S else cbind(Z, S)
  if (ncol(U) != m) cli::cli_abort("lavaan devolvi\u00f3 {m} estad\u00edsticos y esperaba {ncol(U)}.")
  U * w
}
