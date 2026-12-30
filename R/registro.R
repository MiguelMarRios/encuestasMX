fila <- function(encuesta, ediciones, tabla, unidad, llaves, diseno, upm, estrato, factor, niveles, serie, panel,
                 validada, lectura, trimestres = NA_character_, familia = encuesta)
  data.frame(encuesta, familia, edicion = ediciones, trimestres, tabla, unidad, llaves, diseno, upm, estrato, factor,
             niveles, serie, panel, validada, lectura)

crear_registro <- function() {
  if (is.null(memoria$registro)) memoria$registro <- rbind(crear_registro_original(), crear_registro_abiertos())
  memoria$registro
}

# Se arma una vez por sesi\u00f3n
memoria <- new.env(parent = emptyenv())

# Encuestas que se leen de los datos abiertos del INEGI; registro_abiertos sale de data-raw/abiertos.R
crear_registro_abiertos <- function() {
  a <- registro_abiertos
  urbana <- "nacional urbano, ciudades de inter\u00e9s"; ent <- "nacional, entidad"; ne <- "nacional, urbano y rural, entidad"
  niveles <- c(ensu = urbana, endutih = ne, endireh = ne, enadid = "nacional, entidad, tama\u00f1o de localidad",
               enadis = "nacional; por entidad, seg\u00fan el grupo de estudio", enape = "nacional", enasic = "nacional, urbano y rural",
               enbiare = ent, encig = "nacional urbano y entidad, en ciudades de 100 mil y m\u00e1s", encuci = "nacional, urbano y rural",
               enif = "nacional, urbano y rural, regi\u00f3n", ensafi = ent, enti = ent, enut = ent,
               molec = "nacional urbano, 32 ciudades de 100 mil y m\u00e1s", mopradef = "nacional urbano, 32 ciudades de 100 mil y m\u00e1s",
               envipe = "nacional, entidad, \u00e1rea metropolitana")
  serie <- unname(ifelse(a$encuesta == "envipe", "ENVIPE (desde 2011)", nombres_encuestas()[a$encuesta]))
  data.frame(encuesta = a$encuesta, familia = a$encuesta, edicion = a$edicion, trimestres = a$trimestre, tabla = a$tabla, unidad = a$unidad,
             llaves = a$llaves, diseno = a$diseno, upm = a$upm, estrato = a$estrato, factor = a$factor, niveles = unname(niveles[a$encuesta]),
             serie = serie, panel = a$encuesta == "ensu", validada = verificadas_abiertas(a), lectura = "abiertos")
}

# Tablas en las que las pruebas reproducen una cifra publicada (tests/testthat/test-oficiales.R)
verificadas_abiertas <- function(a) {
  id <- paste(a$encuesta, a$edicion, ifelse(is.na(a$trimestre), "", a$trimestre), a$tabla)
  id %in% c(paste("envipe", c(2015:2019, 2021:2023), "", "tper_vic1"), paste("endutih", 2024:2025, "", "usuarios"),
            paste("ensu", c(2025, 2025, 2026, 2026), c(2, 4, 2, 3), "cb"), paste("mopradef", 2023:2024, "", "tmopradef"),
            "enbiare 2021  tenbiare", "encig 2025  principal", "enadid 2023  tsdem")
}

nombres_encuestas <- function() c(
  enigh = "ENIGH", enigh_nc = "ENIGH (Nueva construcci\u00f3n)", enigh_tradicional = "ENIGH (tradicional)", enoe = "ENOE", envipe = "ENVIPE",
  intercensal = "Encuesta Intercensal", ensanut = "ENSANUT Continua", ensu = "ENSU", endutih = "ENDUTIH", endireh = "ENDIREH", enadid = "ENADID",
  enadis = "ENADIS", enape = "ENAPE", enasic = "ENASIC", enbiare = "ENBIARE", encig = "ENCIG", encuci = "ENCUCI", enif = "ENIF", ensafi = "ENSAFI",
  enti = "ENTI", enut = "ENUT", molec = "MOLEC", mopradef = "MOPRADEF")

temas_encuestas <- function() c(
  enigh = "Ingresos y gastos de los hogares", enigh_nc = "Ingresos y gastos de los hogares", enigh_tradicional = "Ingresos y gastos de los hogares",
  enoe = "Ocupaci\u00f3n y empleo", envipe = "Victimizaci\u00f3n y percepci\u00f3n de seguridad", intercensal = "Poblaci\u00f3n y vivienda",
  ensanut = "Salud y nutrici\u00f3n", ensu = "Seguridad p\u00fablica urbana", endutih = "Internet, celular y computadora en los hogares",
  endireh = "Violencia contra las mujeres y relaciones en los hogares", enadid = "Din\u00e1mica demogr\u00e1fica: fecundidad, migraci\u00f3n, vivienda",
  enadis = "Discriminaci\u00f3n", enape = "Acceso y permanencia en la educaci\u00f3n", enasic = "Cuidados", enbiare = "Bienestar autorreportado",
  encig = "Calidad de servicios p\u00fablicos, tr\u00e1mites y corrupci\u00f3n", encuci = "Cultura c\u00edvica", enif = "Inclusi\u00f3n financiera",
  ensafi = "Salud financiera", enti = "Trabajo infantil", enut = "Uso del tiempo", molec = "Lectura", mopradef = "Deporte y ejercicio f\u00edsico")

crear_registro_original <- function() {
  ns <- c(2016, 2018, 2020, 2022, 2024)
  viejas <- c(2008, 2010, 2012, 2014)
  s_ns <- "ENIGH Nueva serie (desde 2016)"
  s_nc <- "ENIGH Nueva construcci\u00f3n de variables (2008 a 2014)"
  s_tr <- "ENIGH tradicional (hasta 2014)"
  s_enoe <- "ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)"
  s_envipe <- "ENVIPE (desde 2011)"
  s_eic <- "Intercensales y muestra censal"
  ni_enigh <- "nacional, entidad, tama\u00f1o de localidad"
  ni_enoe <- "nacional, entidad, ciudades autorrepresentadas"
  ni_env <- "nacional, entidad, \u00e1rea metropolitana"
  ni_eic <- "nacional, entidad, municipio, localidades de 50 mil y m\u00e1s"
  ni_ens <- "nacional, regi\u00f3n, urbano y rural; por entidad, s\u00f3lo al juntar 2020 a 2024"
  s_ens <- "ENSANUT Continua (desde 2020)"
  hog <- "folioviv, foliohog"; per <- "folioviv, foliohog, numren"
  enoe_llaves <- function(ent) {
    v <- paste("cd_a", ent, "con, v_sel", sep = ", ")
    c(viv = v, hog = paste(v, "n_hog, h_mud", sep = ", "), per = paste(v, "n_hog, h_mud, n_ren", sep = ", "))
  }
  enoe_bloque <- function(ediciones, trimestres, ent, estrato, factor, validada) {
    k <- enoe_llaves(ent)
    rbind(
      fila("enoe", ediciones, "viv", "viviendas", k[["viv"]], TRUE, "upm", estrato, factor, ni_enoe, s_enoe, TRUE, FALSE, "importinegi", trimestres),
      fila("enoe", ediciones, "hog", "hogares", k[["hog"]], TRUE, "upm", estrato, factor, ni_enoe, s_enoe, TRUE, FALSE, "importinegi", trimestres),
      fila("enoe", ediciones, "sdem", "personas", k[["per"]], TRUE, "upm", estrato, factor, ni_enoe, s_enoe, TRUE, validada, "importinegi", trimestres),
      fila("enoe", ediciones, "coe1", "personas de 12 a\u00f1os o m\u00e1s", k[["per"]], FALSE, NA, NA, NA, ni_enoe, s_enoe, TRUE, FALSE, "importinegi", trimestres),
      fila("enoe", ediciones, "coe2", "personas de 12 a\u00f1os o m\u00e1s", k[["per"]], FALSE, NA, NA, NA, ni_enoe, s_enoe, TRUE, FALSE, "importinegi", trimestres))
  }
  rbind(
    fila("enigh", ns, "viviendas", "viviendas", "folioviv", TRUE, "upm", "est_dis", "factor", ni_enigh, s_ns, FALSE, FALSE, "importinegi"),
    fila("enigh", ns, "hogares", "hogares", hog, FALSE, NA, NA, NA, ni_enigh, s_ns, FALSE, FALSE, "importinegi"),
    fila("enigh", ns, "concentrado", "hogares", hog, TRUE, "upm", "est_dis", "factor", ni_enigh, s_ns, FALSE, ns >= 2022, "importinegi"),
    fila("enigh", ns, "poblacion", "personas", per, FALSE, NA, NA, NA, ni_enigh, s_ns, FALSE, FALSE, "importinegi"),
    fila("enigh", ns, "ingresos", "ingresos de cada persona", per, FALSE, NA, NA, NA, ni_enigh, s_ns, FALSE, FALSE, "importinegi"),
    fila("enigh_nc", viejas, "concentrado", "hogares", hog, TRUE, "upm", "est_dis", "factor_hog", ni_enigh, s_nc, FALSE, FALSE, "importinegi", familia = "enigh"),
    fila("enigh_nc", viejas, "hogares", "hogares", hog, FALSE, NA, NA, NA, ni_enigh, s_nc, FALSE, FALSE, "importinegi", familia = "enigh"),
    fila("enigh_nc", viejas, "poblacion", "personas", per, FALSE, NA, NA, NA, ni_enigh, s_nc, FALSE, FALSE, "importinegi", familia = "enigh"),
    fila("enigh_tradicional", viejas, "concentrado", "hogares", hog, TRUE, "upm", "est_dis", "factor_hog", ni_enigh, s_tr, FALSE, viejas == 2014, "importinegi", familia = "enigh"),
    fila("enigh_tradicional", viejas, "hogares", "hogares", hog, FALSE, NA, NA, NA, ni_enigh, s_tr, FALSE, FALSE, "importinegi", familia = "enigh"),
    fila("enigh_tradicional", viejas, "poblacion", "personas", per, FALSE, NA, NA, NA, ni_enigh, s_tr, FALSE, FALSE, "importinegi", familia = "enigh"),
    enoe_bloque(2005:2019, "1,2,3,4", "ent", "est_d", "fac", 2005:2019 == 2019),
    enoe_bloque(2020, "1", "ent", "est_d", "fac", FALSE),
    enoe_bloque(2020, "3,4", "ent", "est_d_tri", "fac_tri", FALSE),
    enoe_bloque(2021:2022, "1,2,3,4", "ent", "est_d_tri", "fac_tri", 2021:2022 == 2021),
    enoe_bloque(2023:2026, "1,2,3,4", "cve_ent", "est_d_tri", "fac_tri", 2023:2026 == 2025),
    fila("envipe", 2024:2026, "tvivienda", "viviendas", "id_viv", FALSE, NA, NA, NA, ni_env, s_envipe, FALSE, FALSE, "inegi"),
    fila("envipe", 2024:2026, "thogar", "hogares", "id_viv, id_hog", TRUE, "upm_dis", "est_dis", "fac_hog", ni_env, s_envipe, FALSE, FALSE, "inegi"),
    fila("envipe", 2024:2026, "tsdem", "personas", "id_viv, id_hog, id_per", TRUE, "upm_dis", "est_dis", "fac_hog", ni_env, s_envipe, FALSE, FALSE, "inegi"),
    fila("envipe", 2024:2026, "tper_vic1", "personas de 18 a\u00f1os o m\u00e1s", "id_viv, id_hog, id_per", TRUE, "upm_dis", "est_dis", "fac_ele", ni_env, s_envipe, FALSE, 2024:2026 == 2026, "inegi"),
    fila("envipe", 2024:2026, "tper_vic2", "personas de 18 a\u00f1os o m\u00e1s", "id_viv, id_hog, id_per", TRUE, "upm_dis", "est_dis", "fac_ele", ni_env, s_envipe, FALSE, FALSE, "inegi"),
    fila("envipe", 2024:2026, "tmod_vic", "delitos", "id_viv, id_hog, id_per", TRUE, "upm_dis", "est_dis", "fac_del", ni_env, s_envipe, FALSE, FALSE, "inegi"),
    fila("ensanut", 2020:2025, "hogar", "hogares", "folio_i", TRUE, "upm", "est_sel", "ponde_f", ni_ens, s_ens, FALSE, 2020:2025 %in% 2021:2022, "ensanutMX"),
    fila("ensanut", 2020:2025, "integrantes", "personas", "folio_i, folio_int", TRUE, "upm", "est_sel", "ponde_f", ni_ens, s_ens, FALSE, FALSE, "ensanutMX"),
    fila("intercensal", 2025, "viviendas", "viviendas", "id_viv", TRUE, "upm", "estrato", "factor", ni_eic, s_eic, FALSE, FALSE, "importinegi"),
    fila("intercensal", 2025, "personas", "personas", "id_viv, id_persona", TRUE, "upm", "estrato", "factor", ni_eic, s_eic, FALSE, TRUE, "importinegi")
  )
}

#' Encuestas disponibles
#'
#' Qué encuestas, ediciones y tablas sabe leer, unir y analizar el paquete:
#' su unidad de análisis, sus llaves para unir tablas, su diseño muestral,
#' los niveles para los que la muestra es representativa, la serie a la que
#' pertenece cada edición y si las cifras oficiales ya se reprodujeron.
#'
#' @param encuesta Opcional: una o varias claves, como `"enigh"`, `"enoe"` o
#'   `"endutih"`. [resumen_encuestas()] da la lista completa.
#' @return Un data frame con una fila por encuesta, edición y tabla. La
#'   columna `diseno` dice si la tabla trae las variables del diseño muestral;
#'   las que no, se unen con [unir_tablas()] a una que sí. `panel` marca las
#'   encuestas que entrevistan a las mismas viviendas en varias olas.
#' @examples
#' encuestas_disponibles()
#' encuestas_disponibles("enoe")
#' @export
encuestas_disponibles <- function(encuesta = NULL) {
  r <- crear_registro()
  if (!is.null(encuesta)) {
    encuesta <- tolower(encuesta)
    malas <- setdiff(encuesta, r$encuesta)
    if (length(malas)) {
      txt <- y_lista(malas); ok <- y_lista(unique(r$encuesta))
      cli::cli_abort(c("No conozco {txt}.", "i" = "Por ahora el paquete trae: {ok}."))
    }
    r <- r[r$encuesta %in% encuesta, ]
  }
  rownames(r) <- NULL
  r
}

#' Resumen de las encuestas que trae el paquete
#'
#' Una fila por encuesta, con su tema, las ediciones que se pueden leer y sus
#' tablas. Para el detalle de cada tabla usa [encuestas_disponibles()].
#'
#' @return Un data frame con `encuesta`, `nombre`, `tema`, `ediciones`,
#'   `tablas` y `diccionario` (si el paquete trae el suyo).
#' @examples
#' resumen_encuestas()
#' @export
resumen_encuestas <- function() {
  r <- crear_registro(); e <- unique(r$encuesta)
  con <- as.character(unique(dic_inegi$variables$encuesta))
  out <- data.frame(encuesta = e, nombre = unname(nombres_encuestas()[e]), tema = unname(temas_encuestas()[e]),
                    ediciones = vapply(e, function(x) rango_texto(r$edicion[r$encuesta == x]), ""),
                    tablas = vapply(e, function(x) length(unique(r$tabla[r$encuesta == x])), 1L), diccionario = e %in% c(con, "ensanut"))
  rownames(out) <- NULL
  out
}

buscar_registro <- function(encuesta, edicion, tabla, trimestre = NULL) {
  r <- crear_registro()
  i <- which(r$encuesta == encuesta & r$edicion == edicion[1] & r$tabla == tabla)
  if (length(i) > 1 || (length(i) && !is.na(r$trimestres[i[1]]))) {
    if (is.null(trimestre)) trimestre <- 1
    i <- i[vapply(strsplit(r$trimestres[i], ","), function(t) as.character(trimestre) %in% trimws(t), TRUE)]
    if (!length(i)) {
      porque <- if (encuesta == "enoe") "En el segundo trimestre de 2020 el INEGI levant\u00f3 la ETOE, por tel\u00e9fono, que no es comparable."
                else "Mira los trimestres de cada tabla con {.code encuestas_disponibles(\"{encuesta}\")}."
      cli::cli_abort(c("No hay microdatos de la tabla {.val {tabla}} de la {toupper(encuesta)} {edicion[1]}, trimestre {trimestre}.", "i" = porque))
    }
  }
  if (!length(i)) {
    disp <- r[r$encuesta == encuesta, ]
    if (!nrow(disp)) {
      txt <- y_lista(unique(r$encuesta))
      cli::cli_abort(c("No conozco la encuesta {.val {encuesta}}.", "i" = "Disponibles: {txt}."))
    }
    ed <- rango_texto(unique(disp$edicion)); tb <- y_lista(unique(disp$tabla))
    cli::cli_abort(c("No tengo registrada la tabla {.val {tabla}} de la {toupper(encuesta)} {edicion[1]}.",
                     "i" = "Ediciones: {ed}. Tablas: {tb}."))
  }
  r[i[1], ]
}

rango_texto <- function(x) {
  x <- sort(unique(x))
  if (length(x) > 6 && all(diff(x) == 1)) return(paste(x[1], "a", x[length(x)]))
  y_lista(x)
}

registro_de <- function(a, tabla = NULL) {
  # ensanutMX trae el dise\u00f1o de cada tabla ya reconocido
  if (!is.null(a$registro)) return(a$registro)
  if (isTRUE(a$apilada)) a <- a$base
  if (is.null(tabla)) tabla <- if (is.null(a$diseno_de)) a$tabla else a$diseno_de
  buscar_registro(a$encuesta, a$edicion, tabla, a$trimestre)
}

llaves_de <- function(reg) trimws(strsplit(reg$llaves, ",")[[1]])

revisar_diseno <- function(datos, reg) {
  if (!isTRUE(reg$diseno)) return(invisible(TRUE))
  faltan <- setdiff(c(reg$upm, reg$estrato, reg$factor), names(datos))
  if (length(faltan)) {
    txt <- y_lista(faltan)
    cli::cli_abort("La tabla no trae las variables del dise\u00f1o muestral que esperaba: {txt}.")
  }
  invisible(TRUE)
}
