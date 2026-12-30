# Reproduce cifras publicadas por el INEGI con los microdatos reales.
# Descarga unos 300 MB, así que sólo corre con ENCUESTASMX_VALIDAR=true.

saltar <- function() {
  skip_on_cran()
  skip_if_not(identical(Sys.getenv("ENCUESTASMX_VALIDAR"), "true"), "Pon ENCUESTASMX_VALIDAR=true para verificar cifras oficiales.")
  skip_if_not_installed("importinegi")
}

test_that("ENIGH 2024: ingreso corriente promedio trimestral de 77,864 pesos", {
  saltar()
  h <- leer_encuesta("enigh", 2024, "concentrado", mensajes = FALSE)
  r <- calcular_indicador(h, "ingreso_corriente", mensajes = FALSE)
  expect_equal(round(r$estimacion), 77864)
  e <- calcular_indicador(h, "ingreso_corriente", por = "cve_ent", mensajes = FALSE)
  expect_equal(round(e$estimacion[e$cve_ent == "09"]), 110685)
  expect_equal(round(e$estimacion[e$cve_ent == "06"]), 86241)
})

test_that("ENOE 2025-IV: desocupación 2.5 %, participación 59.3 %, informalidad 55.0 %, PEA 61.3 millones", {
  saltar()
  s <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4, mensajes = FALSE)
  expect_equal(round(calcular_indicador(s, "tasa_desocupacion", mensajes = FALSE)$estimacion, 1), 2.5)
  expect_equal(round(calcular_indicador(s, "tasa_participacion", mensajes = FALSE)$estimacion, 1), 59.3)
  expect_equal(round(calcular_indicador(s, "tasa_informalidad", mensajes = FALSE)$estimacion, 1), 55.0)
  expect_equal(round(calcular_indicador(s, "poblacion_economicamente_activa", mensajes = FALSE)$estimacion / 1e6, 1), 61.3)
  e <- calcular_indicador(s, "tasa_desocupacion", por = "cve_ent", mensajes = FALSE)
  expect_equal(round(e$estimacion[e$cve_ent == "09"], 1), 3.3)
  expect_equal(round(e$estimacion[e$cve_ent == "27"], 1), 4.2)
})

test_that("ENVIPE 2026: 74.0 % se siente insegura en su entidad", {
  saltar()
  p <- leer_encuesta("envipe", 2026, "tper_vic1", mensajes = FALSE)
  expect_equal(round(calcular_indicador(p, "percepcion_inseguridad_entidad", mensajes = FALSE)$estimacion, 1), 74.0)
})

test_that("Intercensal 2025: 758,987 personas en viviendas particulares de Colima", {
  saltar()
  ic <- leer_encuesta("intercensal", 2025, "personas", estado = "Colima", mensajes = FALSE)
  expect_equal(round(calcular_indicador(ic, "poblacion", mensajes = FALSE)$estimacion), 758987)
})

test_that("Intercensal 2025: 54.9 % de afiliaci\u00f3n a servicios de salud en Oaxaca", {
  saltar()
  ic <- leer_encuesta("intercensal", 2025, "personas", estado = "Oaxaca", mensajes = FALSE)
  expect_equal(round(calcular_indicador(ic, "pct_afiliacion_salud", mensajes = FALSE)$estimacion, 1), 54.9)
})

test_that("ENIGH 2022 a 2024: el ingreso corriente creci\u00f3 10.6 % real, con las mismas marcas de significancia", {
  saltar()
  a <- leer_encuesta("enigh", 2022, "concentrado", mensajes = FALSE)
  b <- leer_encuesta("enigh", 2024, "concentrado", mensajes = FALSE)
  x <- apilar_ediciones(a, b, variables = c("ing_cor", "ubica_geo"), mensajes = FALSE)
  x$cve_ent <- substr(sprintf("%05s", x$ubica_geo), 1, 2)
  # Deflactor impl\u00edcito en las cifras publicadas: 70,391 pesos de 2024 / 63,695.46 pesos corrientes de 2022
  defl <- 70391 / 63695.46
  r <- comparar_ediciones(x, "ing_cor", deflactor = defl, mensajes = FALSE)
  expect_equal(round(r$cambio_pct, 1), 10.6)
  expect_true(r$significativa)
  e <- comparar_ediciones(x, "ing_cor", por = "cve_ent", deflactor = defl, mensajes = FALSE)
  expect_equal(round(e$est_2022[e$cve_ent == "09"]), 98698)
  expect_equal(round(e$cambio_pct[e$cve_ent == "09"], 1), 12.1)
  # Diferencias que el INEGI marca como no significativas: Aguascalientes (3.8 %) y Chihuahua (2.0 %)
  expect_false(e$significativa[e$cve_ent == "01"])
  expect_false(e$significativa[e$cve_ent == "08"])
  # Y una ca\u00edda que s\u00ed lo es: Chiapas (-6.7 %)
  expect_equal(round(e$cambio_pct[e$cve_ent == "07"], 1), -6.7)
  expect_true(e$significativa[e$cve_ent == "07"])
})

test_that("ENOE antigua y ENOEN: desocupación de 3.4 % en 2019-IV y de 3.66 % en 2021-IV", {
  saltar()
  s19 <- leer_encuesta("enoe", 2019, "sdem", trimestre = 4, mensajes = FALSE)
  s21 <- leer_encuesta("enoe", 2021, "sdem", trimestre = 4, mensajes = FALSE)
  expect_equal(round(calcular_indicador(s19, "tasa_desocupacion", mensajes = FALSE)$estimacion, 1), 3.4)
  expect_equal(round(calcular_indicador(s21, "tasa_desocupacion", mensajes = FALSE)$estimacion, 2), 3.66)
  x <- apilar_ediciones(s19, s21, mensajes = FALSE)
  x$.universo <- as.numeric(x$r_def) == 0 & as.numeric(x$c_res) %in% c(1, 3) & as.numeric(x$eda) >= 15 & as.numeric(x$eda) <= 97
  x$des <- as.numeric(as.numeric(x$clase2) == 2 & x$.universo); x$pea <- as.numeric(as.numeric(x$clase1) == 1 & x$.universo)
  r <- comparar_ediciones(x, "des", denominador = "pea", mensajes = FALSE)
  expect_equal(round(r[["est_2019-T4"]], 1), 3.4)
  expect_equal(round(r[["est_2021-T4"]], 2), 3.66)
  expect_true(r$significativa)
})

test_that("ENIGH tradicional 2014: ingreso corriente de 39,719 pesos, y la ruptura con la Nueva serie se detecta", {
  saltar()
  t14 <- leer_encuesta("enigh_tradicional", 2014, "concentrado", mensajes = FALSE)
  expect_equal(round(calcular_indicador(t14, "ingreso_corriente", mensajes = FALSE)$estimacion), 39719)
  n16 <- leer_encuesta("enigh", 2016, "concentrado", mensajes = FALSE)
  expect_error(apilar_ediciones(t14, n16, variables = "ing_cor", mensajes = FALSE), "series distintas")
})

test_that("ENVIPE 2015 a 2023: se siente insegura en su entidad", {
  saltar()
  oficial <- c("2015" = 73.2, "2016" = 72.4, "2017" = 74.3, "2018" = 79.4, "2019" = 78.9, "2021" = 75.6, "2022" = 75.9, "2023" = 74.6)
  for (y in names(oficial)) {
    x <- leer_encuesta("envipe", as.integer(y), "tper_vic1", mensajes = FALSE)
    expect_equal(round(calcular_indicador(x, "percepcion_inseguridad_entidad", mensajes = FALSE)$estimacion, 1), oficial[[y]], info = y)
  }
})

test_that("ENDUTIH: internet 83.1 % (2024) y 86.1 % (2025), computadora 38.1 %", {
  saltar()
  a <- leer_encuesta("endutih", 2024, "usuarios", mensajes = FALSE); b <- leer_encuesta("endutih", 2025, "usuarios", mensajes = FALSE)
  # El INEGI publica 86.1 a partir de 104.9 entre 121.9 millones; sin redondear es 86.05
  expect_equal(calcular_indicador(a, "usuarios_internet", mensajes = FALSE)$estimacion, 83.1, tolerance = 6e-4)
  expect_equal(calcular_indicador(b, "usuarios_internet", mensajes = FALSE)$estimacion, 86.1, tolerance = 6e-4)
  expect_equal(round(calcular_indicador(b, "usuarios_computadora", mensajes = FALSE)$estimacion, 1), 38.1)
})

test_that("ENSU: inseguro vivir en su ciudad, cuatro trimestres", {
  saltar()
  for (z in list(c(2025, 2, 63.2), c(2025, 4, 63.8), c(2026, 2, 59.8), c(2026, 3, 58.1))) {
    x <- leer_encuesta("ensu", z[1], "cb", trimestre = z[2], mensajes = FALSE)
    expect_equal(round(calcular_indicador(x, "percepcion_inseguridad_ciudad", mensajes = FALSE)$estimacion, 1), z[3])
  }
})

test_that("ENCIG 2025, ENBIARE 2021, MOPRADEF 2023 y 2024, ENADID 2023", {
  saltar()
  e <- leer_encuesta("encig", 2025, "principal", mensajes = FALSE)
  expect_equal(round(calcular_indicador(e, "satisfaccion_agua", mensajes = FALSE)$estimacion, 1), 51.4)
  b <- leer_encuesta("enbiare", 2021, "tenbiare", mensajes = FALSE)
  expect_equal(round(calcular_indicador(b, "satisfaccion_vida", mensajes = FALSE)$estimacion, 2), 8.45)
  expect_equal(round(calcular_indicador(leer_encuesta("mopradef", 2023, "tmopradef", mensajes = FALSE), "activa_fisicamente", mensajes = FALSE)$estimacion, 1), 39.8)
  expect_equal(round(calcular_indicador(leer_encuesta("mopradef", 2024, "tmopradef", mensajes = FALSE), "activa_fisicamente", mensajes = FALSE)$estimacion, 1), 41.1)
  p <- leer_encuesta("enadid", 2023, "tsdem", mensajes = FALSE)
  expect_equal(round(calcular_indicador(p, "poblacion", mensajes = FALSE)$estimacion / 1e6, 1), 129.5)
})
