#' Revisar los errores de una encuesta
#'
#' Busca los problemas que más cambian un resultado sin que se note y propone
#' cómo arreglar cada uno. No modifica nada: para eso está [corregir_datos()],
#' que aplica sólo lo que elijas.
#'
#' Qué revisa:
#'
#' * respuestas "no sabe" o "no aplica" guardadas como número (un 99 en una
#'   escala de 0 a 3);
#' * códigos que no existen en el diccionario;
#' * claves de estado o municipio que perdieron el cero inicial;
#' * factores de expansión con coma decimal, vacíos, en cero o tan distintos
#'   entre sí que probablemente perdieron el punto;
#' * renglones con la misma llave;
#' * texto con acentos rotos o espacios de sobra, y nombres de columna sucios.
#'
#' @param datos Un data frame. Si viene de [leer_encuesta()],
#'   [marcar_encuesta()] o `ensanutMX::leer_ensanut()`, usa su diccionario;
#'   si no, hace sólo las revisiones que no lo necesitan.
#' @param variables Opcional: columnas a revisar.
#' @param mensajes Si es `TRUE`, resume lo que encontró.
#' @return Un data frame de clase `revision_datos`, con una fila por problema:
#'   `id`, `gravedad`, `variable`, `problema`, `casos`, `ejemplo`,
#'   `propuesta` y `corregible`.
#' @examples
#' x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", ubica_geo = c(1001, 9015, 15106),
#'                 sexo_jefe = c(1, 2, 7), upm = 1:3, est_dis = 1,
#'                 factor = c("1250,4", "980,2", "1101,7"))
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' revisar_datos(x)
#' @export
revisar_datos <- function(datos, variables = NULL, mensajes = TRUE) {
  if (!is.data.frame(datos)) cli::cli_abort("{.arg datos} debe ser un data frame.")
  a <- attr(datos, "encuestasMX"); d <- dic_de(datos, obligatorio = FALSE)
  r <- list()
  pon <- function(tipo, gravedad, variable, problema, casos, ejemplo, propuesta, corregible = TRUE)
    r[[length(r) + 1]] <<- data.frame(tipo, gravedad, variable, problema, casos = as.integer(casos), ejemplo = as.character(ejemplo), propuesta, corregible)
  en <- if (is.null(variables)) names(datos) else intersect(variables, names(datos))
  sucios <- names(datos)[names(datos) != limpiar_nombre(names(datos))]
  if (length(sucios) && is.null(variables)) pon("nombre", "leve", "(nombres)", "Nombres de columna con espacios, comillas o marcas invisibles", length(sucios), encodeString(sucios[1]), "Limpiarlos")

  # Diseño y llaves
  reg <- if (is.null(a)) NULL else tryCatch(registro_de(a), error = function(e) NULL)
  fac <- intersect(unique(c(if (!is.null(reg) && isTRUE(reg$diseno)) reg$factor, grep("^(factor|fac|ponde)(_|$)", names(datos), value = TRUE, ignore.case = TRUE))), en)
  for (v in fac) revisar_factor(datos[[v]], v, if (!is.null(reg) && !is.na(reg$upm) && reg$upm %in% names(datos)) datos[[reg$upm]], pon)
  if (!is.null(reg)) {
    k <- llaves_de(reg)
    if (a$encuesta == "enoe") k <- c(k, intersect(c("tipo", "mes_cal"), names(datos)))
    if (all(k %in% names(datos)) && !identical(as.character(a$tabla), "ingresos") && !identical(as.character(a$tabla), "tmod_vic")) {
      if (isTRUE(a$apilada)) k <- c(k, ".edicion")
      dup <- duplicated(datos[k]) | duplicated(datos[k], fromLast = TRUE)
      if (any(dup)) pon("duplicado", "grave", paste(k, collapse = " + "), "Renglones con la misma llave: la tabla est\u00e1 repetida o mal unida", sum(dup),
                        paste(unlist(lapply(datos[which(dup)[1], k, drop = FALSE], as.character)), collapse = "-"), "Quitar s\u00f3lo los renglones id\u00e9nticos; los dem\u00e1s, rev\u00edsalos t\u00fa", TRUE)
    }
  }
  # Claves geográficas
  for (v in intersect(en, c("cve_ent", "ent", "entidad", "cvegeo", "ubica_geo", "cve_mun", "mun", "municipio"))) {
    x <- trimws(as.character(datos[[v]])); ancho <- if (v %in% c("cvegeo", "ubica_geo")) 5 else if (v %in% c("cve_mun", "mun", "municipio")) 3 else 2
    num_ <- !is.na(x) & grepl("^[0-9]+$", x); corta <- num_ & (if (ancho == 5) nchar(x) == 4 else nchar(x) < ancho)
    if (any(corta)) pon("cero", "media", v, paste0("Claves sin el cero inicial (deben tener ", ancho, " d\u00edgitos)"), sum(corta), x[corta][1], paste0("Escribir ", formatC(as.integer(x[corta][1]), width = ancho, flag = "0")))
  }
  # Texto
  for (v in en) {
    x <- datos[[v]]
    if (is.factor(x)) x <- levels(x)
    if (!is.character(x)) next
    u <- unique(x); u <- u[!is.na(u)]
    inv <- !validUTF8(u)
    if (any(inv)) {
      pon("acentos", "media", v, "Acentos rotos: el archivo se ley\u00f3 con otra codificaci\u00f3n", if (is.factor(datos[[v]])) sum(inv) else sum(x %in% u[inv]), substr(texto_valido(u[inv][1]), 1, 40), "Repararlos")
      u <- u[!inv]
    }
    roto <- grepl("\u00c3[\u0080-\u00bf\u2018-\u203a]|\u00c2[\u00a0-\u00bf]|\ufffd", u)
    if (any(roto)) pon("acentos", "media", v, "Acentos rotos: el archivo se ley\u00f3 con otra codificaci\u00f3n", if (is.factor(datos[[v]])) sum(roto) else sum(x %in% u[roto]), substr(u[roto][1], 1, 40), "Repararlos", !any(grepl("\ufffd", u)))
    esp <- u != trimws(u) & trimws(u) != ""
    if (any(esp)) pon("espacios", "leve", v, "Espacios de sobra: \u201cS\u00ed\u201d y \u201cS\u00ed \u201d se contar\u00edan aparte", if (is.factor(datos[[v]])) sum(esp) else sum(x %in% u[esp]), encodeString(substr(u[esp][1], 1, 40), quote = "\""), "Quitarlos")
  }
  # Contra el diccionario
  if (!is.null(d)) {
    por_var <- split(d$codigos[c("valor", "etiqueta")], d$codigos$variable)
    for (v in setdiff(intersect(en, names(por_var)), intocables(datos))) {
      if (is.factor(datos[[v]]) || is.logical(datos[[v]])) next
      ll <- llave_codigo(datos[[v]]); cod <- por_var[[v]]; cod$valor <- llave_codigo(cod$valor)
      cod <- cod[!is.na(cod$valor) & !duplicated(cod$valor), ]
      i <- match(ll, cod$valor); cl <- clase_especial(cod$etiqueta)[i]
      medida <- es_medida(cod$valor, cod$etiqueta, ll); raro <- !is.na(ll) & is.na(i)
      if (!medida && catalogo_ajeno(raro, ll)) next
      seria <- medida || escala(cod)
      if (medida) {
        dud <- es_cero_dudoso(cod$valor, clase_especial(cod$etiqueta))[i] %in% TRUE
        if (any(dud)) { pon("cero_dudoso", "media", v, "0 etiquetado \u201cNo aplica\u201d en una cantidad: puede mezclar a quien tiene cero con a quien no se le pregunt\u00f3", sum(dud), "0 = No aplica", "Decide t\u00fa a qui\u00e9n incluir, por ejemplo filtrando por edad", FALSE); cl[dud] <- NA }
      }
      for (que in c("no_sabe", "no_aplica")) {
        m <- !is.na(cl) & cl == que
        if (!any(m)) next
        q <- unique(i[m]); ej <- y_lista(paste0(cod$valor[q], " = ", cod$etiqueta[q]))
        pon(que, if (seria) "grave" else if (que == "no_sabe") "media" else "leve", v,
            if (que == "no_sabe") "\u201cNo sabe\u201d o \u201cno especificado\u201d guardado como un c\u00f3digo: entrar\u00eda a los c\u00e1lculos" else "\u201cNo aplica\u201d guardado como un c\u00f3digo: la pregunta no le tocaba a esos casos",
            sum(m), ej, "Dejarlos vac\u00edos")
      }
      if (!medida) {
        if (any(raro)) pon("catalogo", "media", v, "C\u00f3digos que no est\u00e1n en el diccionario", sum(raro), y_lista(utils::head(unique(ll[raro]), 4)), "Dejarlos vac\u00edos, si confirmas que son errores de captura")
      }
    }
  }
  out <- if (length(r)) do.call(rbind, r) else data.frame(tipo = character(), gravedad = character(), variable = character(), problema = character(), casos = integer(), ejemplo = character(), propuesta = character(), corregible = logical())
  out <- out[order(match(out$gravedad, c("grave", "media", "leve")), match(out$tipo, unique(out$tipo)), -out$casos), ]
  out <- cbind(id = seq_len(nrow(out)), out); rownames(out) <- NULL
  class(out) <- c("revision_datos", "data.frame")
  if (isTRUE(mensajes)) {
    if (!nrow(out)) cli::cli_inform(c("v" = "No encontr\u00e9 problemas en {num(nrow(datos))} registros."))
    if (is.null(d)) cli::cli_inform(c("i" = "Sin diccionario no puedo revisar los c\u00f3digos de respuesta. Ver {.fn poner_diccionario}."))
  }
  out
}

# Si casi ning\u00fan valor est\u00e1 en el cat\u00e1logo, el cat\u00e1logo es de otra cosa: no hay que marcar todo como error
catalogo_ajeno <- function(raro, ll) sum(raro) > 0.5 * sum(!is.na(ll))

# Escala ordenada: hay "nunca/siempre" u otra graduación, donde un 99 pesa como si fuera respuesta
escala <- function(cod) sum(grepl("^(nunca|rara|a veces|casi|siempre|frecuente|poco|algo|mucho|nada|muy )", plano(cod$etiqueta))) >= 3

limpiar_nombre <- function(x) gsub("^[\ufeff\"' ]+|[\"' ]+$", "", x)

revisar_factor <- function(x, v, upm, pon) {
  if (is.factor(x)) x <- as.character(x)
  if (is.character(x)) {
    y <- trimws(x)
    coma <- !is.na(y) & grepl("^[0-9]+,[0-9]+$", y)
    if (any(coma)) { pon("coma", "grave", v, "Factor con coma decimal: R no lo lee como n\u00famero", sum(coma), y[coma][1], paste0("Cambiarla por punto (", sub(",", ".", y[coma][1]), ")")); y[coma] <- sub(",", ".", y[coma]) }
    texto <- !is.na(y) & y != "" & !es_numero(y)
    if (any(texto)) pon("factor", "grave", v, "Factor que no es un n\u00famero", sum(texto), y[texto][1], "Vuelve a leer el archivo original", FALSE)
    x <- suppressWarnings(as.numeric(y))
  }
  malo <- is.na(x) | x <= 0
  if (any(malo) && !all(malo)) pon("factor", "media", v, "Factor vac\u00edo o en cero: esos casos no representan a nadie", sum(malo), "", "Ninguna: disenar() los deja fuera y lo avisa", FALSE)
  ok <- which(!malo)
  if (length(ok) > 20) {
    # Los que perdieron el punto quedan miles de veces arriba de la mediana, y suelen tener muchos dígitos
    ref <- stats::median(x[ok]); lejos <- ok[x[ok] > 1000 * ref | x[ok] < ref / 1e5]
    if (length(lejos)) pon("factor", "grave", v, "Factores miles de veces mayores o menores que el resto: probablemente perdieron el punto decimal", length(lejos), format(x[lejos][1], big.mark = ",", scientific = FALSE), "Vuelve a leer el archivo original; adivinar d\u00f3nde iba el punto no es seguro", FALSE)
  }
}

#' @export
print.revision_datos <- function(x, ...) {
  if (!nrow(x)) { cli::cli_alert_success("Sin problemas."); return(invisible(x)) }
  if (!all(c("gravedad", "variable", "problema", "casos", "propuesta", "id") %in% names(x))) return(NextMethod())
  marca <- c(grave = "x", media = "!", leve = "i")
  clave <- paste(x$tipo, x$gravedad, x$problema)
  for (g in unique(clave)) {
    s <- x[clave == g, ]
    txt <- paste0(s$problema[1], if (nrow(s) > 1) paste0(" (", nrow(s), " variables)") else "")
    ids <- if (nrow(s) > 1 && all(diff(s$id) == 1)) paste0(s$id[1], ":", s$id[nrow(s)]) else paste(s$id, collapse = ", ")
    det <- paste0(lista_corta(paste0(s$variable, " (", num(s$casos), ")"), 6), if (nzchar(s$ejemplo[1])) paste0(". Ejemplo: ", s$ejemplo[1]) else "")
    prop <- paste0(if (s$corregible[1]) "Se puede corregir" else "No se corrige solo", ": ", s$propuesta[1], ".")
    b <- c("[{ids}] {txt}", " " = "{det}", " " = "{prop}"); names(b)[1] <- marca[[s$gravedad[1]]]
    cli::cli_bullets(b)
  }
  n <- sum(x$corregible)
  if (n) cli::cli_text("Corrige con {.code corregir_datos(datos)} y elige, o por n\u00famero: {.code corregir_datos(datos, c({paste(utils::head(x$id[x$corregible], 2), collapse = ', ')}))}.")
  invisible(x)
}

#' Corregir los errores que elijas
#'
#' Aplica las correcciones de [revisar_datos()]. En una sesión interactiva
#' pregunta por cada tipo de problema; en un script, dile cuáles. Los datos
#' originales no cambian: devuelve una copia corregida, con la lista de lo
#' que se hizo.
#'
#' Nunca adivina: los problemas sin arreglo seguro, como un factor que perdió
#' el punto decimal, sólo se señalan.
#'
#' @param datos El mismo data frame que revisaste.
#' @param cuales Números de la columna `id` de [revisar_datos()], o `"todo"`.
#'   Si se omite en una sesión interactiva, pregunta.
#' @param mensajes Si es `TRUE`, dice qué corrigió.
#' @return `datos` corregidos. [ver_correcciones()] muestra lo que se hizo.
#' @examples
#' x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", ubica_geo = c(1001, 9015, 15106),
#'                 sexo_jefe = c(1, 2, 2), upm = 1:3, est_dis = 1,
#'                 factor = c("1250,4", "980,2", "1101,7"))
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' y <- corregir_datos(x, "todo")
#' y$factor
#' ver_correcciones(y)
#' @export
corregir_datos <- function(datos, cuales = NULL, mensajes = TRUE) {
  rev <- revisar_datos(datos, mensajes = FALSE)
  if (!nrow(rev)) { avisar(mensajes, "v" = "No hay nada que corregir."); return(datos) }
  se <- rev[rev$corregible, ]
  if (is.null(cuales)) {
    if (!interactive()) cli::cli_abort(c("Dime qu\u00e9 corregir.", "i" = "Usa {.code cuales = \"todo\"} o los n\u00fameros de {.fn revisar_datos}."))
    cuales <- preguntar_correcciones(se)
  } else if (identical(cuales, "todo")) {
    # Los códigos fuera de catálogo pueden ser válidos: sólo se borran si se piden por número
    cuales <- se$id[se$tipo != "catalogo"]
  } else {
    malos <- setdiff(cuales, rev$id)
    if (length(malos)) { txt <- y_lista(malos); cli::cli_abort("No hay problemas con el n\u00famero {txt}. Ve la lista con {.fn revisar_datos}.") }
    fijos <- setdiff(cuales, se$id)
    if (length(fijos)) { txt <- y_lista(fijos); cli::cli_warn("Estos no tienen correcci\u00f3n segura y los dejo igual: {txt}.") }
  }
  hacer <- se[se$id %in% cuales, ]
  at <- attributes(datos)
  # Los nombres al final, para no perder de vista las demás columnas
  hacer <- hacer[order(hacer$tipo == "nombre", hacer$tipo == "duplicado"), ]
  for (j in seq_len(nrow(hacer))) datos <- aplicar_correccion(datos, hacer$tipo[j], hacer$variable[j])
  for (n in c("encuestasMX", "diccionario", "codificacion")) if (!is.null(at[[n]])) attr(datos, n) <- at[[n]]
  hecho <- as.data.frame(hacer)[c("variable", "problema", "casos", "ejemplo", "propuesta")]
  attr(datos, "correcciones") <- rbind(at$correcciones, hecho)
  if (isTRUE(mensajes)) {
    if (nrow(hacer)) {
      n <- nrow(hacer); v <- num(sum(hacer$casos)); avisar(TRUE, "v" = "{n} {pl(n, 'correcci\u00f3n aplicada', 'correcciones aplicadas')}: {v} valores. El detalle est\u00e1 en {.fn ver_correcciones}.")
    }
    q <- rev[!rev$id %in% hacer$id, ]
    if (nrow(q)) { n <- nrow(q); txt <- lista_corta(unique(q$variable), 5); avisar(TRUE, "!" = "{n} {pl(n, 'problema qued\u00f3', 'problemas quedaron')} sin corregir: {txt}.") }
  }
  datos
}

preguntar_correcciones <- function(se) {
  si <- integer()
  for (p in unique(se$problema)) {
    s <- se[se$problema == p, ]
    v <- lista_corta(s$variable, 5); caso <- num(sum(s$casos))
    cli::cli_text(""); cli::cli_alert_warning("{p}")
    cli::cli_text("En {v}: {caso} casos. Ejemplo: {s$ejemplo[1]}. Propuesta: {s$propuesta[1]}.")
    op <- c("S\u00ed, corregir", "No, dejarlo as\u00ed", if (nrow(s) > 1) "Elegir variable por variable")
    m <- utils::menu(op, title = "\u00bfLo corrijo?")
    if (m == 1) si <- c(si, s$id)
    if (m == 3) for (j in seq_len(nrow(s))) if (utils::menu(c("S\u00ed", "No"), title = paste0(s$variable[j], ", ", num(s$casos[j]), " casos (", s$ejemplo[j], ")")) == 1) si <- c(si, s$id[j])
  }
  si
}

aplicar_correccion <- function(datos, tipo, v) {
  if (tipo == "nombre") { names(datos) <- limpiar_nombre(names(datos)); return(datos) }
  if (tipo == "duplicado") return(datos[!duplicated(datos), , drop = FALSE])
  x <- datos[[v]]; lab <- attr(x, "label")
  en_texto <- function(f) if (is.factor(x)) { l <- f(levels(x)); factor(l[as.integer(x)], levels = unique(l)) } else f(x)
  d <- dic_de(datos, obligatorio = FALSE)
  if (tipo %in% c("no_sabe", "no_aplica", "catalogo")) {
    cod <- d$codigos[d$codigos$variable == v, ]; ll <- llave_codigo(x); i <- match(ll, llave_codigo(cod$valor))
    x[if (tipo != "catalogo") !is.na(i) & clase_especial(cod$etiqueta)[i] == tipo else !is.na(ll) & is.na(i)] <- NA
  } else x <- switch(tipo,
    coma = { y <- trimws(as.character(x)); y <- sub("^([0-9]+),([0-9]+)$", "\\1.\\2", y); if (all(es_numero(y))) as.numeric(y) else y },
    cero = { y <- trimws(as.character(x)); a <- if (v %in% c("cvegeo", "ubica_geo")) 5 else if (v %in% c("cve_mun", "mun", "municipio")) 3 else 2
             k <- !is.na(y) & grepl("^[0-9]+$", y) & nchar(y) < a; y[k] <- formatC(as.integer(y[k]), width = a, flag = "0"); y },
    espacios = en_texto(function(z) trimws(texto_valido(z))),
    acentos = en_texto(reparar_acentos), x)
  if (!is.null(lab)) attr(x, "label") <- lab
  datos[[v]] <- x
  datos
}

reparar_acentos <- function(s) {
  s <- texto_valido(s)
  mal <- !is.na(s) & grepl("\u00c3|\u00c2", s)
  if (!any(mal)) return(s)
  r <- suppressWarnings(iconv(s[mal], "UTF-8", "windows-1252")); Encoding(r) <- "UTF-8"
  bien <- !is.na(r) & validUTF8(r)
  s[which(mal)[bien]] <- r[bien]
  s
}

#' Ver las correcciones hechas
#'
#' Lista lo que cambió [corregir_datos()], para reportarlo en tu método.
#' @param datos Data frame devuelto por [corregir_datos()].
#' @return Un data frame con `variable`, `problema`, `casos`, `ejemplo` y
#'   `propuesta`, vacío si no se corrigió nada.
#' @examples
#' x <- data.frame(cvegeo = c("1001", "09015"))
#' ver_correcciones(corregir_datos(x, "todo", mensajes = FALSE))
#' @export
ver_correcciones <- function(datos) {
  x <- attr(datos, "correcciones")
  if (is.null(x)) x <- data.frame(variable = character(), problema = character(), casos = integer(), ejemplo = character(), propuesta = character())
  rownames(x) <- NULL
  x
}
