tamanos <- c("Menos de 2,500", "2,500 a 14,999", "15,000 a 99,999", "100,000 y m\u00e1s")

mapas_armonizar <- function() list(
  enigh = list(geo = "ubica_geo", sexo = "sexo_jefe", mujer = 2, edad = "edad_jefe", tam = "tam_loc",
               tam_map = c("1" = 4, "2" = 3, "3" = 2, "4" = 1)),
  enoe = list(ent = c("cve_ent", "ent"), mun = c("cve_mun", "mun"), sexo = "sex", mujer = 2, edad = "eda", tam = c("t_loc_tri", "t_loc"),
              tam_map = c("1" = 4, "2" = 3, "3" = 2, "4" = 1)),
  envipe = list(geo = "cvegeo", sexo = "sexo", mujer = 2, edad = "edad", tam = NULL),
  intercensal = list(ent = "cve_ent", mun = "cve_mun", sexo = "sexo", mujer = 3, edad = "edad", tam = "tamloc",
                     tam_map = c("1" = 1, "2" = 2, "3" = 3, "4" = 3, "5" = 4))
)

# Para las dem\u00e1s encuestas: los nombres que usa el INEGI y, para el tama\u00f1o de localidad, el diccionario
mapa_comun <- function(datos) {
  hay <- function(v) { v <- intersect(v, names(datos)); if (length(v)) v[1] else NULL }
  m <- list(ent = hay(c("cve_ent", "ent", "entidad")), mun = hay(c("cve_mun", "mun")), sexo = hay(c("sexo", "sex")) %||% "", mujer = 2,
            edad = hay(c("edad", "edad_v", "eda")) %||% "", tam = NULL)
  tam <- hay(c("tloc", "t_loc", "tam_loc")); d <- dic_de(datos, obligatorio = FALSE)
  if (!is.null(tam) && !is.null(d)) {
    k <- d$codigos[d$codigos$variable == tam, ]; e <- plano(k$etiqueta)
    donde <- ifelse(grepl("^menor|menos de|hasta 2 ?,?499", e) & grepl("2 ?,?500|2 ?,?499", e), 1, ifelse(grepl("2 ?,?500", e), 2, ifelse(grepl("15 ?,?000|15 mil", e), 3, ifelse(grepl("100", e), 4, NA))))
    if (nrow(k) && !anyNA(donde[clase_especial(k$etiqueta) == ""])) { m$tam <- tam; m$tam_map <- stats::setNames(donde, llave_codigo(k$valor)) }
  }
  m
}

#' Armonizar variables comunes
#'
#' Agrega a cualquier tabla de [leer_encuesta()] las mismas variables con el
#' mismo nombre y las mismas categorías, para comparar encuestas sin
#' recodificar cada vez: `cve_ent`, `cvegeo` (cuando la encuesta identifica
#' el municipio), `mujer` (lógica), `edad` y `tamano_localidad`.
#'
#' En la ENIGH `concentrado`, sexo y edad son los de la persona que encabeza
#' el hogar. La ENVIPE no publica tamaño de localidad, sino dominio urbano o
#' rural, así que ahí `tamano_localidad` queda vacío.
#'
#' @param datos Tabla de [leer_encuesta()].
#' @param mensajes Si es `TRUE`, dice qué agregó.
#' @return `datos` con las columnas armonizadas al final.
#' @examples
#' x <- data.frame(UPM = 1, EST_DIS = 1, FACTOR = 1, UBICA_GEO = "09007", SEXO_JEFE = 2,
#'                 EDAD_JEFE = 40, TAM_LOC = 1)
#' armonizar(marcar_encuesta(x, "enigh", 2024, "concentrado"))
#' @export
armonizar <- function(datos, mensajes = TRUE) {
  a <- attr(datos, "encuestasMX")
  if (is.null(a)) cli::cli_abort("Lee la tabla con {.fn leer_encuesta} o m\u00e1rcala con {.fn marcar_encuesta}.")
  exige_crudos(datos, "armonizar")
  fam <- registro_de(a, a$tabla)$familia
  m <- mapas_armonizar()[[fam]]
  if (is.null(m)) m <- mapa_comun(datos)
  primera <- function(v) { v <- intersect(v, names(datos)); if (length(v)) v[1] else NULL }
  m$ent <- primera(m$ent); m$mun <- primera(m$mun); m$tam <- primera(m$tam)
  dos <- function(x, w) formatC(suppressWarnings(as.integer(x)), width = w, flag = "0")
  if (!is.null(m$geo) && m$geo %in% names(datos)) {
    g <- dos(datos[[m$geo]], 5)
    datos$cve_ent <- substr(g, 1, 2); datos$cvegeo <- g
  } else if (!is.null(m$ent)) {
    datos$cve_ent <- dos(datos[[m$ent]], 2)
    if (!is.null(m$mun)) datos$cvegeo <- paste0(datos$cve_ent, dos(datos[[m$mun]], 3))
  }
  if (m$sexo %in% names(datos)) datos$mujer <- suppressWarnings(as.integer(datos[[m$sexo]])) == m$mujer
  if (m$edad %in% names(datos)) {
    e <- suppressWarnings(as.integer(datos[[m$edad]]))
    e[e == 999 | (fam %in% c("enoe", "envipe") & e == 99)] <- NA
    d <- dic_de(datos, obligatorio = FALSE)
    if (!is.null(d)) {
      k <- d$codigos[d$codigos$variable == m$edad, ]
      e[e %in% suppressWarnings(as.integer(k$valor[clase_especial(k$etiqueta) == "no_sabe"]))] <- NA
    }
    datos$edad <- e
  }
  if (!is.null(m$tam)) {
    k <- m$tam_map[as.character(suppressWarnings(as.integer(datos[[m$tam]])))]
    datos$tamano_localidad <- factor(tamanos[k], levels = tamanos)
  } else datos$tamano_localidad <- factor(NA, levels = tamanos)
  if ("cvegeo" %in% names(datos) && requireNamespace("territorioMX", quietly = TRUE)) {
    malas <- !is.na(datos$cvegeo) & !territorioMX::es_cvegeo(datos$cvegeo)
    if (any(malas)) datos$cvegeo[malas] <- NA
  }
  if (isTRUE(mensajes)) {
    hay <- intersect(c("cve_ent", "cvegeo", "mujer", "edad", "tamano_localidad"), names(datos))
    txt <- y_lista(hay)
    avisar(TRUE, "v" = "Agregu\u00e9 {txt}.")
  }
  datos
}
