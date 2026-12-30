#' Márgenes de población para calibrar
#'
#' La población de 18 años o más de México por sexo, grupo de edad,
#' escolaridad y tamaño de localidad, estimada con la Encuesta Intercensal
#' 2025. Son los objetivos que usa [calibrar()] para que una muestra
#' represente al país o a uno o varios estados.
#'
#' @param estado Opcional: estados (en cualquier forma que acepte
#'   territorioMX). Con `NULL`, todo el país.
#' @param variables Opcional: cuáles de `"sexo"`, `"edad"`, `"escolaridad"` y
#'   `"tamano_localidad"`.
#' @return Un data frame con `variable`, `categoria`, `total` y `pct`.
#' @examples
#' margenes_mx()
#' margenes_mx("CDMX", variables = c("sexo", "edad"))
#' @export
margenes_mx <- function(estado = NULL, variables = NULL) {
  m <- encuestasMX::margenes_poblacion
  if (!is.null(estado)) {
    necesita("territorioMX")
    e <- territorioMX::as_cve_ent(estado)
    if (anyNA(e)) cli::cli_abort("No reconozco estos estados: {y_lista(estado[is.na(e)])}.")
    m <- m[m$cve_ent %in% e, ]
  }
  if (!is.null(variables)) {
    malas <- setdiff(variables, unique(m$variable))
    if (length(malas)) cli::cli_abort("No hay m\u00e1rgenes de {y_lista(malas)}. Hay: {y_lista(unique(m$variable))}.")
    m <- m[m$variable %in% variables, ]
  }
  orden <- unique(m[, c("variable", "categoria")])
  out <- stats::aggregate(total ~ variable + categoria, m, sum)
  out <- out[order(match(paste(out$variable, out$categoria), paste(orden$variable, orden$categoria))), ]
  out$pct <- round(100 * out$total / stats::ave(out$total, out$variable, FUN = sum), 2)
  rownames(out) <- NULL
  out
}

#' Grupos de edad de los márgenes
#'
#' Convierte la edad en años en los grupos de [margenes_mx()]: 18 a 29, 30 a
#' 44, 45 a 59 y 60 y más. Las personas menores de 18 quedan en `NA`.
#'
#' @param edad Edad en años.
#' @return Un factor.
#' @examples
#' grupos_edad(c(17, 18, 35, 59, 80))
#' @export
grupos_edad <- function(edad) {
  edad <- suppressWarnings(as.numeric(edad))
  factor(as.character(cut(edad, c(17, 29, 44, 59, Inf), labels = c("18 a 29", "30 a 44", "45 a 59", "60 y m\u00e1s"))),
         levels = c("18 a 29", "30 a 44", "45 a 59", "60 y m\u00e1s"))
}

#' Calibrar una muestra a la población (raking)
#'
#' Calcula pesos para que la muestra reproduzca, a la vez, la composición de
#' la población en varias variables: sexo, edad, escolaridad, región o las que
#' indiques. Es el procedimiento estándar para encuestas en línea o por
#' teléfono, cuyos participantes no se eligieron al azar, y también para
#' ajustar encuestas probabilísticas con no respuesta.
#'
#' El método es el raking (ajuste proporcional iterativo): ajusta los pesos
#' hasta que cuadre la primera variable, luego la segunda, y repite hasta que
#' todas cuadran a la vez. Con `limites` alterna el raking con el recorte de
#' los pesos extremos, que cuestan precisión, hasta cumplir las dos cosas. Si
#' los límites son tan estrechos que no se puede, respeta los límites y avisa
#' cuánto faltó para llegar al objetivo.
#'
#' @param datos Un data frame con una fila por persona entrevistada.
#' @param margenes Objetivos: un data frame con `variable`, `categoria` y
#'   `total` (o `pct`), como el de [margenes_mx()]. Los nombres de `variable`
#'   deben ser columnas de `datos`, y sus valores, las categorías.
#' @param peso Opcional: columna con pesos iniciales (por ejemplo, de
#'   [ponderar_propension()] o el factor de una encuesta). Por omisión, 1.
#' @param limites Opcional: pesos mínimo y máximo relativos al peso
#'   promedio, por ejemplo `c(0.2, 5)`.
#' @param nombre Nombre de la columna de pesos que se agrega.
#' @param mensajes Si es `TRUE`, resume el resultado.
#' @return `datos` con la columna de pesos, que suma el total de la
#'   población. El atributo `"calibracion"` trae la comparación entre la
#'   muestra, la muestra ponderada y el objetivo, y el atributo `"diseno"` un
#'   diseño del paquete survey con errores estándar que toman en cuenta la
#'   calibración.
#' @examples
#' set.seed(1)
#' panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 500, TRUE, c(.4, .6)),
#'                     edad = grupos_edad(sample(18:80, 500, TRUE, prob = exp(-(18:80) / 25))))
#' x <- calibrar(panel, margenes_mx(variables = c("sexo", "edad")))
#' attr(x, "calibracion")
#' @export
calibrar <- function(datos, margenes, peso = NULL, limites = NULL, nombre = "peso", mensajes = TRUE) {
  if (!all(c("variable", "categoria") %in% names(margenes)) || !any(c("total", "pct") %in% names(margenes)))
    cli::cli_abort("{.arg margenes} debe tener {.field variable}, {.field categoria} y {.field total} o {.field pct}.")
  vars <- unique(margenes$variable)
  faltan <- setdiff(vars, names(datos))
  if (length(faltan)) cli::cli_abort("Tus datos no tienen las columnas {y_lista(faltan)}.")
  if (!"total" %in% names(margenes)) {
    suma <- tapply(margenes$pct, margenes$variable, sum)
    if (anyNA(suma) || any(abs(suma - 100) > 1)) {
      txt <- y_lista(paste0(names(suma), " (", round(suma, 1), ")"))
      cli::cli_abort(c("{.field pct} debe sumar 100 en cada variable y suma: {txt}.", "i" = "Si son proporciones de 0 a 1, multipl\u00edcalas por 100."))
    }
    margenes$total <- margenes$pct / 100 * nrow(datos)
  }
  if (!is.numeric(margenes$total) || anyNA(margenes$total) || any(margenes$total <= 0)) cli::cli_abort("Los m\u00e1rgenes deben ser n\u00fameros positivos, sin vac\u00edos.")
  w0 <- if (is.null(peso)) rep(1, nrow(datos)) else numero_seguro(datos[[peso]], peso)
  if (anyNA(w0) || any(w0 <= 0)) cli::cli_abort("Los pesos iniciales deben ser positivos y sin {.code NA}.")
  df <- data.frame(.w0 = w0)
  pob <- list(); fs <- list()
  for (v in vars) {
    obj <- margenes[margenes$variable == v, ]
    x <- as.character(datos[[v]])
    if (anyNA(x)) cli::cli_abort(c("La variable {.field {v}} tiene {sum(is.na(x))} casos sin dato.",
                                   "i" = "Imp\u00fatalos o qu\u00edtalos antes: el raking necesita la categor\u00eda de cada persona."))
    sobran <- setdiff(unique(x), obj$categoria)
    if (length(sobran)) cli::cli_abort(c("Estas categor\u00edas de {.field {v}} no est\u00e1n en los m\u00e1rgenes: {y_lista(sobran)}.",
                                         "i" = "Los m\u00e1rgenes usan: {y_lista(obj$categoria)}."))
    vacias <- setdiff(obj$categoria, unique(x))
    if (length(vacias)) cli::cli_abort(c("Nadie en la muestra est\u00e1 en {y_lista(vacias)} ({v}).",
                                         "i" = "No se puede ponderar una categor\u00eda sin casos: j\u00fantala con otra en los datos y en los m\u00e1rgenes."))
    tot <- obj$total
    if (length(fs)) tot <- tot / sum(tot) * sum(pob[[1]]$Freq)
    df[[v]] <- factor(x, levels = obj$categoria)
    pob[[v]] <- data.frame(factor(obj$categoria, levels = obj$categoria), Freq = tot)
    names(pob[[v]])[1] <- v
    fs[[v]] <- stats::as.formula(paste0("~`", v, "`"))
  }
  sin_converger <- FALSE
  rastrillar <- function(base) {
    df$.w0 <- base
    withCallingHandlers(
      survey::rake(survey::svydesign(ids = ~1, weights = ~.w0, data = df), sample.margins = unname(fs), population.margins = unname(pob),
                   control = list(maxit = 100, epsilon = 1e-7, verbose = FALSE)),
      warning = function(w) if (grepl("converge", conditionMessage(w))) { sin_converger <<- TRUE; invokeRestart("muffleWarning") })
  }
  dr <- rastrillar(w0)
  if (sin_converger) cli::cli_warn("El raking no convergi\u00f3 en 100 vueltas: revisa categor\u00edas con muy pocos casos o m\u00e1rgenes que se contradicen.")
  recortados <- 0
  if (!is.null(limites)) {
    if (length(limites) != 2 || !is.numeric(limites) || limites[1] >= 1 || limites[2] <= 1 || limites[1] < 0)
      cli::cli_abort("{.arg limites} debe tener un m\u00ednimo menor a 1 y un m\u00e1ximo mayor a 1, por ejemplo {.code c(0.2, 5)}.")
    w <- as.numeric(stats::weights(dr))
    piso <- limites[1] * mean(w); techo <- limites[2] * mean(w)
    recortados <- sum(w < piso | w > techo)
    # Alterna recorte y raking hasta que los pesos cumplen los límites y los márgenes a la vez
    vuelta <- 0
    while (any(w < piso * (1 - 1e-4) | w > techo * (1 + 1e-4)) && vuelta < 200) {
      dr <- rastrillar(pmin(pmax(w, piso), techo))
      w <- as.numeric(stats::weights(dr)); vuelta <- vuelta + 1
    }
    if (any(w < piso * (1 - 1e-4) | w > techo * (1 + 1e-4)))
    {
      df$.w0 <- acotar(w, piso, techo)
      dr <- survey::svydesign(ids = ~1, weights = ~.w0, data = df)
    }
  }
  w <- as.numeric(stats::weights(dr))
  datos[[nombre]] <- w
  comp <- composicion(df, vars, w, pob)
  ne <- tamano_efectivo(w)
  attr(datos, "calibracion") <- comp
  attr(datos, "diseno") <- dr
  if (isTRUE(mensajes)) {
    if (!is.null(attr(datos, "encuestasMX"))) avisar(TRUE, "!" = "Esta tabla es de una encuesta con UPM y estratos, pero {.fn disenar_calibrado} no los toma en cuenta: el error saldr\u00eda m\u00e1s chico de lo que es.")
    txt <- paste0("Calibr\u00e9 ", num(nrow(datos)), " casos a ", length(vars), pl(length(vars), " variable", " variables"), " (",
                  y_lista(vars), "); los pesos suman ", num(round(sum(w))), ".")
    avisar(TRUE, "v" = "{txt}")
    err <- max(abs(comp$pct_ponderado - comp$pct_objetivo))
    if (err > 0.5) avisar(TRUE, "!" = "Algunas categor\u00edas quedaron a m\u00e1s de 0.5 puntos del objetivo (m\u00e1ximo {round(err, 1)}): los l\u00edmites son muy estrechos para esta muestra.")
    txt <- paste0("Tama\u00f1o de muestra efectivo: ", num(round(ne)), " de ", num(nrow(datos)), " (efecto de dise\u00f1o ", format(round(nrow(datos) / ne, 2), nsmall = 2),
                  "). Peso m\u00e1ximo: ", round(max(w) / mean(w), 1), " veces el promedio.")
    avisar(TRUE, "i" = "{txt}")
    if (recortados) avisar(TRUE, "i" = "Recort\u00e9 {recortados} {if (recortados == 1) 'peso extremo' else 'pesos extremos'} a los l\u00edmites indicados.")
    peor <- comp[which.max(abs(comp$pct_muestra - comp$pct_objetivo)), ]
    txt <- paste0("La mayor correcci\u00f3n fue en ", peor$variable, " = ", peor$categoria, ": ", round(peor$pct_muestra, 1),
                  " % en la muestra contra ", round(peor$pct_objetivo, 1), " % en la poblaci\u00f3n.")
    avisar(TRUE, "i" = "{txt}")
  }
  datos
}

# Recorta los pesos y reparte la diferencia entre los que no están en el límite, sin cambiar la suma
acotar <- function(w, piso, techo) {
  total <- sum(w)
  for (i in 1:500) {
    w <- pmin(pmax(w, piso), techo)
    falta <- total - sum(w)
    if (abs(falta) < 1e-9 * total) break
    libres <- if (falta > 0) w < techo else w > piso
    w[libres] <- w[libres] * (1 + falta / sum(w[libres]))
  }
  pmin(pmax(w, piso), techo)
}

composicion <- function(df, vars, w, pob) {
  do.call(rbind, lapply(vars, function(v) {
    x <- df[[v]]; obj <- pob[[v]]
    data.frame(variable = v, categoria = levels(x),
               pct_muestra = as.numeric(100 * prop.table(table(x))),
               pct_ponderado = as.numeric(100 * tapply(w, x, sum, default = 0) / sum(w[!is.na(x)])),
               pct_objetivo = 100 * obj$Freq / sum(obj$Freq))
  }))
}

#' Comparar la composición de una muestra con la población
#'
#' Muestra, para cada variable de los márgenes, qué porcentaje hay en la
#' muestra sin ponderar, con un peso dado y en la población. Úsalo antes de
#' calibrar para ver qué tan sesgada viene la muestra, y después para
#' revisar el resultado.
#'
#' @inheritParams calibrar
#' @param peso Opcional: columna de pesos.
#' @return Un data frame con `pct_muestra`, `pct_ponderado`, `pct_objetivo` y
#'   `diferencia` (ponderado menos objetivo, en puntos).
#' @examples
#' set.seed(1)
#' panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 300, TRUE, c(.35, .65)))
#' comparar_composicion(panel, margenes_mx(variables = "sexo"))
#' @export
comparar_composicion <- function(datos, margenes, peso = NULL) {
  vars <- unique(margenes$variable)
  faltan <- setdiff(vars, names(datos))
  if (length(faltan)) cli::cli_abort("Tus datos no tienen las columnas {y_lista(faltan)}.")
  if (!"total" %in% names(margenes)) margenes$total <- margenes$pct
  w <- if (is.null(peso)) rep(1, nrow(datos)) else numero_seguro(datos[[peso]], peso)
  if (anyNA(w) || any(w < 0)) cli::cli_abort("Los pesos no pueden estar vac\u00edos ni ser negativos.")
  df <- data.frame(row.names = seq_len(nrow(datos))); pob <- list()
  for (v in vars) {
    obj <- margenes[margenes$variable == v, ]
    df[[v]] <- factor(as.character(datos[[v]]), levels = obj$categoria)
    sobran <- setdiff(stats::na.omit(unique(as.character(datos[[v]]))), obj$categoria); n <- sum(is.na(df[[v]]))
    if (length(sobran)) { txt <- y_lista(sobran); cli::cli_warn("Estas categor\u00edas de {.field {v}} no est\u00e1n en los m\u00e1rgenes y quedan fuera: {txt}.") }
    if (n) cli::cli_inform(c("!" = "{n} caso{if (n == 1) '' else 's'} sin categor\u00eda v\u00e1lida en {.field {v}}: los porcentajes son sobre el resto."))
    pob[[v]] <- data.frame(obj$categoria, Freq = obj$total)
  }
  out <- composicion(df, vars, w, pob)
  out$diferencia <- out$pct_ponderado - out$pct_objetivo
  out[, 3:6] <- round(out[, 3:6], 2)
  out
}

#' Tamaño de muestra efectivo
#'
#' El número de casos independientes que "valen" tus datos después de
#' ponderar, según la fórmula de Kish: (suma de pesos)² / suma de pesos².
#' Pesos muy desiguales reducen la precisión aunque corrijan el sesgo.
#'
#' @param pesos Vector de pesos.
#' @return Un número. Su atributo `"efecto_diseno"` es n / n efectivo.
#' @examples
#' tamano_efectivo(c(1, 1, 1, 1))
#' tamano_efectivo(c(0.5, 0.5, 2, 4))
#' @export
tamano_efectivo <- function(pesos) {
  pesos <- numero_seguro(pesos, "pesos")
  if (!length(pesos) || anyNA(pesos) || any(pesos < 0)) cli::cli_abort("Los pesos no pueden estar vac\u00edos ni ser negativos.")
  ne <- sum(pesos)^2 / sum(pesos^2)
  structure(ne, efecto_diseno = length(pesos) / ne)
}

#' Ponderar por propensión con una muestra de referencia
#'
#' Estima, con una regresión logística, la probabilidad de que una persona
#' con ciertas características esté en tu panel y no en una muestra
#' probabilística de referencia (como la ENIGH, la ENOE o la Intercensal), y
#' da a cada panelista un peso inverso a esa propensión. Corrige diferencias
#' en combinaciones de variables que el raking por márgenes no ve. Es común
#' calibrar después ([calibrar()] con `peso = "peso_propension"`).
#'
#' @param panel Data frame del panel (muestra no probabilística).
#' @param referencia Data frame de la muestra de referencia, con las mismas
#'   variables.
#' @param variables Variables explicativas, presentes en ambas tablas.
#' @param peso_referencia Columna de `referencia` con su factor de expansión.
#' @param nombre Nombre de la columna de pesos que se agrega al panel.
#' @param mensajes Si es `TRUE`, resume el resultado.
#' @return `panel` con la columna de pesos, que suma el total de la
#'   referencia. El atributo `"modelo"` trae la regresión.
#' @examples
#' set.seed(2)
#' pob <- data.frame(edad = sample(18:80, 4000, TRUE), urbano = rbinom(4000, 1, .7))
#' ref <- pob[sample(4000, 800), ]; ref$factor <- 4000 / 800
#' p <- plogis(-3 + 0.04 * (60 - pob$edad) + 1.2 * pob$urbano)
#' panel <- pob[rbinom(4000, 1, p) == 1, ]
#' x <- ponderar_propension(panel, ref, c("edad", "urbano"), "factor")
#' @export
ponderar_propension <- function(panel, referencia, variables, peso_referencia, nombre = "peso_propension", mensajes = TRUE) {
  for (v in variables) {
    if (!v %in% names(panel)) cli::cli_abort("El panel no tiene la variable {.field {v}}.")
    if (!v %in% names(referencia)) cli::cli_abort("La referencia no tiene la variable {.field {v}}.")
  }
  if (!peso_referencia %in% names(referencia)) cli::cli_abort("La referencia no tiene la columna {.field {peso_referencia}}.")
  a <- panel[, variables, drop = FALSE]; b <- referencia[, variables, drop = FALSE]
  for (v in variables) if (is.character(a[[v]]) || is.factor(a[[v]]) || is.character(b[[v]]) || is.factor(b[[v]])) {
    sobran <- setdiff(unique(as.character(a[[v]])), unique(as.character(b[[v]])))
    if (length(sobran)) cli::cli_abort("Categor\u00edas de {.field {v}} que no existen en la referencia: {y_lista(sobran)}.")
    niv <- unique(c(as.character(b[[v]]), as.character(a[[v]])))
    a[[v]] <- factor(a[[v]], levels = niv); b[[v]] <- factor(b[[v]], levels = niv)
  }
  wr <- numero_seguro(referencia[[peso_referencia]], peso_referencia)
  if (anyNA(wr) || any(wr <= 0)) cli::cli_abort("{.field {peso_referencia}} debe ser positivo y sin vac\u00edos en la referencia.")
  junto <- rbind(cbind(a, .en_panel = 1, .w = 1), cbind(b, .en_panel = 0, .w = wr * nrow(panel) / sum(wr)))
  if (anyNA(junto[, variables])) cli::cli_abort("Hay valores sin dato en las variables explicativas.")
  f <- stats::as.formula(paste(".en_panel ~", paste0("`", variables, "`", collapse = " + ")))
  mod <- suppressWarnings(stats::glm(f, data = junto, weights = .w, family = stats::quasibinomial()))
  pr <- stats::predict(mod, newdata = a, type = "response")
  pr <- pmin(pmax(pr, 1e-4), 1 - 1e-4)
  w <- (1 - pr) / pr
  w <- w / sum(w) * sum(wr)
  panel[[nombre]] <- as.numeric(w)
  attr(panel, "modelo") <- mod
  if (isTRUE(mensajes)) {
    ne <- tamano_efectivo(w)
    txt <- paste0("Pesos por propensi\u00f3n para ", num(nrow(panel)), " panelistas con ", y_lista(variables), "; suman ", num(round(sum(w))), ".")
    avisar(TRUE, "v" = "{txt}")
    txt <- paste0("Tama\u00f1o de muestra efectivo: ", num(round(ne)), " (efecto de dise\u00f1o ", format(round(nrow(panel) / ne, 2), nsmall = 2),
                  "). Peso m\u00e1ximo: ", round(max(w) / mean(w), 1), " veces el promedio.")
    avisar(TRUE, "i" = "{txt}")
    if (max(w) / mean(w) > 10) avisar(TRUE, "!" = "Hay pesos muy grandes: grupos casi ausentes del panel. Considera {.code calibrar(limites = ...)}.")
  }
  panel
}

#' Diseño de una muestra calibrada
#'
#' Devuelve el diseño del paquete survey que guardó [calibrar()], para usar
#' [estimar()] con errores estándar que reconocen la calibración.
#'
#' @param datos Salida de [calibrar()].
#' @return Un objeto `survey.design`.
#' @examples
#' set.seed(1)
#' panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 300, TRUE, c(.35, .65)), y = rnorm(300))
#' x <- calibrar(panel, margenes_mx(variables = "sexo"), mensajes = FALSE)
#' estimar(disenar_calibrado(x), "y", mensajes = FALSE)
#' @export
disenar_calibrado <- function(datos) {
  d <- attr(datos, "diseno")
  if (is.null(d)) cli::cli_abort("Usa la salida de {.fn calibrar}.")
  extra <- setdiff(names(datos), names(d$variables))
  for (v in extra) d$variables[[v]] <- datos[[v]]
  d
}

#' Población de 18 años o más por estado
#'
#' Márgenes que usa [margenes_mx()]: la población de 18 años o más de cada
#' estado por sexo, grupo de edad, escolaridad y tamaño de localidad.
#'
#' @format Un data frame con `cve_ent`, `nombre_estado`, `variable`,
#'   `categoria` y `total` (personas). Escolaridad: básica o menos (hasta
#'   secundaria o estudios técnicos con primaria), media superior
#'   (bachillerato, técnicos con secundaria o preparatoria, normal básica) y
#'   superior (normal de licenciatura, licenciatura y posgrado). Los casos sin
#'   dato se reparten en proporción.
#' @source INEGI, Encuesta Intercensal 2025, microdatos de personas,
#'   ponderados con su factor de expansión. Se genera con
#'   `data-raw/margenes.R`.
"margenes_poblacion"
