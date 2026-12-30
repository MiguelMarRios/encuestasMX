nombre_ola <- function(a) {
  pre <- if (a$encuesta %in% c("enigh_nc", "enigh_tradicional")) paste0(sub("enigh_", "", a$encuesta), " ") else ""
  paste0(pre, if (is.null(a$trimestre)) a$edicion else paste0(a$edicion, "-T", a$trimestre))
}

#' Revisar qué variables existen en cada ola
#'
#' Antes de juntar ediciones, dice qué variables están en todas, cuáles
#' faltan en alguna ola y cuáles cambiaron de codificación (sus categorías no
#' son las mismas en todas las olas donde aparecen).
#'
#' @param ... Tablas de [leer_encuesta()] de la misma encuesta y tabla, en
#'   distintas ediciones u olas. También acepta una lista.
#' @param variables Opcional: variables a revisar. Por omisión, todas.
#' @param max_categorias Una variable con hasta este número de valores
#'   distintos se trata como categórica y se compara su codificación.
#' @return Un data frame con una fila por variable, una columna lógica por
#'   ola (`TRUE` si existe), `en_todas`, `categorias_cambian` y `nota`.
#' @examples
#' a <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 2, 1, 2), p1 = 1),
#'                      "enigh", 2022, "concentrado")
#' b <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 3, 1, 3), p2 = 1),
#'                      "enigh", 2024, "concentrado")
#' revisar_variables(a, b)
#' @export
revisar_variables <- function(..., variables = NULL, max_categorias = 20) {
  tablas <- juntar_args(...)
  olas <- vapply(tablas, function(t) nombre_ola(attr(t, "encuestasMX")), "")
  todas <- if (is.null(variables)) unique(unlist(lapply(tablas, names))) else variables
  todas <- todas[!startsWith(todas, ".")]
  presencia <- vapply(tablas, function(t) todas %in% names(t), logical(length(todas)))
  presencia <- matrix(presencia, nrow = length(todas))
  colnames(presencia) <- olas
  # Una categor\u00eda "cambia" si en alguna ola pesa al menos 0.5 % de los registros y en
  # otra no aparece nunca. As\u00ed no se marcan valores raros (un hogar de 19 personas).
  cambia <- vapply(todas, function(v) {
    tabs <- lapply(tablas, function(t) if (v %in% names(t)) table(trimws(as.character(t[[v]]))) else NULL)
    tabs <- tabs[!vapply(tabs, is.null, TRUE)]
    if (length(tabs) < 2 || any(lengths(tabs) > max_categorias)) return(NA)
    for (a in tabs) for (b in tabs) {
      frecuentes <- names(a)[a / sum(a) >= 0.005]
      if (length(setdiff(frecuentes, names(b)))) return(TRUE)
    }
    FALSE
  }, NA)
  out <- data.frame(variable = todas, presencia, check.names = FALSE)
  out$en_todas <- rowSums(presencia) == length(tablas)
  out$categorias_cambian <- unname(cambia)
  out$nota <- ifelse(!out$en_todas, paste("Falta en", vapply(seq_along(todas), function(i) y_lista(olas[!presencia[i, ]]), "")),
              ifelse(out$categorias_cambian %in% TRUE, "Sus categor\u00edas cambian entre olas: revisa el cuestionario", ""))
  rownames(out) <- NULL
  out
}

juntar_args <- function(...) {
  tablas <- list(...)
  if (length(tablas) == 1 && is.list(tablas[[1]]) && !is.data.frame(tablas[[1]])) tablas <- tablas[[1]]
  if (length(tablas) < 2) cli::cli_abort("Necesito al menos dos tablas.")
  aa <- lapply(tablas, attr, "encuestasMX")
  if (any(vapply(aa, is.null, TRUE))) cli::cli_abort("Todas las tablas deben venir de {.fn leer_encuesta} o {.fn marcar_encuesta}.")
  fam <- vapply(aa, function(a) registro_de(a)$familia, "")
  if (length(unique(fam)) > 1) cli::cli_abort("Las tablas son de encuestas distintas.")
  if (length(unique(vapply(aa, `[[`, "", "tabla"))) > 1) cli::cli_abort("Las tablas deben ser la misma tabla en distintas ediciones.")
  olas <- vapply(aa, nombre_ola, "")
  if (anyDuplicated(olas)) cli::cli_abort("Hay ediciones repetidas: {y_lista(olas[duplicated(olas)])}.")
  tablas
}

#' Juntar varias ediciones u olas de una encuesta
#'
#' Apila la misma tabla de varias ediciones (o trimestres) en una sola, con
#' una columna `.edicion`, lista para [disenar()] y [comparar_ediciones()].
#' Antes de juntar revisa tres cosas y las dice:
#'
#' * **Ítems que no están en todas las olas.** Se conservan, con `NA` en las
#'   olas donde no existen, o se descartan con `solo_comunes = TRUE`.
#' * **Ítems que cambiaron de codificación** (una categoría con al menos 0.5 %
#'   de los registros en una ola que no aparece en otra). Se conservan, pero se avisa:
#'   unir categorías distintas como si fueran la misma es el error más común.
#' * **Rupturas de serie.** Si las ediciones pertenecen a series que el INEGI
#'   no considera comparables, se detiene, salvo que pidas
#'   `cruzar_rupturas = TRUE`.
#'
#' El diseño muestral se ajusta solo: en encuestas transversales, cada
#' edición es una muestra distinta y sus estratos se separan; en las de panel
#' (la ENOE), las viviendas que vuelven en varias olas (hasta cinco trimestres)
#' se tratan como el mismo conglomerado, para no subestimar los errores.
#'
#' @inheritParams revisar_variables
#' @param solo_comunes Si es `TRUE`, conserva sólo las variables presentes en
#'   todas las olas.
#' @param cruzar_rupturas Si es `TRUE`, permite juntar ediciones de series
#'   distintas (bajo tu responsabilidad).
#' @param mensajes Si es `TRUE`, informa lo que encontró.
#' @return Un data frame con todas las olas, la columna `.edicion` y el
#'   atributo `"revision"` con la salida de [revisar_variables()].
#' @examples
#' a <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 2, 1, 2), p1 = 1),
#'                      "enigh", 2022, "concentrado")
#' b <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 3, 1, 3), p2 = 1),
#'                      "enigh", 2024, "concentrado")
#' x <- apilar_ediciones(a, b)
#' table(x$.edicion)
#' @export
apilar_ediciones <- function(..., variables = NULL, solo_comunes = FALSE, cruzar_rupturas = FALSE, mensajes = TRUE) {
  tablas <- juntar_args(...)
  aa <- lapply(tablas, attr, "encuestasMX")
  olas <- vapply(aa, nombre_ola, "")
  clave <- vapply(aa, function(z) z$edicion + if (is.null(z$trimestre)) 0 else z$trimestre / 10, 0)
  orden <- order(clave); tablas <- tablas[orden]; aa <- aa[orden]; olas <- olas[orden]
  regs <- lapply(aa, registro_de)
  series <- unique(vapply(regs, `[[`, "", "serie"))
  if (length(series) > 1 && !cruzar_rupturas) {
    txt <- y_lista(series)
    cli::cli_abort(c("Estas ediciones pertenecen a series distintas: {txt}.", "i" = "El INEGI no las considera comparables. Si aun as\u00ed quieres juntarlas, usa {.code cruzar_rupturas = TRUE}."))
  }
  base <- regs[[length(regs)]]
  diseno <- c(base$upm, base$estrato, base$factor)
  # Si las variables del dise\u00f1o cambiaron de nombre entre ediciones (fac y fac_tri en la ENOE;
  # factor_hog y factor en la ENIGH), se renombran a las de la edici\u00f3n m\u00e1s reciente.
  renombres <- character()
  for (i in seq_along(tablas)) {
    viejo <- c(regs[[i]]$upm, regs[[i]]$estrato, regs[[i]]$factor)
    for (j in seq_along(viejo)) if (!is.na(viejo[j]) && !is.na(diseno[j]) && viejo[j] != diseno[j] && viejo[j] %in% names(tablas[[i]]) && !diseno[j] %in% names(tablas[[i]])) {
      a_i <- attr(tablas[[i]], "encuestasMX")
      names(tablas[[i]])[names(tablas[[i]]) == viejo[j]] <- diseno[j]
      attr(tablas[[i]], "encuestasMX") <- a_i
      renombres <- c(renombres, paste0(viejo[j], " \u2192 ", diseno[j], " (", olas[i], ")"))
    }
  }
  rev <- revisar_variables(tablas, variables = variables)
  quedan <- if (solo_comunes) rev$variable[rev$en_todas] else rev$variable
  quedan <- unique(c(quedan, stats::na.omit(diseno), unique(unlist(lapply(regs, llaves_de)))))
  partes <- lapply(seq_along(tablas), function(i) {
    t <- as.data.frame(tablas[[i]])
    for (v in setdiff(quedan, names(t))) t[[v]] <- NA
    t <- t[, quedan, drop = FALSE]
    t[] <- lapply(t, function(col) if (is.factor(col)) as.character(col) else col)
    t$.edicion <- olas[i]
    t
  })
  partes <- mismo_tipo(partes)
  out <- do.call(rbind, partes)
  rownames(out) <- NULL
  a <- aa[[length(aa)]]
  a$base <- aa[[length(aa)]]
  a$edicion <- vapply(aa, function(z) z$edicion, 0); a$olas <- olas; a$apilada <- TRUE; a$trimestre <- NULL
  a$encuestas <- vapply(aa, `[[`, "", "encuesta")
  # En la ENOE cada vivienda permanece cinco trimestres: s\u00f3lo olas dentro de esa ventana comparten muestra.
  trim <- vapply(aa, function(z) z$edicion * 4 + if (is.null(z$trimestre)) 0 else z$trimestre, 0)
  a$panel_unido <- isTRUE(base$panel) && diff(range(trim)) <= 4
  attr(out, "encuestasMX") <- a
  attr(out, "revision") <- rev
  if (isTRUE(mensajes)) {
    txt <- paste0("Junt\u00e9 ", length(olas), " olas (", y_lista(olas), "): ", num(nrow(out)), " registros.")
    avisar(TRUE, "v" = "{txt}")
    faltan <- rev[!rev$en_todas & rev$variable %in% quedan, ]
    if (nrow(faltan)) {
      txt <- paste0(nrow(faltan), pl(nrow(faltan), " variable no est\u00e1", " variables no est\u00e1n"), " en todas las olas y qued", pl(nrow(faltan), "\u00f3", "aron"),
                    " con NA donde faltan: ", lista_corta(faltan$variable), ".")
      avisar(TRUE, "!" = "{txt}")
    }
    if (solo_comunes && any(!rev$en_todas)) {
      n <- sum(!rev$en_todas)
      avisar(TRUE, "i" = "Descart\u00e9 {n} variable{if (n == 1) '' else 's'} que no est\u00e1{if (n == 1) '' else 'n'} en todas las olas.")
    }
    cambian <- rev$variable[rev$categorias_cambian %in% TRUE & rev$variable %in% quedan & !rev$variable %in% diseno]
    if (length(cambian)) {
      txt <- paste0(length(cambian), pl(length(cambian), " variable cambia", " variables cambian"), " de categor\u00edas entre olas: ", lista_corta(cambian), ".")
      avisar(TRUE, "!" = "{txt}")
      avisar(TRUE, "i" = "Revisa el cuestionario de cada edici\u00f3n antes de compararlas. Detalle en {.code attr(x, \"revision\")}.")
    }
    if (length(series) > 1) avisar(TRUE, "!" = "Cruzaste una ruptura de serie: las diferencias pueden deberse al cambio de m\u00e9todo.")
    if (length(renombres)) {
      txt <- y_lista(unique(renombres))
      avisar(TRUE, "i" = "Las variables del dise\u00f1o cambiaron de nombre; las un\u00ed: {txt}.")
    }
    if (isTRUE(a$panel_unido)) avisar(TRUE, "i" = "La {toupper(a$encuesta)} es de panel: las viviendas que se repiten entre olas se tratan como el mismo conglomerado.")
    if (isTRUE(base$panel) && !isTRUE(a$panel_unido)) avisar(TRUE, "i" = "Las olas est\u00e1n a m\u00e1s de cinco trimestres: no comparten viviendas y se tratan como muestras independientes.")
  }
  out
}

# Un a\u00f1o le\u00eddo como texto ("01") y otro como n\u00famero (1) se apilar\u00edan como dos categor\u00edas distintas
mismo_tipo <- function(partes) {
  for (v in names(partes[[1]])) {
    esnum <- vapply(partes, function(t) is.numeric(t[[v]]), NA); estxt <- vapply(partes, function(t) is.character(t[[v]]), NA)
    if (!any(esnum) || !any(estxt)) next
    txt <- unlist(lapply(partes[estxt], `[[`, v)); txt <- trimws(txt); txt <- txt[!is.na(txt) & txt != ""]
    if (!length(txt) || !all(es_numero(txt))) next
    clave <- all(grepl("^[0-9]+$", txt)) && any(grepl("^0[0-9]", txt)) && length(unique(nchar(txt))) == 1
    for (i in seq_along(partes)) {
      x <- partes[[i]][[v]]
      if (clave && esnum[i]) partes[[i]][[v]] <- ifelse(is.na(x), NA_character_, formatC(x, width = nchar(txt[1]), flag = "0", format = "d"))
      if (!clave && estxt[i]) { x <- trimws(x); x[x == ""] <- NA; partes[[i]][[v]] <- as.numeric(x) }
    }
  }
  partes
}

lista_corta <- function(x, n = 8) {
  x <- unique(x)
  if (length(x) <= n) return(y_lista(x))
  paste0(paste(x[seq_len(n)], collapse = ", "), " y ", length(x) - n, " m\u00e1s")
}

#' Comparar dos ediciones
#'
#' Estima la diferencia entre dos olas de una tabla de [apilar_ediciones()],
#' con su error estándar, su intervalo y si es estadísticamente
#' significativa, igual que la marca que el INEGI pone en sus tablas. También
#' da el cambio porcentual con su intervalo. La covarianza entre olas se
#' toma en cuenta, lo que importa en encuestas de panel como la ENOE.
#'
#' @param datos Tabla de [apilar_ediciones()].
#' @param variable,denominador,tipo,escala Como en [estimar()].
#' @param ediciones Las dos olas a comparar, en orden (inicial, final). Por
#'   omisión, la primera y la última.
#' @param por Opcional: variables para comparar por grupos.
#' @param deflactor Opcional: número que multiplica los montos de la ola
#'   inicial para llevarlos a precios de la final. Por ejemplo, el INEGI
#'   compara la ENIGH 2022 con la 2024 en pesos de 2024.
#' @param confianza Nivel de confianza. El INEGI usa 90 %.
#' @param mensajes Si es `TRUE`, resume los resultados.
#' @return Un data frame con `inicial`, `final`, `diferencia`,
#'   `ee_diferencia`, `li`, `ls`, `cambio_pct`, `li_pct`, `ls_pct` y
#'   `significativa`.
#' @examples
#' set.seed(1)
#' f <- function(ed, media) {
#'   d <- data.frame(upm = rep(1:40, each = 5), est_dis = rep(1:4, each = 50),
#'                   factor = 10, ing_cor = rnorm(200, media, 20))
#'   marcar_encuesta(d, "enigh", ed, "concentrado")
#' }
#' x <- apilar_ediciones(f(2022, 100), f(2024, 110), mensajes = FALSE)
#' comparar_ediciones(x, "ing_cor")
#' @export
comparar_ediciones <- function(datos, variable, ediciones = NULL, por = NULL, tipo = c("media", "total", "razon"),
                               denominador = NULL, escala = NULL, deflactor = NULL, confianza = 0.90, mensajes = TRUE) {
  a <- attr(datos, "encuestasMX")
  if (!isTRUE(a$apilada)) cli::cli_abort("Usa una tabla de {.fn apilar_ediciones}.")
  olas <- a$olas
  if (is.null(ediciones)) ediciones <- olas[c(1, length(olas))]
  ediciones <- as.character(ediciones)
  if (length(ediciones) != 2 || !all(ediciones %in% olas)) cli::cli_abort("Indica dos olas de: {y_lista(olas)}.")
  tipo <- if (!is.null(denominador)) "razon" else match.arg(tipo)
  for (v in c(variable, denominador, por)) if (!v %in% names(datos)) cli::cli_abort("No encontr\u00e9 la variable {.field {v}}.")
  reg <- registro_de(a)
  usar <- unique(c(".edicion", reg$upm, reg$estrato, reg$factor, variable, denominador, por))
  x <- datos[datos$.edicion %in% ediciones, intersect(usar, names(datos)), drop = FALSE]
  attr(x, "encuestasMX") <- a
  x[[variable]] <- a_numero(x[[variable]], variable)
  if (!is.null(denominador)) x[[denominador]] <- a_numero(x[[denominador]], denominador)
  sin_dato <- tapply(x[[variable]], x$.edicion, function(v) all(is.na(v)))
  if (any(sin_dato)) cli::cli_abort("La variable {.field {variable}} no existe en {y_lista(names(sin_dato)[sin_dato])}.")
  if (!is.null(deflactor)) {
    ini <- x$.edicion == ediciones[1]
    if (!is.numeric(deflactor) || length(deflactor) != 1 || !is.finite(deflactor) || deflactor <= 0) cli::cli_abort("{.arg deflactor} debe ser un n\u00famero positivo.")
    if (tipo == "razon") cli::cli_warn("El deflactor no se aplica a las razones: la ola inicial queda en sus propios precios.")
    if (tipo != "razon") x[[variable]][ini] <- x[[variable]][ini] * deflactor
  }
  binaria <- all(x[[variable]] %in% c(0, 1, NA))
  if (is.null(escala)) escala <- if (tipo == "razon" || (tipo == "media" && binaria)) 100 else 1
  op <- options(survey.lonely.psu = "adjust"); on.exit(options(op), add = TRUE)
  d <- disenar(x, mensajes = FALSE)
  z <- stats::qnorm(1 - (1 - confianza) / 2)
  f <- stats::as.formula(paste0("~`", variable, "`"))
  if (isTRUE(mensajes)) avisar_faltantes(d, variable, denominador, por, if (tipo == "total") "media" else tipo)
  grupos <- if (is.null(por)) list(todo = rep(TRUE, nrow(d$variables))) else split(seq_len(nrow(d$variables)), interaction(d$variables[por], drop = TRUE, sep = "\r"))
  res <- lapply(names(grupos), function(g) {
    dg <- if (is.null(por)) d else d[seq_len(nrow(d$variables)) %in% grupos[[g]], ]
    # Un grupo que s\u00f3lo existe en una de las dos olas no se puede comparar
    con <- !is.na(dg$variables[[variable]]) & (if (is.null(denominador)) TRUE else !is.na(dg$variables[[denominador]]))
    if (!all(ediciones %in% dg$variables$.edicion[con])) return(rep(NA_real_, 8))
    fun <- switch(tipo, media = survey::svymean, total = survey::svytotal, razon = survey::svyratio)
    args <- list(formula = f, by = ~.edicion, design = dg, FUN = fun, na.rm = TRUE, covmat = TRUE)
    if (tipo == "razon") args$denominator <- stats::as.formula(paste0("~`", denominador, "`"))
    b <- do.call(survey::svyby, args)
    est <- stats::coef(b); V <- stats::vcov(b)
    nm <- as.character(b$.edicion)
    i1 <- match(ediciones[1], nm); i2 <- match(ediciones[2], nm)
    if (anyNA(c(i1, i2))) return(rep(NA_real_, 8))
    e1 <- est[i1]; e2 <- est[i2]
    g_dif <- c(-1, 1); vv <- V[c(i1, i2), c(i1, i2)]
    se_d <- sqrt(as.numeric(t(g_dif) %*% vv %*% g_dif))
    g_pct <- c(-e2 / e1^2, 1 / e1)
    se_p <- sqrt(as.numeric(t(g_pct) %*% vv %*% g_pct))
    c(e1, e2, e2 - e1, se_d, e2 / e1 - 1, se_p, sqrt(vv[1, 1]), sqrt(vv[2, 2]))
  })
  res <- do.call(rbind, res)
  out <- if (is.null(por)) data.frame(row.names = 1) else {
    p <- do.call(rbind, strsplit(names(grupos), "\r", fixed = TRUE)); p <- data.frame(p, stringsAsFactors = FALSE); names(p) <- por; p }
  out$inicial <- res[, 1] * escala; out$final <- res[, 2] * escala
  out$diferencia <- res[, 3] * escala; out$ee_diferencia <- res[, 4] * escala
  out$li <- out$diferencia - z * out$ee_diferencia; out$ls <- out$diferencia + z * out$ee_diferencia
  nulo <- !is.na(out$ee_diferencia) & out$ee_diferencia <= 1e-9 * pmax(abs(out$inicial), abs(out$final), na.rm = TRUE)
  out[nulo, c("ee_diferencia", "li", "ls")] <- NA; res[!is.finite(res[, 5]) | nulo, 6] <- NA; res[!is.finite(res[, 5]), 5] <- NA
  out$cambio_pct <- 100 * res[, 5]; out$li_pct <- out$cambio_pct - z * 100 * res[, 6]; out$ls_pct <- out$cambio_pct + z * 100 * res[, 6]
  out$significativa <- ifelse(is.na(out$li), NA, out$li > 0 | out$ls < 0)
  names(out)[names(out) == "inicial"] <- paste0("est_", ediciones[1]); names(out)[names(out) == "final"] <- paste0("est_", ediciones[2])
  rownames(out) <- NULL
  if (isTRUE(mensajes)) {
    txt <- paste0("Cambio de ", variable, " entre ", ediciones[1], " y ", ediciones[2], if (!is.null(por)) paste0(" en ", nrow(out), " grupos") else "",
                  ", con intervalos al ", round(100 * confianza), " %", if (!is.null(deflactor)) paste0(" y la ola inicial a precios de la final (\u00d7", format(deflactor, digits = 6), ")") else "", ".")
    avisar(TRUE, "v" = "{txt}")
    ns <- sum(!out$significativa, na.rm = TRUE)
    if (ns) {
      txt <- paste0(ns, pl(ns, " diferencia no es", " diferencias no son"), " estad\u00edsticamente significativa", pl(ns, "", "s"), ": no las reportes como cambio.")
      avisar(TRUE, "i" = "{txt}")
    }
    nd <- sum(is.na(out$significativa))
    if (nd) avisar(TRUE, "!" = "{nd} comparaci{if (nd == 1) '\u00f3n qued\u00f3 vac\u00eda' else 'ones quedaron vac\u00edas'}: el grupo no existe en las dos olas o su error no se puede medir.")
    rev <- attr(datos, "revision")
    if (!is.null(rev) && variable %in% rev$variable && rev$categorias_cambian[rev$variable == variable] %in% TRUE)
      avisar(TRUE, "!" = "Las categor\u00edas de {variable} cambian entre olas: la comparaci\u00f3n puede no ser v\u00e1lida.")
  }
  out
}
