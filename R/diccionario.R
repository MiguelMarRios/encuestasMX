# Diccionario de una tabla: list(variables = data.frame(variable, descripcion, tipo, rango),
# codigos = data.frame(variable, valor, etiqueta)). ensanutMX entrega el suyo en el atributo "diccionario".

dic_de <- function(datos, obligatorio = TRUE) {
  propio <- attr(datos, "diccionario")
  if (!is.null(propio)) return(propio)
  a <- attr(datos, "encuestasMX")
  if (is.null(a)) {
    if (!obligatorio) return(NULL)
    cli::cli_abort(c("No s\u00e9 de qu\u00e9 encuesta es esta tabla.", "i" = "L\u00e9ela con {.fn leer_encuesta} o m\u00e1rcala con {.fn marcar_encuesta}."))
  }
  if (isTRUE(a$apilada)) a <- a$base
  d <- buscar_dic(a$encuesta, a$edicion[1], a$tabla, a$trimestre)
  if (is.null(d) && obligatorio) {
    nombre <- etiqueta_encuesta(a)
    cli::cli_abort(c("No tengo el diccionario de la {nombre}, tabla {.val {a$tabla}}.",
                     "i" = "{.fn resumen_encuestas} dice qu\u00e9 encuestas traen diccionario.",
                     "i" = "Tambi\u00e9n puedes dar el tuyo con {.fn poner_diccionario}."))
  }
  d
}

buscar_dic <- function(encuesta, edicion, tabla, trimestre = NULL) {
  v <- dic_inegi$variables
  v <- v[v$encuesta == encuesta & v$tabla == tabla, ]
  if (!nrow(v)) return(NULL)
  aviso <- NULL
  if (encuesta == "enoe") {
    # El primer trimestre lleva el cuestionario ampliado y los demás, el básico
    hay <- unique(v[c("edicion", "trimestre")]); hay$t <- as.integer(as.character(hay$trimestre))
    if (edicion < min(hay$edicion)) return(NULL)
    t <- if (is.null(trimestre)) 1 else trimestre
    mismos <- hay[(hay$t == 1) == (t == 1), ]; if (!nrow(mismos)) mismos <- hay
    e <- mismos[which.min(abs(mismos$edicion + mismos$t / 10 - edicion - t / 10)), ]
    v <- v[v$edicion == e$edicion & v$trimestre == e$trimestre, ]
    if (e$edicion != edicion) aviso <- paste0(e$edicion, ", trimestre ", e$t)
  } else {
    v <- v[v$edicion == edicion & (is.null(trimestre) | v$trimestre == as.character(trimestre %||% "")), ]
    if (!nrow(v)) return(NULL)
  }
  con <- which(!is.na(v$codigos))
  partes <- strsplit(as.character(dic_inegi$codigos[v$codigos[con]]), "\u001e", fixed = TRUE)
  par <- strsplit(as.character(unlist(partes)), "\u001f", fixed = TRUE)
  cod <- data.frame(variable = rep(as.character(v$variable[con]), lengths(partes)),
                    valor = vapply(par, `[`, "", 1), etiqueta = vapply(par, `[`, "", 2))
  ne <- v[v$ne != "", ]
  if (nrow(ne)) cod <- rbind(cod, data.frame(variable = as.character(ne$variable), valor = as.character(ne$ne), etiqueta = "No especificado"))
  vars <- data.frame(variable = as.character(v$variable), descripcion = as.character(v$descripcion),
                     tipo = as.character(v$tipo), rango = as.character(v$rango))
  list(variables = vars, codigos = cod, aviso = aviso)
}

#' Consultar el diccionario de una encuesta
#'
#' Dice qué significa cada columna y cada código, sin abrir los PDF del
#' INEGI. Puedes buscar por palabra: encuentra igual con o sin acentos.
#'
#' Hay diccionarios de casi todas las encuestas; [resumen_encuestas()] dice de
#' cuáles. Salen de los datos abiertos del INEGI. En la ENOE se usa el del
#' trimestre más cercano con el mismo cuestionario (ampliado o básico). La
#' Intercensal 2025 no tiene uno en un formato que se pueda leer; para esa
#' usa [poner_diccionario()].
#'
#' @param datos Tabla de [leer_encuesta()], de [marcar_encuesta()] o de
#'   `ensanutMX::leer_ensanut()`.
#' @param buscar Opcional: palabra o palabras que deben aparecer en el
#'   nombre, la descripción o las respuestas.
#' @return Un data frame con `variable`, `descripcion` y `respuestas`.
#' @examples
#' x <- data.frame(folioviv = "1", foliohog = "1", ubica_geo = "09007", sexo_jefe = 2,
#'                 upm = 1, est_dis = 1, factor = 1)
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' consultar_diccionario(x, "sexo")
#' @export
consultar_diccionario <- function(datos, buscar = NULL) {
  d <- dic_de(datos)
  resp <- vapply(split(paste(d$codigos$valor, "=", d$codigos$etiqueta), d$codigos$variable),
                 function(x) paste0(paste(utils::head(x, 12), collapse = "; "), if (length(x) > 12) paste0("; y ", length(x) - 12, " m\u00e1s") else ""), "")
  out <- data.frame(variable = d$variables$variable, descripcion = d$variables$descripcion,
                    respuestas = unname(resp[d$variables$variable]))
  out$respuestas[is.na(out$respuestas)] <- ""
  if (!is.null(buscar)) {
    todo <- plano(paste(out$variable, out$descripcion, out$respuestas))
    ok <- Reduce(`&`, lapply(strsplit(plano(buscar[1]), " +")[[1]], function(p) grepl(p, todo, fixed = TRUE)))
    out <- out[ok, ]
    if (!nrow(out)) cli::cli_inform(c("i" = "Nada en el diccionario menciona {.val {buscar}}."))
  }
  rownames(out) <- NULL
  out
}

# Sin iconv(): quitar acentos con TRANSLIT da resultados distintos en Mac, Windows y Linux
plano <- function(x) {
  x <- gsub("[\u0300-\u036f]", "", enc2utf8(as.character(x)))
  tolower(chartr("\u00e1\u00e9\u00ed\u00f3\u00fa\u00fc\u00f1\u00c1\u00c9\u00cd\u00d3\u00da\u00dc\u00d1", "aeiouunAEIOUUN", x))
}

#' Usar tu propio diccionario
#'
#' Para encuestas que el paquete no trae. Con él funcionan
#' [consultar_diccionario()], [revisar_datos()], [corregir_datos()] y
#' [codificar()].
#'
#' @param datos Un data frame.
#' @param variables Data frame con `variable` y `descripcion`.
#' @param codigos Data frame con `variable`, `valor` y `etiqueta`.
#' @return `datos` con el diccionario guardado.
#' @examples
#' x <- data.frame(p1 = c(1, 2, 9))
#' x <- poner_diccionario(x, data.frame(variable = "p1", descripcion = "¿Tiene agua diario?"),
#'                        data.frame(variable = "p1", valor = c(1, 2, 9),
#'                                   etiqueta = c("Sí", "No", "No sabe")))
#' codificar(x)
#' @export
poner_diccionario <- function(datos, variables, codigos) {
  if (!all(c("variable", "descripcion") %in% names(variables))) cli::cli_abort("{.arg variables} necesita las columnas variable y descripcion.")
  if (!all(c("variable", "valor", "etiqueta") %in% names(codigos))) cli::cli_abort("{.arg codigos} necesita las columnas variable, valor y etiqueta.")
  for (v in c("tipo", "rango")) if (is.null(variables[[v]])) variables[[v]] <- rep("", nrow(variables))
  variables <- as.data.frame(lapply(variables[c("variable", "descripcion", "tipo", "rango")], as.character))
  codigos <- as.data.frame(lapply(codigos[c("variable", "valor", "etiqueta")], as.character))
  if (anyDuplicated(variables$variable)) cli::cli_abort("Hay variables repetidas en {.arg variables}.")
  if (anyDuplicated(codigos[c("variable", "valor")])) cli::cli_abort("Hay c\u00f3digos repetidos para una misma variable.")
  attr(datos, "diccionario") <- list(variables = variables, codigos = codigos)
  datos
}

# "No sabe" y "no aplica" no son respuestas: se separan para que no entren a los cálculos.
# Las reglas son estrechas a propósito: "Hospitales no especificados" sí es una actividad válida.
clase_especial <- function(etiqueta) {
  e <- plano(etiqueta)
  cosa <- "(edad|anos|parentesco|pais|mes|dia|grado|municipio|entidad federativa|renglon|lengua|lengua indigena|campo de formacion academica|ocupaciones|region|sexo)"
  nosabe <- grepl(paste0("^no (sabe|supo|responde|respondio|contesto|especificad[oa]|especifico|recuerda|quiso dar|quiso responder|quiso contestar)\\b|^(ns|nr|ns/nr|n/e|ne)$|^sin informacion$|^ignorad[oa]$|^",
                         cosa, " no especificad[oa]s?\\b|^no especificad[oa] (edad|anos)\\b"), e)
  noaplica <- grepl("^no aplica\\b|^blanco\\b|^n/a$", e)
  ifelse(nosabe, "no_sabe", ifelse(noaplica, "no_aplica", ""))
}

# Los códigos se comparan como número cuando lo son: "01" y 1 son el mismo
llave_codigo <- function(x) {
  # Sobre los valores distintos: una encuesta tiene cientos de miles de renglones y pocos c\u00f3digos
  u <- unique(x); llave_unica(u)[match(x, u)]
}

llave_unica <- function(x) {
  x <- trimws(texto_valido(as.character(x))); x[x %in% c("", "NA", ".")] <- NA
  esnum <- !is.na(x) & grepl("^-?[0-9]+([.]0+)?$", x)
  x[esnum] <- sub("^(-?)0+(?=[0-9])", "\\1", sub("[.]0+$", "", x[esnum]), perl = TRUE)
  x
}

# Un archivo le\u00eddo sin decir su codificaci\u00f3n trae bytes que no son UTF-8
texto_valido <- function(x) {
  mal <- !is.na(x) & !validUTF8(x)
  if (any(mal)) x[mal] <- iconv(x[mal], "windows-1252", "UTF-8", sub = "?")
  x
}

es_numero <- function(x) is.na(x) | grepl("^-?[0-9]*[.]?[0-9]+([eE][-+]?[0-9]+)?$", x)

# Llaves, diseño y claves geográficas nunca se codifican
intocables <- function(datos) {
  a <- attr(datos, "encuestasMX"); x <- c("cve_ent", "cve_mun", "cvegeo", "ent", "mun", "ubica_geo", "entidad", "municipio", "folio_i", "folio_int")
  reg <- if (is.null(a)) NULL else tryCatch(registro_de(a, if (isTRUE(a$apilada)) NULL else a$tabla), error = function(e) NULL)
  if (!is.null(reg)) x <- c(x, llaves_de(reg), reg$upm, reg$estrato, reg$factor)
  c(stats::na.omit(x), grep("^[.]|^(fac|ponde)(_|$)|^factor", names(datos), value = TRUE))
}

# Una variable numérica puede traer catálogo sólo para sus códigos especiales (edad 99) o con
# etiquetas que repiten el número ("12 años"): se queda como número.
es_medida <- function(valores, etiquetas, presentes) {
  sp <- clase_especial(etiquetas) != ""
  v <- valores[!sp]; e <- etiquetas[!sp]
  if (!all(es_numero(presentes[!presentes %in% valores[sp]]))) return(FALSE)
  if (!length(v)) return(TRUE)
  n <- suppressWarnings(as.numeric(gsub("[^0-9]", "", e)))
  # "A\u00f1os" repetido en todos, o "nueve a\u00f1os de escolaridad": el c\u00f3digo ya es la cantidad
  if (length(v) > 5 && (mean(duplicated(e)) > 0.7 || mean(grepl("\\banos?\\b", plano(e)) & !grepl("[0-9]", e)) > 0.7)) return(TRUE)
  if (length(v) > 5 && mean((n == suppressWarnings(as.numeric(v))) %in% TRUE) > 0.5) return(TRUE)
  p <- setdiff(stats::na.omit(unique(presentes)), valores[sp])
  length(p) > 10 && mean(p %in% v) < 0.3
}
