crear_indicadores <- function() {
  i <- function(encuesta, tabla, indicador, descripcion, unidad, calculo, oficial)
    data.frame(encuesta, tabla, indicador, descripcion, unidad, calculo, oficial)
  rbind(
    i("enigh", "concentrado", "ingreso_corriente", "Ingreso corriente promedio trimestral por hogar", "pesos por trimestre",
      "Media de ing_cor ponderada por hogares.", "ENIGH 2024: 77,864 pesos (nacional)"),
    i("enigh", "concentrado", "gasto_corriente_monetario", "Gasto corriente monetario promedio trimestral por hogar", "pesos por trimestre",
      "Media de gasto_mon ponderada por hogares.", NA),
    i("enoe", "sdem", "tasa_participacion", "Tasa de participaci\u00f3n econ\u00f3mica", "% de la poblaci\u00f3n de 15 a\u00f1os o m\u00e1s",
      "Poblaci\u00f3n econ\u00f3micamente activa (clase1 = 1) entre poblaci\u00f3n de 15 a\u00f1os o m\u00e1s.", "ENOE 2025-IV: 59.3 %"),
    i("enoe", "sdem", "tasa_desocupacion", "Tasa de desocupaci\u00f3n", "% de la PEA",
      "Poblaci\u00f3n desocupada (clase2 = 2) entre PEA.", "ENOE 2025-IV: 2.5 %"),
    i("enoe", "sdem", "tasa_informalidad", "Tasa de informalidad laboral (TIL1)", "% de la poblaci\u00f3n ocupada",
      "Ocupados en empleo informal (emp_ppal = 1) entre ocupados.", "ENOE 2025-IV: 55.0 %"),
    i("enoe", "sdem", "poblacion_economicamente_activa", "Poblaci\u00f3n econ\u00f3micamente activa", "personas",
      "Total ponderado de clase1 = 1.", "ENOE 2025-IV: 61.3 millones"),
    i("envipe", "tper_vic1", "percepcion_inseguridad_entidad", "Poblaci\u00f3n que se siente insegura en su entidad", "% de la poblaci\u00f3n de 18 a\u00f1os o m\u00e1s",
      "ap4_3_3 = 2 (inseguro) entre todas las personas, incluidas las que no respondieron.", "ENVIPE 2026: 74.0 %"),
    i("envipe", "tper_vic1", "percepcion_inseguridad_municipio", "Poblaci\u00f3n que se siente insegura en su municipio o alcald\u00eda", "% de la poblaci\u00f3n de 18 a\u00f1os o m\u00e1s",
      "ap4_3_2 = 2 entre todas las personas.", NA),
    i("envipe", "tper_vic1", "percepcion_inseguridad_colonia", "Poblaci\u00f3n que se siente insegura en su colonia o localidad", "% de la poblaci\u00f3n de 18 a\u00f1os o m\u00e1s",
      "ap4_3_1 = 2 entre todas las personas.", NA),
    i("ensu", "cb", "percepcion_inseguridad_ciudad", "Poblaci\u00f3n que considera inseguro vivir en su ciudad", "% de la poblaci\u00f3n urbana de 18 a\u00f1os o m\u00e1s",
      "bp1_1 = 2 entre todas las personas.", "ENSU 2026, tercer trimestre: 58.1 %"),
    i("endutih", "usuarios", "usuarios_internet", "Personas que usaron internet", "% de la poblaci\u00f3n de 6 a\u00f1os o m\u00e1s",
      "p7_1 = 1 entre todas las personas.", "ENDUTIH 2025: 86.1 %"),
    i("endutih", "usuarios", "usuarios_computadora", "Personas que usaron computadora, laptop o tablet", "% de la poblaci\u00f3n de 6 a\u00f1os o m\u00e1s",
      "p6_1 = 1 entre todas las personas.", "ENDUTIH 2025: 38.1 %"),
    i("endutih", "hogares", "hogares_internet", "Hogares con conexi\u00f3n a internet", "% de los hogares", "p4_4 = 1 entre todos los hogares.", NA),
    i("encig", "principal", "percepcion_corrupcion", "Poblaci\u00f3n que considera frecuente o muy frecuente la corrupci\u00f3n en su estado",
      "% de la poblaci\u00f3n urbana de 18 a\u00f1os o m\u00e1s", "p3_2 = 1 o 2 entre todas las personas.", NA),
    i("encig", "principal", "satisfaccion_agua", "Poblaci\u00f3n satisfecha o muy satisfecha con el servicio de agua potable",
      "% de la poblaci\u00f3n urbana de 18 a\u00f1os o m\u00e1s", "p4_1a = 1 o 2 entre todas las personas.", "ENCIG 2025: 51.4 %"),
    i("enbiare", "tenbiare", "satisfaccion_vida", "Satisfacci\u00f3n con la vida actual", "promedio, de 0 a 10", "Media de pa1.", "ENBIARE 2021: 8.45"),
    i("mopradef", "tmopradef", "activa_fisicamente", "Poblaci\u00f3n que hace deporte o ejercicio en su tiempo libre", "% de la poblaci\u00f3n urbana de 18 a\u00f1os o m\u00e1s",
      "p1 = 1 entre todas las personas. Hasta 2024: en 2025 cambiaron la muestra y la definici\u00f3n.", "MOPRADEF 2024: 41.1 %"),
    i("enadid", "tsdem", "poblacion", "Poblaci\u00f3n en viviendas particulares habitadas", "personas", "Total ponderado de personas.", "ENADID 2023: 129.5 millones"),
    i("intercensal", "personas", "poblacion", "Poblaci\u00f3n en viviendas particulares habitadas", "personas",
      "Total ponderado de personas.", "Intercensal 2025, Colima: 758,987"),
    i("intercensal", "personas", "pct_mujeres", "Mujeres", "% de la poblaci\u00f3n", "sexo = 3 entre todas las personas.", NA),
    i("intercensal", "personas", "pct_afiliacion_salud", "Personas afiliadas a servicios de salud", "% de la poblaci\u00f3n",
      "dhsersal1 distinto de 9 (no afiliada) y 99 (no especificado) entre todas las personas.", "Intercensal 2025: Ciudad de M\u00e9xico 80.1 %, Nuevo Le\u00f3n 89.1 %, Oaxaca 54.9 %")
  )
}

#' Indicadores oficiales disponibles
#'
#' Los indicadores que [calcular_indicador()] reproduce con la definición del
#' INEGI, y la cifra oficial con la que se verificó cada uno.
#'
#' @inheritParams encuestas_disponibles
#' @return Un data frame con una fila por indicador.
#' @examples
#' indicadores_disponibles("enoe")
#' @export
indicadores_disponibles <- function(encuesta = NULL) {
  x <- crear_indicadores()
  if (!is.null(encuesta)) x <- x[x$encuesta %in% tolower(encuesta), ]
  rownames(x) <- NULL
  x
}

#' Calcular un indicador oficial
#'
#' Reproduce un indicador con la definición, el universo y el diseño
#' muestral que usa el INEGI, en total o por grupos, con su precisión.
#'
#' @param datos Tabla de [leer_encuesta()].
#' @param indicador Nombre de [indicadores_disponibles()].
#' @param por Opcional: variables para desagregar. `"cve_ent"` siempre está
#'   disponible y agrega el nombre del estado.
#' @inheritParams estimar
#' @return Un data frame como el de [estimar()], con una columna
#'   `indicador`.
#' @examplesIf interactive()
#' enoe <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
#' calcular_indicador(enoe, "tasa_desocupacion")
#' calcular_indicador(enoe, "tasa_desocupacion", por = "cve_ent")
#' @export
calcular_indicador <- function(datos, indicador, por = NULL, confianza = 0.90, mensajes = TRUE) {
  exige_crudos(datos, "calcular_indicador")
  a <- attr(datos, "encuestasMX")
  if (is.null(a)) cli::cli_abort("Lee la tabla con {.fn leer_encuesta} o m\u00e1rcala con {.fn marcar_encuesta}.")
  cat <- crear_indicadores()
  fam <- registro_de(a, a$tabla)$familia
  info <- cat[cat$indicador == indicador & cat$encuesta == fam, ]
  if (!nrow(info)) {
    ok <- y_lista(cat$indicador[cat$encuesta == fam])
    cli::cli_abort(c("La {toupper(fam)} no tiene el indicador {.val {indicador}}.", "i" = "Tiene: {ok}."))
  }
  # La cifra de referencia s\u00f3lo se muestra si es de esta misma edici\u00f3n
  if (!identical(a$encuesta, fam) || !grepl(as.character(a$edicion[1]), info$oficial %||% "") ||
      (fam == "ensu" && !isTRUE(a$trimestre == 3)) || (fam == "enoe" && !isTRUE(a$trimestre == 4))) info$oficial <- NA
  if (info$tabla != a$tabla && !(fam == "ensu" && a$tabla == "cb_sec1_2_3")) cli::cli_abort("Ese indicador se calcula con la tabla {.val {info$tabla}}, no con {.val {a$tabla}}.")
  datos <- agregar_cve_ent(datos, fam)
  n <- function(x) suppressWarnings(as.numeric(as.character(x)))
  universo <- NULL; den <- NULL; tipo <- "media"; esc <- NULL
  if (fam == "enigh") {
    var <- c(ingreso_corriente = "ing_cor", gasto_corriente_monetario = "gasto_mon")[[indicador]]
  } else if (fam == "enoe") {
    datos$.universo <- n(datos$r_def) == 0 & n(datos$c_res) %in% c(1, 3) & n(datos$eda) >= 15 & n(datos$eda) <= 97
    datos$.pob <- 1
    datos$.pea <- as.numeric(n(datos$clase1) == 1)
    datos$.ocupada <- as.numeric(n(datos$clase2) == 1)
    datos$.desocupada <- as.numeric(n(datos$clase2) == 2)
    datos$.informal <- as.numeric(n(datos$clase2) == 1 & n(datos$emp_ppal) == 1)
    universo <- quote(.universo)
    par <- switch(indicador,
      tasa_participacion = c(".pea", ".pob"), tasa_desocupacion = c(".desocupada", ".pea"),
      tasa_informalidad = c(".informal", ".ocupada"), poblacion_economicamente_activa = c(".pea", NA))
    var <- par[1]; if (!is.na(par[2])) den <- par[2] else tipo <- "total"
  } else if (fam == "envipe") {
    col <- c(percepcion_inseguridad_entidad = "ap4_3_3", percepcion_inseguridad_municipio = "ap4_3_2",
             percepcion_inseguridad_colonia = "ap4_3_1")[[indicador]]
    datos$.inseguro <- as.numeric(n(datos[[col]]) == 2)
    var <- ".inseguro"
  } else if (fam %in% c("ensu", "endutih", "encig", "mopradef")) {
    r <- list(percepcion_inseguridad_ciudad = list("bp1_1", 2), usuarios_internet = list("p7_1", 1), usuarios_computadora = list("p6_1", 1),
              hogares_internet = list("p4_4", 1), percepcion_corrupcion = list("p3_2", 1:2), satisfaccion_agua = list("p4_1a", 1:2),
              activa_fisicamente = list("p1", 1))[[indicador]]
    if (indicador == "activa_fisicamente" && any(a$edicion > 2024))
      cli::cli_abort(c("En 2025 el MOPRADEF cambi\u00f3 su muestra y su definici\u00f3n.", "i" = "Este indicador reproduce la cifra del INEGI hasta 2024."))
    datos$.si <- as.numeric(n(datos[[r[[1]]]]) %in% r[[2]]); var <- ".si"
  } else if (fam == "enbiare") {
    var <- "pa1"
  } else if (fam == "enadid") {
    datos$.uno <- 1; var <- ".uno"; tipo <- "total"
  } else if (fam == "intercensal") {
    datos$.uno <- 1
    datos$.mujer <- as.numeric(n(datos$sexo) == 3)
    datos$.afiliada <- as.numeric(!n(datos$dhsersal1) %in% c(9, 99))
    var <- c(poblacion = ".uno", pct_mujeres = ".mujer", pct_afiliacion_salud = ".afiliada")[[indicador]]
    if (indicador == "poblacion") tipo <- "total"
  }
  # Sólo las columnas que se usan: con millones de registros ahorra casi toda la memoria
  reg <- registro_de(a)
  usar <- unique(c(reg$upm, reg$estrato, reg$factor, ".edicion", ".universo", var, den, por))
  datos <- datos[intersect(usar, names(datos))]
  attr(datos, "encuestasMX") <- a
  d <- disenar(datos, mensajes = FALSE)
  if (!is.null(universo)) d <- d[d$variables$.universo, ]
  r <- estimar(d, var, por = por, tipo = tipo, denominador = den, confianza = confianza, mensajes = FALSE)
  if ("cve_ent" %in% por && requireNamespace("territorioMX", quietly = TRUE)) {
    r$nombre_estado <- territorioMX::as_nombre_estado(r$cve_ent)
    r <- r[order(r$cve_ent), c("cve_ent", "nombre_estado", setdiff(names(r), c("cve_ent", "nombre_estado")))]
    rownames(r) <- NULL
  }
  r <- cbind(indicador = indicador, r)
  if (isTRUE(mensajes)) {
    txt <- paste0(info$descripcion, " (", info$unidad, "), ", etiqueta_encuesta(a), ".")
    avisar(TRUE, "v" = "{txt}")
    if (!is.na(info$oficial)) avisar(TRUE, "i" = "Cifra oficial de referencia: {info$oficial}.")
    nb <- sum(r$precision == "baja")
    if (nb) avisar(TRUE, "!" = "{nb} estimaci{if (nb == 1) '\u00f3n tiene' else 'ones tienen'} precisi\u00f3n baja.")
  }
  r
}

agregar_cve_ent <- function(datos, encuesta) {
  if (!"cve_ent" %in% names(datos)) {
    fuente <- intersect(c("ubica_geo", "cvegeo", "ent"), names(datos))
    if (length(fuente)) datos$cve_ent <- formatC(as.integer(substr(sprintf("%s", datos[[fuente[1]]]), 1, if (fuente[1] == "ent") 2 else 2)), width = 2, flag = "0")
  } else datos$cve_ent <- formatC(as.integer(datos$cve_ent), width = 2, flag = "0")
  datos
}
