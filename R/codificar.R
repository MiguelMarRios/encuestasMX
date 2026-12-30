#' Codificar una encuesta: de números a respuestas
#'
#' Cambia los códigos por las respuestas del cuestionario (`2` pasa a
#' "Mujer"), pone como vacío lo que no es una respuesta ("no sabe", "no
#' aplica") y le pega a cada columna su descripción, que RStudio muestra al
#' abrir la tabla. Avisa cuántas respuestas quedaron vacías y conserva,
#' señalados, los códigos que no están en el diccionario.
#'
#' En las cantidades conserva el 0 aunque el diccionario lo llame "No aplica":
#' en `anios_esc` de la ENOE ahí está también quien no tiene escolaridad.
#'
#' Algunas encuestas (MOLEC, MOPRADEF, ENTI) marcan con un 0 que no está en su
#' diccionario a quien no le tocó la pregunta: se toma como "no aplica" y se
#' avisa en cuáles variables.
#'
#' No toca las llaves, el diseño muestral ni las claves geográficas, así que
#' la tabla sigue sirviendo para [unir_tablas()], [disenar()] y [estimar()].
#' [armonizar()] y [calcular_indicador()] necesitan los códigos originales:
#' úsalos antes de codificar.
#'
#' @param datos Tabla con diccionario; ver [consultar_diccionario()].
#' @param variables Opcional: columnas a codificar. Por omisión, todas.
#' @param no_respuesta `"vacio"` (por omisión) deja como `NA` "no sabe" y "no
#'   aplica"; `"conservar"` los deja como una respuesta más.
#' @param mensajes Si es `TRUE`, resume lo que hizo.
#' @return `datos`, con factores donde había códigos y números donde hay
#'   cantidades. El atributo `"codificacion"` guarda el detalle por variable:
#'   cuántos "no sabe", "no aplica" y códigos desconocidos había.
#' @examples
#' x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", sexo_jefe = c(1, 2, 2),
#'                 educa_jefe = c("06", "10", "04"), edad_jefe = c(40, 35, 71),
#'                 upm = 1:3, est_dis = 1, factor = 100)
#' x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
#' codificar(x)[, c("sexo_jefe", "educa_jefe", "edad_jefe")]
#' @export
codificar <- function(datos, variables = NULL, no_respuesta = c("vacio", "conservar"), mensajes = TRUE) {
  no_respuesta <- match.arg(no_respuesta)
  d <- dic_de(datos)
  if (!is.null(variables)) {
    faltan <- setdiff(variables, names(datos))
    if (length(faltan)) { txt <- y_lista(faltan); cli::cli_abort("Estas columnas no est\u00e1n en los datos: {txt}.") }
  }
  if (!is.null(d$aviso) && isTRUE(mensajes)) cli::cli_inform(c("i" = "Uso el diccionario de la ENOE de {d$aviso}, el m\u00e1s cercano con el mismo cuestionario."))
  nombres <- names(datos)
  en <- if (is.null(variables)) nombres else variables
  en <- setdiff(en, intocables(datos))
  desc <- stats::setNames(d$variables$descripcion, d$variables$variable)
  por_var <- split(d$codigos[c("valor", "etiqueta")], d$codigos$variable)
  tipo <- stats::setNames(d$variables$tipo, d$variables$variable)
  log <- list(); ceros <- character()
  for (v in en) {
    x <- datos[[v]]
    if (is.factor(x) || is.logical(x) || !v %in% names(desc)) next
    ll <- llave_codigo(x); cod <- por_var[[v]]
    if (is.null(cod)) {
      # Sin códigos: sólo pasa a número si el diccionario dice que lo es
      if (is.character(x) && identical(unname(tipo[v]), "N") && all(es_numero(ll))) datos[[v]] <- as.numeric(ll)
      log[[v]] <- data.frame(variable = v, tipo = "sin c\u00f3digos", no_sabe = 0L, no_aplica = 0L, desconocidos = 0L)
      next
    }
    cod$valor <- llave_codigo(cod$valor); cod <- cod[!duplicated(cod$valor) & !is.na(cod$valor), ]
    esp <- clase_especial(cod$etiqueta)
    medida <- es_medida(cod$valor, cod$etiqueta, ll)
    if (medida) esp[es_cero_dudoso(cod$valor, esp)] <- ""
    i <- match(ll, cod$valor); cl <- esp[i]
    if (!medida && catalogo_ajeno(!is.na(ll) & is.na(i), ll)) {
      log[[v]] <- data.frame(variable = v, tipo = "sin c\u00f3digos", no_sabe = 0L, no_aplica = 0L, desconocidos = 0L)
      next
    }
    # Un 0 sin explicaci\u00f3n cuando las respuestas empiezan en 1: a esa persona no le toc\u00f3 la pregunta
    if (!medida && !"0" %in% cod$valor && "1" %in% cod$valor && any(ll == "0", na.rm = TRUE)) {
      cod <- rbind(cod, data.frame(valor = "0", etiqueta = "No aplica (0 sin explicaci\u00f3n en el diccionario)")); esp <- c(esp, "no_aplica")
      ceros <- c(ceros, v); i <- match(ll, cod$valor); cl <- esp[i]
    }
    ns <- sum(cl == "no_sabe", na.rm = TRUE); na <- sum(cl == "no_aplica", na.rm = TRUE)
    raros <- if (medida) character() else setdiff(stats::na.omit(unique(ll)), cod$valor)
    if (medida) {
      if (no_respuesta == "vacio") ll[!is.na(cl) & cl != ""] <- NA
      datos[[v]] <- as.numeric(ll)
    } else {
      usar <- if (no_respuesta == "vacio") esp == "" else rep(TRUE, length(esp))
      et <- cod$etiqueta
      rep_ <- et %in% et[duplicated(et)]; et[rep_] <- paste0(et[rep_], " (", cod$valor[rep_], ")")
      niv <- c(cod$valor[usar], raros)
      lab <- c(et[usar], if (length(raros)) paste0("C\u00f3digo ", raros, " (no est\u00e1 en el diccionario)"))
      if (no_respuesta == "vacio") ll[!is.na(cl) & cl != ""] <- NA
      # En catálogos largos (ocupaciones, municipios) se dejan sólo los niveles que aparecen
      if (length(niv) > 40) { s <- niv %in% ll; niv <- niv[s]; lab <- lab[s] }
      datos[[v]] <- factor(ll, levels = niv, labels = lab)
    }
    log[[v]] <- data.frame(variable = v, tipo = if (medida) "cantidad" else "respuestas", no_sabe = ns, no_aplica = na,
                           desconocidos = if (length(raros)) sum(ll %in% raros) else 0L)
  }
  for (v in intersect(nombres, names(desc))) attr(datos[[v]], "label") <- unname(desc[v])
  log <- if (length(log)) do.call(rbind, unname(log)) else data.frame(variable = character(), tipo = character(), no_sabe = integer(), no_aplica = integer(), desconocidos = integer())
  a <- attr(datos, "encuestasMX"); if (!is.null(a)) { a$codificada <- TRUE; attr(datos, "encuestasMX") <- a }
  attr(datos, "diccionario") <- d
  attr(datos, "codificacion") <- log
  if (isTRUE(mensajes)) {
    r <- sum(log$tipo == "respuestas"); m <- sum(log$tipo == "cantidad")
    txt <- paste0("Codifiqu\u00e9 ", r, pl(r, " variable", " variables"), " con sus respuestas", if (m) paste0(" y dej\u00e9 ", m, " como cantidades") else "", ".")
    avisar(TRUE, "v" = "{txt}")
    if (no_respuesta == "vacio" && sum(log$no_sabe) > 0) {
      s <- log[order(-log$no_sabe), ]; s <- s[s$no_sabe > 0, ]
      txt <- paste0(num(sum(s$no_sabe)), " respuestas \u201cno sabe\u201d o \u201cno especificado\u201d quedaron vac\u00edas; las que m\u00e1s: ",
                    y_lista(paste0(s$variable, " (", num(s$no_sabe), ")")[seq_len(min(4, nrow(s)))]), ".")
      avisar(TRUE, "i" = "{txt}")
    }
    if (length(ceros)) {
      txt <- paste0(length(ceros), pl(length(ceros), " variable trae", " variables traen"), " un 0 que el diccionario no explica: ", lista_corta(ceros),
                    ". Lo tom\u00e9 como \u201cno aplica\u201d, que es como el INEGI suele marcar a quien no le toca la pregunta.")
      avisar(TRUE, "i" = "{txt}")
    }
    if (any(log$desconocidos > 0)) {
      s <- log[log$desconocidos > 0, ]
      txt <- paste0(nrow(s), pl(nrow(s), " variable trae", " variables traen"), " c\u00f3digos que no est\u00e1n en el diccionario: ", lista_corta(s$variable), ". Los conserv\u00e9 se\u00f1alados.")
      avisar(TRUE, "!" = "{txt}")
    }
  }
  datos
}

# En una cantidad, 0 = "No aplica" mezcla a quien tiene cero con a quien no se le pregunt\u00f3
# (a\u00f1os de escolaridad en la ENOE). Vaciarlo sesgar\u00eda el promedio, as\u00ed que se queda y se se\u00f1ala.
es_cero_dudoso <- function(valor, clase) valor == "0" & clase == "no_aplica"

exige_crudos <- function(datos, fun) {
  if (isTRUE(attr(datos, "encuestasMX")$codificada))
    cli::cli_abort(c("{.fn {fun}} necesita los c\u00f3digos originales y esta tabla ya est\u00e1 codificada.",
                     "i" = "Usa {.fn {fun}} antes de {.fn codificar}, o vuelve a leer la tabla."))
}
