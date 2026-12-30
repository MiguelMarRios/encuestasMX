#' Sugerencias al presionar Tab, en JupyterLab y en la consola
#'
#' Hace que la tecla Tab conozca las encuestas. Dentro de [leer_encuesta()]
#' ofrece las claves, los años, las tablas y los trimestres que existen; en
#' [calcular_indicador()], los indicadores de esa tabla; en [disenar()],
#' [estimar()] y [codificar()], sus variables. También encuentra por tema:
#' con `leer_encuesta("viol` y Tab sale la ENDIREH, y con `estimar("internet`
#' las preguntas que hablan de internet.
#'
#' Funciona donde R resuelve las sugerencias: JupyterLab, Jupyter Notebook y la
#' consola de R en una terminal. RStudio tiene las suyas y no deja cambiarlas:
#' ahí usa [teclado()]. En JupyterLab puedes hacer que salgan solas mientras
#' escribes en *Settings > Settings Editor > Code Completion*, con *Enable
#' autocompletion*.
#'
#' Lo demás se sigue completando igual que siempre. El cambio dura lo que dure
#' la sesión.
#'
#' @param encender `FALSE` para volver a como estaba.
#' @param mensajes Si es `TRUE`, dice qué hizo.
#' @return Lo que había antes, de forma invisible.
#' @examples
#' antes <- activar_sugerencias()
#' activar_sugerencias(FALSE)
#' @export
activar_sugerencias <- function(encender = TRUE, mensajes = TRUE) {
  antes <- utils::rc.getOption("custom.completer")
  if (isTRUE(encender)) {
    if (!identical(antes, completar_encuestas)) estado_teclado$completador <- antes
    utils::rc.options(custom.completer = completar_encuestas)
    avisar(mensajes, "v" = "Listo. Presiona Tab dentro de {.fn leer_encuesta}, {.fn estimar} y las dem\u00e1s.")
  } else {
    utils::rc.options(custom.completer = estado_teclado$completador)
    avisar(mensajes, "v" = "Tab vuelve a ser el de R.")
  }
  invisible(antes)
}

completar_encuestas <- function(env) {
  r <- tryCatch(sugerir(codigo_hasta_cursor(env), env$token), error = function(e) character())
  if (length(r)) { env$comps <- r; explicar_en_jupyter(r); return(invisible()) }
  # Lo que no es de encuestas lo resuelve R
  otro <- estado_teclado$completador
  if (is.function(otro)) return(otro(env))
  resuelve <- utils::getFromNamespace(".completeToken", "utils")
  if ("custom" %in% names(formals(resuelve))) return(resuelve(custom = FALSE))
  utils::rc.options(custom.completer = NULL); on.exit(utils::rc.options(custom.completer = completar_encuestas))   # R anterior a 4.4
  resuelve()
}

# R pasa s\u00f3lo el rengl\u00f3n; el n\u00facleo de Jupyter tiene la celda completa
codigo_hasta_cursor <- function(env) {
  linea <- substr(env$linebuffer, 1, env$end)
  for (f in sys.frames()) if (all(c("code", "chars_before_line", "cursor_pos") %in% ls(f))) {
    return(substr(get("code", f), 1, get("chars_before_line", f) + env$end))
  }
  linea
}

# IRkernel manda s\u00f3lo los nombres y les pone acentos graves a los que llevan comillas. En los marcos de su
# llamada (que mueren al terminar) se apaga eso y se agrega qu\u00e9 significa cada opci\u00f3n. Si cambia, no pasa nada.
explicar_en_jupyter <- function(r) {
  que <- attr(r, "que")
  for (f in sys.frames()) {
    v <- ls(f)
    if (all(c("code", "chars_before_line", "fixup") %in% v)) assign("fixup", FALSE, envir = f)
    if (!is.null(que) && all(c("request", "code", "cursor_pos") %in% v)) local({
      q <- sub("^P?[0-9][0-9A-Za-z._]*[.]? +", "", ifelse(is.na(que), "", que))
      # Lo que distingue a una pregunta de la siguiente suele ir al final. Con espacios duros no se encima
      q <- gsub(" ", "\u00a0", ifelse(nchar(q) > 64, paste0(substr(q, 1, 22), "\u2026 ", substr(q, nchar(q) - 39, nchar(q))), q)); x <- unclass(r); attributes(x) <- NULL
      assign("namedlist", function() list(`_jupyter_types_experimental` = lapply(seq_along(x), function(i) list(text = x[i], type = q[i]))), envir = f)
    })
  }
}

# La llamada abierta donde est\u00e1 el cursor: funci\u00f3n, argumentos ya escritos y si se est\u00e1 dentro de comillas
llamada_abierta <- function(txt) {
  ch <- strsplit(txt, "")[[1]]; pila <- list(); com <- ""; pal <- ""; i <- 1; n <- length(ch); ini_com <- 0
  while (i <= n) {
    x <- ch[i]
    if (nzchar(com)) {
      if (x == "\\") i <- i + 1 else if (x == com) com <- ""
    } else if (x %in% c("\"", "'")) { com <- x; ini_com <- i; pal <- "" }
    else if (x == "#") { while (i <= n && ch[i] != "\n") i <- i + 1; pal <- "" }
    else if (x %in% c("(", "[", "{")) {
      antes <- substr(txt, 1, i - nchar(pal) - 1)
      pila[[length(pila) + 1]] <- list(fn = if (x == "(") pal else "", ini = i + 1, cortes = integer(), tubo = grepl("(\\|>|%>%)\\s*$", antes), desde = i - nchar(pal)); pal <- ""
    } else if (x %in% c(")", "]", "}")) { if (length(pila)) pila[[length(pila)]] <- NULL; pal <- "" }
    else if (x == "," && length(pila)) { pila[[length(pila)]]$cortes <- c(pila[[length(pila)]]$cortes, i); pal <- "" }
    else pal <- if (grepl("[[:alnum:]._]", x)) paste0(pal, x) else ""
    i <- i + 1
  }
  if (!length(pila)) return(NULL)
  k <- length(pila); en_c <- pila[[k]]$fn == "c" && k > 1
  if (en_c) k <- k - 1
  f <- pila[[k]]; lim <- c(f$ini - 1, f$cortes, n + 1)
  args <- trimws(vapply(seq_len(length(lim) - 1), function(j) substr(txt, lim[j] + 1, lim[j + 1] - 1), ""))
  nom <- ifelse(grepl("^[[:alpha:].][[:alnum:]._]*\\s*=[^=]", paste0(args, " ")), sub("\\s*=.*$", "", args), "")
  val <- ifelse(nzchar(nom), trimws(sub("^[^=]*=", "", args)), args)
  list(fn = f$fn, tubo = f$tubo, nombres = nom, valores = val, comillas = nzchar(com), parcial = if (nzchar(com)) substr(txt, ini_com + 1, n) else pal, antes = substr(txt, 1, f$desde - 1))
}

argumento_actual <- function(f, formales) {
  k <- length(f$valores); if (nzchar(f$nombres[k])) return(f$nombres[k])
  if (f$tubo) formales <- formales[-1]
  libres <- setdiff(formales, f$nombres); j <- sum(!nzchar(f$nombres))
  if (j <= length(libres)) libres[j] else ""
}

valor_de <- function(f, formales, cual) {
  i <- match(cual, f$nombres)
  if (is.na(i)) { libres <- setdiff(if (f$tubo) formales[-1] else formales, f$nombres); i <- which(!nzchar(f$nombres))[match(cual, libres)] }
  if (is.na(i)) "" else gsub("^[\"']|[\"']$", "", f$valores[i])
}

# Qu\u00e9 tabla se est\u00e1 usando: el objeto que ya existe en la sesi\u00f3n, o el \u00faltimo leer_encuesta() escrito
tabla_en_uso <- function(f) {
  de_objeto <- function(x) {
    x <- trimws(x)
    if (!grepl("^[[:alpha:].][[:alnum:]._]*$", x) || !exists(x, envir = globalenv())) return(NULL)
    a <- attr(get(x, envir = globalenv()), "encuestasMX"); if (isTRUE(a$apilada)) a$base else a
  }
  a <- if (f$tubo) {
    tuberia <- sub("(?s).*\n(?!\\s)(?!.*\n(?!\\s))", "", f$antes, perl = TRUE)
    de_objeto(sub("^(?:[[:alnum:]._]+\\s*(?:<-|=)\\s*)?([[:alnum:]._]+)\\s*(?:\\|>|%>%)(?s:.*)$", "\\1", trimws(tuberia), perl = TRUE))
  } else de_objeto(f$valores[1])
  if (!is.null(a)) return(a)
  texto <- paste0(f$antes, paste(f$valores, collapse = ","))
  m <- regmatches(texto, gregexpr("leer_encuesta\\([^()]*\\)", texto))[[1]]
  if (!length(m)) return(NULL)
  g <- tryCatch(as.list(match.call(leer_encuesta, str2lang(m[length(m)])))[-1], error = function(e) NULL)
  if (is.null(g$encuesta) || is.null(g$edicion) || is.null(g$tabla)) return(NULL)
  list(encuesta = tolower(g$encuesta), edicion = g$edicion, tabla = tolower(g$tabla), trimestre = g$trimestre, codificada = isTRUE(g$codificar))
}

# Primero lo que empieza igual, luego lo que habla del tema
buscar_opciones <- function(claves, temas, parcial) {
  claves <- as.character(claves); p <- strsplit(plano(trimws(parcial)), " +")[[1]]; p <- p[nzchar(p)]
  if (!length(p)) return(claves)
  uno <- startsWith(plano(claves), p[1]) & length(p) == 1
  dos <- Reduce(`&`, lapply(p, function(z) grepl(paste0("(^|[^a-z0-9])", gsub("([^a-z0-9])", "[\\1]", z)), plano(paste(gsub("_", " ", claves), temas)))))
  unique(c(claves[uno], claves[dos]))
}

con_tema <- function(x, claves, temas) { attr(x, "que") <- as.character(temas)[match(gsub("^\"|\"$", "", x), as.character(claves))]; x }

sugerir <- function(txt, token = "") {
  f <- llamada_abierta(txt); if (is.null(f) || !nzchar(f$fn)) return(character())
  r <- crear_registro(); fun <- tryCatch(get(f$fn, envir = asNamespace("encuestasMX"), mode = "function", inherits = FALSE), error = function(e) NULL)
  if (is.null(fun)) return(character())
  formales <- names(formals(fun)); arg <- argumento_actual(f, formales)
  da <- function(x, comillas = TRUE) {
    if (!length(x)) return(character())
    if (!f$comillas) return(if (comillas) paste0("\"", x, "\"") else as.character(x))
    # Entre comillas, R s\u00f3lo cambia el \u00faltimo pedazo de lo escrito
    if (comillas) x else character()
  }
  if (f$fn %in% c("leer_encuesta", "marcar_encuesta")) {
    e <- tolower(valor_de(f, formales, "encuesta")); y <- valor_de(f, formales, "edicion")
    if (arg == "encuesta") { s <- resumen_encuestas(); return(con_tema(da(buscar_opciones(s$encuesta, paste(s$nombre, s$tema), f$parcial)), s$encuesta, s$tema)) }
    r <- r[r$encuesta == e, ]
    if (arg == "edicion") { x <- sort(unique(r$edicion), decreasing = TRUE); return(da(x[startsWith(as.character(x), f$parcial)], FALSE)) }
    r <- r[r$edicion == y, ]
    if (arg == "tabla") { r <- r[!duplicated(r$tabla), ]; return(con_tema(da(buscar_opciones(r$tabla, r$unidad, f$parcial)), r$tabla, r$unidad)) }
    if (arg == "trimestre") {
      t <- valor_de(f, formales, "tabla"); if (nzchar(t)) r <- r[r$tabla == t, ]
      x <- sort(unique(unlist(strsplit(stats::na.omit(r$trimestres), ",")))); return(da(x[startsWith(x, f$parcial)], FALSE))
    }
    return(character())
  }
  if (arg == "encuesta") { s <- resumen_encuestas(); return(con_tema(da(buscar_opciones(s$encuesta, paste(s$nombre, s$tema), f$parcial)), s$encuesta, s$tema)) }
  a <- tabla_en_uso(f)
  if (f$fn == "calcular_indicador" && arg == "indicador") {
    i <- crear_indicadores()
    if (!is.null(a)) i <- i[i$encuesta == sub("_.*", "", a$encuesta) & i$tabla == a$tabla, ]
    return(con_tema(da(buscar_opciones(i$indicador, i$descripcion, f$parcial)), i$indicador, i$descripcion))
  }
  if (is.null(a) || !arg %in% c("variable", "variables", "por", "denominador", "columnas", "filtro")) return(character())
  d <- buscar_dic(a$encuesta, a$edicion[1], a$tabla, a$trimestre); if (is.null(d)) return(character())
  if (arg == "filtro") {
    v <- regmatches(f$valores[length(f$valores)], regexec("([[:alpha:]][[:alnum:]._]*)\\s*(==|!=|%in%)\\s*(c\\([^)]*)?[\"']?[^\"']*$", f$valores[length(f$valores)]))[[1]]
    if (length(v)) {
      k <- d$codigos[d$codigos$variable == v[2], ]; k <- k[clase_especial(k$etiqueta) == "", ]
      cod <- isTRUE(a$codificada) || grepl("codificar\\(", f$antes)
      return(da(buscar_opciones(if (cod) k$etiqueta else k$valor, k$etiqueta, f$parcial)))
    }
    if (f$comillas) return(character())
    return(con_tema(buscar_opciones(d$variables$variable, d$variables$descripcion, f$parcial), d$variables$variable, d$variables$descripcion))
  }
  con_tema(da(buscar_opciones(d$variables$variable, d$variables$descripcion, f$parcial)), d$variables$variable, d$variables$descripcion)
}
