# Que pregunta de la ENSANUT corresponde a cada variable del Censo
puente_ensanut <- function(d) {
  p <- list(
    pct_viv_internet = quote(internet == "S\u00ed"), pct_viv_computadora = quote(computadora == "S\u00ed"), pct_viv_celular = quote(celular == "S\u00ed"),
    pct_viv_television = quote(television == "S\u00ed"), pct_viv_refrigerador = quote(refrigerador == "S\u00ed"), pct_viv_lavadora = quote(lavadora == "S\u00ed"),
    pct_viv_microondas = quote(microondas == "S\u00ed"), pct_viv_auto = quote(automovil == "S\u00ed" | camioneta == "S\u00ed"), pct_viv_moto = quote(motocicleta == "S\u00ed"),
    pct_viv_un_dormitorio = quote(as.numeric(as.character(cuartos_dormir)) == 1), pct_viv_agua_entubada = quote(agua_entubada != "No tiene agua entubada"),
    pct_viv_piso_tierra = quote(piso == "Tierra"))
  p[vapply(p, function(e) all(all.vars(e) %in% names(d)), TRUE)]
}

# Varianza entre conglomerados por momentos, sin el ruido de entrevistar a pocos hogares
entre_upm <- function(r, g, w) {
  g <- match(g, unique(g)); k <- tabulate(g); m <- as.numeric(rowsum(w * r, g)) / as.numeric(rowsum(w, g))
  dentro <- sum((r - m[g])^2) / max(length(r) - length(k), 1)
  n0 <- (sum(k) - sum(k^2) / sum(k)) / (length(k) - 1)
  c(entre = max((sum(k * (m - sum(k * m) / sum(k))^2) / (length(k) - 1) - dentro) / n0, 0), dentro = dentro)
}

# M\u00ednimos cuadrados ponderados con varianza robusta por conglomerado
minimos <- function(X, y, w, g) {
  q <- qr(X * sqrt(w)); usa <- sort(q$pivot[seq_len(q$rank)]); X <- X[, usa, drop = FALSE]
  A <- solve(crossprod(X, X * w)); b <- drop(A %*% crossprod(X, w * y)); r <- y - drop(X %*% b)
  u <- rowsum(X * (w * r), g); m <- nrow(u)
  list(b = b, V = A %*% crossprod(u) %*% A * m / max(m - 1, 1), r = r, usa = usa)
}

# Modelo por AGEB: contexto del Censo m\u00e1s efectos de estado, municipio y AGEB (REML, por bloques de estado)
# Con el ajuste de Li y Lahiri: con pocas AGEB, la varianza entre ellas no se va a cero y el error no queda corto
modelo_contexto <- function(m, D, Z, ent, mun, ajuste = TRUE) {
  B <- split(seq_along(m), ent); p <- ncol(Z)
  piezas <- function(s) lapply(B, function(i) { V <- s[1] + s[2] * outer(mun[i], mun[i], "==") + diag(s[3] + D[i], length(i)); R <- chol(V); list(i = i, R = R, Vi = chol2inv(R)) })
  ajusta <- function(s, sin = NULL) {
    P <- piezas(s); ZZ <- matrix(0, p, p); Zy <- numeric(p); ld <- 0
    for (b in P) { ViZ <- b$Vi %*% Z[b$i, , drop = FALSE]; ZZ <- ZZ + crossprod(Z[b$i, , drop = FALSE], ViZ); Zy <- Zy + drop(crossprod(ViZ, m[b$i])); ld <- ld + 2 * sum(log(diag(b$R))) }
    F <- chol2inv(chol(ZZ)); be <- drop(F %*% Zy); r <- m - drop(Z %*% be); q <- 0; for (b in P) q <- q + sum(r[b$i] * (b$Vi %*% r[b$i]))
    list(P = P, F = F, b = be, r = r, ll = -.5 * (ld + as.numeric(determinant(ZZ)$modulus) + q))
  }
  v <- stats::var(m); o <- stats::optim(log(c(.1, .2, .3) * v), function(l) { if (any(l > log(v) + 4)) return(1e10); -ajusta(pmax(exp(l), v * 1e-7))$ll - ajuste * l[3] }, control = list(maxit = 200, reltol = 1e-6))
  s <- pmax(exp(o$par), v * 1e-7); s[s < v * 1e-5] <- 0; list(s = s, a = ajusta(s), ajusta = ajusta)
}

prediccion_contexto <- function(f, Zt, ent_t, mun_t, k_t, k, mun, Z) {
  s <- f$s; n <- nrow(Zt); est <- drop(Zt %*% f$a$b); mse <- rep(sum(s), n)
  hechos <- logical(n)
  for (e in names(f$a$P)) {
    b <- f$a$P[[e]]; j <- which(ent_t == e); if (!length(j)) next
    C <- s[1] + s[2] * outer(mun_t[j], mun[b$i], "==") + s[3] * outer(k_t[j], k[b$i], "=="); CV <- C %*% b$Vi
    est[j] <- est[j] + drop(CV %*% f$a$r[b$i]); G <- Zt[j, , drop = FALSE] - CV %*% Z[b$i, , drop = FALSE]
    mse[j] <- mse[j] - rowSums(CV * C) + rowSums((G %*% f$a$F) * G); hechos[j] <- TRUE
  }
  if (any(!hechos)) mse[!hechos] <- mse[!hechos] + rowSums((Zt[!hechos, , drop = FALSE] %*% f$a$F) * Zt[!hechos, , drop = FALSE])
  list(est = est, mse = pmax(mse, 0))
}

#' Estimar por AGEB o por manzana
#'
#' Lleva una variable de la encuesta a las AGEB urbanas, y a las manzanas
#' cuando se necesita, apoyándose en el Censo. Dice qué tan confiable es cada
#' cifra y marca las que no conviene publicar.
#'
#' Hay dos caminos y la función escoge el que permite tu encuesta:
#'
#' * **Con la AGEB de cada entrevista.** En la ENSANUT 2021 a 2024 la clave de
#'   la UPM urbana es la de la AGEB. Se ajusta un modelo por AGEB con las 33
#'   variables de `contextoMX::censo_local()` y efectos de estado, municipio y
#'   AGEB (Fay y Herriot con efectos anidados, por REML ajustado). Las AGEB visitadas
#'   combinan sus entrevistas con el modelo.
#' * **Sin la AGEB**, como en las encuestas del INEGI. Se usan preguntas que
#'   están en la encuesta y en el Censo: `puente` dice cuáles. La regresión
#'   entre hogares se aplica a la composición de cada AGEB.
#'
#' Para bajar a la manzana siempre hace falta `puente`: las diferencias entre
#' manzanas de una misma AGEB se calculan con las diferencias entre hogares
#' de una misma UPM.
#'
#' El `acierto` es la correlación esperada con el valor verdadero en las AGEB
#' sin entrevistas. Con AGEB identificada sale de una validación cruzada; sin
#' ella, de cuánto explica el modelo las diferencias entre UPM. En ambos casos
#' se descuenta el ruido de entrevistar a pocos hogares, y se mide dentro de
#' cada estado, que es donde se comparan las AGEB. Con menos de 0.6 el
#' modelo no distingue bien una AGEB de otra y no conviene publicarlo.
#'
#' Las estimaciones de un modelo se parecen entre sí más que los valores
#' reales: sirven para ubicar dónde es más alto o más bajo, y subestiman la
#' distancia entre los extremos.
#'
#' @param diseno Un diseño de [disenar()]. Para el modelo conviene usar todo
#'   el país, aunque sólo necesites las AGEB de un lugar.
#' @param variable Nombre de la variable. Si es 0/1, lógica o de Sí y No, el
#'   resultado es un porcentaje.
#' @param censo Tabla de `contextoMX::censo_local()` con las AGEB o manzanas
#'   que quieres estimar.
#' @param respuesta Para una variable de varias respuestas, la que se estima.
#' @param ageb Columna del diseño con la clave de AGEB de 13 caracteres. Con
#'   la ENSANUT se reconoce sola. `FALSE` obliga a usar el segundo camino.
#' @param puente Lista con nombre: la variable del Censo y cómo se calcula en
#'   la encuesta, por ejemplo
#'   `list(pct_viv_internet = ~ p4_4 == "Sí")`. Con la ENSANUT se arma sola.
#' @param covariables Variables de `censo` para el primer camino. Por omisión,
#'   todas las que la muestra permite.
#' @param ajustar_a Opcional: tabla de [estimar()] por estado o municipio
#'   (`cve_ent` o `cvegeo`). Las AGEB se corren para que su promedio coincida.
#' @param confianza Nivel de los intervalos.
#' @param mensajes Si es `TRUE`, explica el modelo y su acierto.
#' @return Un data frame por AGEB o manzana con `estimacion`,
#'   `error_estandar`, `cv`, `li`, `ls`, `n_muestra`, `origen`,
#'   `confiabilidad` (de 0 a 1), `precision` y `uso` (`"publicable"`,
#'   `"con reserva"` o `"no publicar"`). Los atributos `"acierto"` y
#'   `"modelo"` traen el detalle.
#' @seealso `contextoMX::mapa_local()` para dibujarlo y [estimar_areas()]
#'   para municipios.
#' @references Fay, R. E. y Herriot, R. A. (1979). Estimates of income for
#'   small places. *Journal of the American Statistical Association*, 74,
#'   269-277. Li, H. y Lahiri, P. (2010). An adjusted maximum likelihood method
#'   for solving small area estimation problems. *Journal of Multivariate
#'   Analysis*, 101, 882-892. Rao, J. N. K. y Molina, I. (2015). *Small Area Estimation*. Wiley.
#' @examplesIf interactive()
#' h <- ensanutMX::apilar_ensanut(2021:2024)
#' d <- disenar(h)
#' iztapalapa <- contextoMX::censo_local("CDMX", "Iztapalapa")
#' e <- estimar_local(d, "internet", iztapalapa)
#' contextoMX::mapa_local(e, titulo = "Hogares con internet")
#' @export
estimar_local <- function(diseno, variable, censo, respuesta = NULL, ageb = NULL, puente = NULL, covariables = NULL,
                          ajustar_a = NULL, confianza = 0.90, mensajes = TRUE) {
  if (!inherits(diseno, "survey.design")) cli::cli_abort("{.arg diseno} debe venir de {.fn disenar}.")
  d <- diseno$variables; a <- attr(diseno, "encuestasMX")
  if (length(variable) != 1 || !variable %in% names(d)) cli::cli_abort("No encontr\u00e9 la variable {.field {variable}} en la encuesta.")
  if (!is.data.frame(censo) || !all(c("cvegeo", "viviendas") %in% names(censo)) || !all(nchar(censo$cvegeo) %in% c(13, 16)))
    cli::cli_abort("{.arg censo} debe venir de {.code contextoMX::censo_local()}.")
  censo <- as.data.frame(censo); manzana <- nchar(censo$cvegeo[1]) == 16
  w <- as.numeric(stats::weights(diseno, "sampling")); y <- d[[variable]]; pct <- FALSE
  if (is.factor(y) || is.character(y)) {
    y <- as.character(y); if (is.null(respuesta) && all(stats::na.omit(y) %in% c("S\u00ed", "No"))) respuesta <- "S\u00ed"
    if (is.null(respuesta) || !respuesta %in% y) { txt <- y_lista(utils::head(unique(stats::na.omit(y)), 8)); cli::cli_abort(c("Dime qu\u00e9 respuesta de {.field {variable}} quieres con {.arg respuesta}.", "i" = "Las hay: {txt}.")) }
    y <- as.numeric(y == respuesta)
  }
  y <- if (is.logical(y)) as.numeric(y) else numero_seguro(y, variable); if (all(y %in% c(0, 1, NA))) { y <- 100 * y; pct <- TRUE }
  upm <- as.character(diseno$cluster[[1]])
  if (is.null(ageb) && identical(a$encuesta, "ensanut") && "upm" %in% names(d)) ageb <- "upm"
  clave <- if (is.character(ageb)) { if (!ageb %in% names(d)) cli::cli_abort("No encontr\u00e9 la columna {.field {ageb}}."); sub("^.*([0-9]{9}[0-9A-Z]{4})$", "\\1", as.character(d[[ageb]])) }
  pu <- if (!is.null(puente)) puente else if (identical(a$encuesta, "ensanut")) puente_ensanut(d)
  X <- NULL
  if (length(pu)) {
    mal <- setdiff(names(pu), names(censo)); if (length(mal) || is.null(names(pu))) { txt <- y_lista(mal); cli::cli_abort(c("Estas variables del puente no est\u00e1n en {.arg censo}: {txt}.", "i" = "Los nombres deben ser los de {.code contextoMX::censo_local()}.")) }
    X <- vapply(names(pu), function(k) { e <- pu[[k]]; if (inherits(e, "formula")) e <- e[[length(e)]]; v <- eval(e, d, parent.frame(3)); if (is.logical(v)) 100 * v else as.numeric(v) }, numeric(nrow(d)))
    fuera <- if (variable %in% unlist(lapply(pu, all.vars))) names(pu)[vapply(pu, function(e) variable %in% all.vars(e), TRUE)]
    X <- X[, !colnames(X) %in% fuera & apply(X, 2, function(v) isTRUE(stats::sd(v, na.rm = TRUE) > 0)), drop = FALSE]
  } else fuera <- NULL
  if (manzana && is.null(X)) cli::cli_abort(c("Para llegar a la manzana necesito {.arg puente}: qu\u00e9 preguntas de la encuesta est\u00e1n tambi\u00e9n en el Censo.", "i" = "Por AGEB s\u00ed puedo: usa {.code censo_local(nivel = \"ageb\")}."))
  # La tabla por AGEB sobre la que se predice: la que diste, o la del Censo para las AGEB de tus manzanas
  nec <- !is.null(clave) || manzana
  if (nec) necesita("contextoMX")
  C <- if (manzana) { q <- contextoMX::censo_local(municipio = unique(substr(censo$cvegeo, 1, 5)), mensajes = FALSE); q[q$cvegeo %in% substr(censo$cvegeo, 1, 13), ] } else censo
  C <- C[!is.na(C$viviendas) & C$viviendas > 0, ]
  if (!is.null(clave)) {
    ok <- !is.na(y) & !is.na(w) & w > 0 & grepl("^[0-9]{9}[0-9A-Z]{4}$", clave)
    cen <- contextoMX::censo_local(unique(substr(clave[ok], 1, 2)), mensajes = FALSE); ok <- ok & clave %in% cen$cvegeo
    if (length(unique(clave[ok])) < 30) { if (is.character(ageb) && is.null(X)) cli::cli_abort("Menos de 30 AGEB de {.field {ageb}} est\u00e1n en el Censo: no alcanza para un modelo."); clave <- NULL }
  }
  if (is.null(clave) && is.null(X)) cli::cli_abort(c("Esta encuesta no dice la AGEB de cada entrevista.", "i" = "Usa {.arg puente} para indicar qu\u00e9 preguntas est\u00e1n tambi\u00e9n en el Censo."))
  info <- list()
  if (!is.null(clave)) {
    k <- clave[ok]; g <- match(k, uk <- unique(k)); ww <- w[ok]; yy <- y[ok]; n <- tabulate(g)
    sw <- as.numeric(rowsum(ww, g)); m <- as.numeric(rowsum(ww * yy, g)) / sw; s2 <- sum((yy - m[g])^2) / (length(yy) - length(uk)); D <- s2 * as.numeric(rowsum(ww^2, g)) / sw^2
    todas <- setdiff(names(cen), c("cvegeo", "cve_ent", "cvegeo_mun", "cvegeo_ageb", "poblacion", "viviendas"))
    cv <- if (is.null(covariables)) todas else covariables
    mal <- setdiff(cv, names(cen)); if (length(mal)) { txt <- y_lista(mal); cli::cli_abort("Estas covariables no est\u00e1n en el Censo: {txt}.") }
    Z <- as.matrix(cen[match(uk, cen$cvegeo), cv]); Zt <- as.matrix(C[, cv])
    med <- apply(Z, 2, stats::median, na.rm = TRUE); for (j in seq_along(cv)) { Z[is.na(Z[, j]), j] <- med[j]; Zt[is.na(Zt[, j]), j] <- med[j] }
    ds <- apply(Z, 2, stats::sd); Z <- Z[, ds > 0, drop = FALSE]; Zt <- Zt[, ds > 0, drop = FALSE]; med <- colMeans(Z); ds <- ds[ds > 0]
    # Fuera de lo que vio la muestra no se extrapola
    for (j in seq_len(ncol(Z))) Zt[, j] <- pmin(pmax(Zt[, j], min(Z[, j])), max(Z[, j]))
    Z <- scale(Z, med, ds); Zt <- scale(Zt, med, ds)
    tope <- max(2, floor(length(uk) / 12)); if (ncol(Z) > tope) { r <- abs(stats::cor(Z, m)); el <- order(-r)[seq_len(tope)]; Z <- Z[, el, drop = FALSE]; Zt <- Zt[, el, drop = FALSE] }
    q <- qr(cbind(1, Z)); el <- setdiff(sort(q$pivot[seq_len(q$rank)]), 1) - 1; Z <- cbind(1, Z[, el, drop = FALSE]); Zt <- cbind(1, Zt[, el, drop = FALSE])
    ent <- substr(uk, 1, 2); mun <- substr(uk, 1, 5); f <- modelo_contexto(m, D, Z, ent, mun)
    pr <- prediccion_contexto(f, Zt, substr(C$cvegeo, 1, 2), substr(C$cvegeo, 1, 5), C$cvegeo, uk, mun, Z)
    # Validaci\u00f3n cruzada: cada AGEB se predice sin sus entrevistas
    pliegue <- (rank(vapply(uk, function(z) sum(utf8ToInt(z) * (7 + seq_len(nchar(z)) * 31) %% 997), 0), ties.method = "first") %% 10) + 1; pc <- numeric(length(uk))
    for (i in 1:10) { te <- pliegue == i; fi <- list(s = f$s); sub <- which(!te); fi$a <- ajuste_fijo(m[sub], D[sub], Z[sub, , drop = FALSE], ent[sub], mun[sub], f$s); pc[te] <- prediccion_contexto(fi, Z[te, , drop = FALSE], ent[te], mun[te], uk[te], uk[sub], mun[sub], Z[sub, , drop = FALSE])$est }
    # Se mide dentro de cada estado: adivinar que dos estados difieren no ayuda a distinguir sus AGEB
    ie <- match(ent, unique(ent)); ne <- tabulate(ie); den <- length(m) - length(ne); dm <- m - (as.numeric(rowsum(m, ie)) / ne)[ie]; dp <- pc - (as.numeric(rowsum(pc, ie)) / ne)[ie]
    vt <- sum(dm^2) / den - mean(D); acierto <- if (vt > 0 && stats::sd(pc) > 0) max(0, min(1, sum(dm * dp) / den / sqrt(sum(dp^2) / den * vt))) else 0
    C$.e <- pr$est; C$.v <- pr$mse; C$.n <- n[match(C$cvegeo, uk)]
    info <- list(camino = "contexto", covariables = colnames(Z)[-1], agebs = length(uk), hogares = length(yy), varianzas = stats::setNames(f$s, c("estado", "municipio", "ageb")))
  } else {
    ok <- !is.na(y) & !is.na(w) & w > 0 & stats::complete.cases(X)
    if (length(unique(upm[ok])) < ncol(X) + 10) cli::cli_abort("Hay muy pocas UPM para este modelo: usa menos variables en {.arg puente} o m\u00e1s muestra.")
    f <- minimos(cbind(1, X[ok, , drop = FALSE]), y[ok], w[ok], upm[ok]); u1 <- entre_upm(f$r, upm[ok], w[ok]); edo <- if ("cve_ent" %in% names(d)) d$cve_ent else if ("entidad" %in% names(d)) d$entidad else NULL
    edo <- if (is.null(edo) || anyNA(edo[ok])) rep(1L, sum(ok)) else match(as.character(edo[ok]), unique(as.character(edo[ok])))
    y0 <- y[ok] - (as.numeric(rowsum(w[ok] * y[ok], edo)) / as.numeric(rowsum(w[ok], edo)))[edo]; u0 <- entre_upm(y0, upm[ok], w[ok])
    Zt <- cbind(1, as.matrix(C[, colnames(X)]))[, f$usa, drop = FALSE]
    C$.e <- drop(Zt %*% f$b); C$.v <- u1[[1]] + rowSums((Zt %*% f$V) * Zt); C$.n <- NA_integer_
    vt <- u0[[1]]; acierto <- if (vt > 0) sqrt(max(0, 1 - u1[[1]] / vt)) else 0; s2 <- u1[[2]]
    info <- list(camino = "puente", covariables = colnames(X), upm = length(unique(upm[ok])), hogares = sum(ok), varianzas = c(entre_upm = u1[[1]]))
  }
  C$.o <- ifelse(is.na(C$.n), "modelo", "encuesta y modelo")
  if (!is.null(ajustar_a)) {
    kk <- intersect(c("cvegeo", "cve_mun", "cve_ent"), names(ajustar_a))[1]; if (is.na(kk) || !"estimacion" %in% names(ajustar_a)) cli::cli_abort("{.arg ajustar_a} debe tener {.field estimacion} y {.field cvegeo} o {.field cve_ent}, como la salida de {.fn estimar}.")
    ka <- as.character(ajustar_a[[kk]]); l <- max(nchar(ka)); ka <- gsub(" ", "0", formatC(ka, width = if (l <= 2) 2 else 5)); z <- substr(C$cvegeo, 1, nchar(ka[1])); s <- !is.na(C$.e)
    pro <- tapply(C$.e[s] * C$viviendas[s], z[s], sum) / tapply(C$viviendas[s], z[s], sum); co <- ajustar_a$estimacion[match(names(pro), ka)] - pro; co[is.na(co)] <- 0; C$.e <- C$.e + as.numeric(co[z])
  }
  if (manzana) {
    # Dentro de cada AGEB, las manzanas se separan seg\u00fan lo que distingue a los hogares de una misma UPM
    g <- if (!is.null(clave)) clave else upm; ok <- !is.na(y) & !is.na(w) & w > 0 & stats::complete.cases(X) & !is.na(g); g <- match(g[ok], unique(g[ok])); W <- w[ok]
    cen0 <- function(v) v - (rowsum(W * v, g) / as.numeric(rowsum(W, g)))[g, , drop = FALSE]
    f <- minimos(cen0(X[ok, , drop = FALSE]), drop(cen0(cbind(y[ok]))), W, g); s2 <- sum(f$r^2) / (length(f$r) - max(g)); cv <- colnames(X)[f$usa]
    M <- censo; ma <- substr(M$cvegeo, 1, 13); Zm <- as.matrix(M[, cv]); s <- stats::complete.cases(Zm) & !is.na(M$viviendas); i <- match(ma, unique(ma))
    md <- rowsum(Zm[s, , drop = FALSE] * M$viviendas[s], i[s]) / as.numeric(rowsum(M$viviendas[s], i[s])); dz <- Zm - md[match(i, as.integer(rownames(md))), , drop = FALSE]
    j <- match(ma, C$cvegeo); M$.e <- C$.e[j] + drop(dz %*% f$b); M$.v <- C$.v[j] + rowSums((dz %*% f$V) * dz) + s2 / M$viviendas; M$.n <- C$.n[j]; M$.o <- C$.o[j]; M$.e[!s] <- NA
    # Var\u00eda la AGEB y adem\u00e1s la manzana
    vt <- vt + stats::weighted.mean(rowSums(dz * rep(f$b, each = nrow(dz)))[s]^2 + s2 / M$viviendas[s], M$viviendas[s]); C <- M
  } else C <- merge(censo["cvegeo"], C, by = "cvegeo", all.x = TRUE)
  e <- C$.e; se <- sqrt(C$.v); z <- stats::qnorm(1 - (1 - confianza) / 2)
  if (pct) e <- pmin(pmax(e, 0), 100) else if (min(y, na.rm = TRUE) >= 0) e <- pmax(e, 0)
  conf <- sqrt(pmax(0, 1 - C$.v / vt)); solo <- C$.o == "modelo"; conf[which(solo)] <- pmin(conf[which(solo)], acierto)
  li <- e - z * se; ls <- e + z * se; if (pct) { li <- pmax(li, 0); ls <- pmin(ls, 100) }
  o <- data.frame(cvegeo = C$cvegeo, cve_ent = substr(C$cvegeo, 1, 2), cvegeo_mun = substr(C$cvegeo, 1, 5), viviendas = C$viviendas, estimacion = e, error_estandar = se, cv = 100 * se / abs(e), li = li, ls = ls,
                  n_muestra = ifelse(is.na(C$.n), 0L, C$.n), origen = C$.o, confiabilidad = round(conf, 2))
  o$precision <- calificar(ifelse(is.na(e), NA, ifelse(e == 0, Inf, o$cv)))
  o$uso <- ifelse(is.na(e), "sin dato", ifelse(conf >= .8, "publicable", ifelse(conf >= .6, "con reserva", "no publicar")))
  o[is.na(e), c("origen", "error_estandar", "li", "ls", "cv")] <- NA
  attr(o, "acierto") <- acierto; attr(o, "modelo") <- info; attr(o, "porcentaje") <- pct
  if (isTRUE(mensajes)) {
    txt <- if (info$camino == "contexto") paste0("Modelo con ", num(info$hogares), " entrevistas en ", num(info$agebs), " AGEB y ", length(info$covariables), " variables del Censo.")
      else paste0("Modelo con ", num(info$hogares), " entrevistas en ", num(info$upm), " UPM y ", length(info$covariables), " preguntas que tambi\u00e9n est\u00e1n en el Censo.")
    avisar(TRUE, "v" = "{txt}")
    txt <- paste0("Acierto esperado en AGEB sin entrevistas: ", formatC(acierto, format = "f", digits = 2), if (acierto >= .8) ". Distingue bien unas de otras." else if (acierto >= .6) ". \u00datil para ubicar zonas, no para comparar dos AGEB cercanas." else ". No distingue bien unas de otras: esta variable depende de cosas que el Censo no mide.")
    avisar(TRUE, if (acierto >= .6) c("i" = "{txt}") else c("!" = "{txt}"))
    u <- table(factor(o$uso, c("publicable", "con reserva", "no publicar"))); txt <- paste0(num(nrow(o)), if (manzana) " manzanas: " else " AGEB: ", num(u[[1]]), " publicables, ", num(u[[2]]), " con reserva y ", num(u[[3]]), " que no conviene publicar.")
    avisar(TRUE, "i" = "{txt}")
  }
  o
}

ajuste_fijo <- function(m, D, Z, ent, mun, s) {
  p <- ncol(Z); ZZ <- matrix(0, p, p); Zy <- numeric(p); P <- list()
  for (e in unique(ent)) { i <- which(ent == e); Vi <- chol2inv(chol(s[1] + s[2] * outer(mun[i], mun[i], "==") + diag(s[3] + D[i], length(i)))); P[[e]] <- list(i = i, Vi = Vi); A <- Vi %*% Z[i, , drop = FALSE]; ZZ <- ZZ + crossprod(Z[i, , drop = FALSE], A); Zy <- Zy + drop(crossprod(A, m[i])) }
  F <- solve(ZZ); b <- drop(F %*% Zy); list(P = P, F = F, b = b, r = m - drop(Z %*% b))
}
