simular <- function(n_upm = 60, por_upm = 8, semilla = 1) {
  set.seed(semilla)
  upm <- rep(seq_len(n_upm), each = por_upm)
  efecto <- rnorm(n_upm, 0, 0.3)[upm]
  data.frame(UPM = upm, EST_DIS = rep(1:6, each = n_upm * por_upm / 6), FACTOR = 100,
             ING_COR = exp(10 + efecto + rnorm(length(upm), 0, .5)),
             UBICA_GEO = rep(c("09007", "15058", "14039"), length.out = length(upm)),
             SEXO_JEFE = rep(1:2, length.out = length(upm)), EDAD_JEFE = 30 + upm %% 40, TAM_LOC = rep(1:4, length.out = length(upm)))
}

test_that("el registro describe encuestas y avisa con claridad", {
  r <- encuestas_disponibles()
  expect_true(all(c("enigh", "enoe", "envipe", "intercensal") %in% r$encuesta))
  expect_false(anyNA(r[r$diseno, c("upm", "estrato", "factor")]))
  expect_false(anyNA(r$llaves))
  expect_error(encuestas_disponibles("noexiste"), "No conozco")
  expect_error(marcar_encuesta(simular(), "enigh", 2019, "concentrado"), "Ediciones")
  expect_error(marcar_encuesta(data.frame(a = 1), "enigh", 2024, "concentrado"), "no trae")
})

test_that("disenar usa UPM, estratos y factor, y filtra después de armar el diseño", {
  x <- marcar_encuesta(simular(), "enigh", 2024, "concentrado")
  expect_equal(attr(x, "encuestasMX")$encuesta, "enigh")
  expect_message(d <- disenar(x), "60 UPM en 6 estratos")
  expect_s3_class(d, "survey.design")
  expect_equal(sum(weights(d)), 100 * nrow(x))
  d2 <- disenar(x, filtro = edad_jefe >= 50, mensajes = FALSE)
  expect_equal(nrow(d2$variables), sum(x$edad_jefe >= 50))
  expect_error(disenar(simular()), "No s\u00e9")
})

test_that("estimar da medias, proporciones, totales y razones con precisión", {
  x <- marcar_encuesta(simular(), "enigh", 2024, "concentrado")
  x$mujer <- x$sexo_jefe == 2
  d <- disenar(x, mensajes = FALSE)
  m <- estimar(d, "ing_cor", mensajes = FALSE)
  expect_equal(m$estimacion, weighted.mean(x$ing_cor, x$factor))
  expect_true(m$error_estandar > 0 && m$li < m$estimacion && m$ls > m$estimacion)
  # El efecto de conglomerado hace el error mayor que el de muestreo simple
  srs <- sd(x$ing_cor) / sqrt(nrow(x))
  expect_gt(m$error_estandar, srs)
  p <- estimar(d, "mujer", mensajes = FALSE)
  expect_equal(p$estimacion, 50)
  t <- estimar(d, "ing_cor", tipo = "total", mensajes = FALSE)
  expect_equal(t$estimacion, sum(x$ing_cor * 100))
  r <- estimar(d, "ing_cor", denominador = "factor", escala = 1, mensajes = FALSE)
  expect_equal(r$estimacion, sum(x$ing_cor * 100) / sum(x$factor * 100))
  g <- estimar(d, "ing_cor", por = "ubica_geo", mensajes = FALSE)
  expect_equal(nrow(g), 3)
  expect_equal(g$estimacion[g$ubica_geo == "09007"],
               weighted.mean(x$ing_cor[x$ubica_geo == "09007"], x$factor[x$ubica_geo == "09007"]))
  expect_equal(sum(g$n_muestra), nrow(x))
  expect_true(all(levels(g$precision) == c("alta", "moderada", "baja", "sin dato")))
  expect_error(estimar(d, "nada"), "No encontr")
  x$texto <- "a"; d <- disenar(x, mensajes = FALSE)
  expect_error(estimar(d, "texto"), "no es num")
})

test_that("estimar advierte cuando la precisión es baja", {
  x <- marcar_encuesta(simular(n_upm = 12, por_upm = 2), "enigh", 2024, "concentrado")
  x$raro <- as.numeric(seq_len(nrow(x)) == 1)
  d <- disenar(x, mensajes = FALSE)
  expect_message(r <- estimar(d, "raro"), "precisi\u00f3n baja")
  expect_equal(as.character(r$precision), "baja")
})

test_that("armonizar deja las mismas columnas en todas las encuestas", {
  x <- armonizar(marcar_encuesta(simular(), "enigh", 2024, "concentrado"), mensajes = FALSE)
  expect_true(all(c("cve_ent", "cvegeo", "mujer", "edad", "tamano_localidad") %in% names(x)))
  expect_equal(unique(x$cve_ent), c("09", "15", "14"))
  expect_equal(as.character(x$tamano_localidad[x$tam_loc == 1][1]), "100,000 y m\u00e1s")
  ic <- data.frame(UPM = 1:4, ESTRATO = 1, FACTOR = 1, CVE_ENT = "6", CVE_MUN = "2", SEXO = c(1, 3, 3, 1),
                   EDAD = c(20, 999, 40, 101), TAMLOC = c(1, 2, 4, 5))
  ic <- armonizar(marcar_encuesta(ic, "intercensal", 2025, "personas"), mensajes = FALSE)
  expect_equal(ic$cvegeo[1], "06002")
  expect_equal(ic$mujer, c(FALSE, TRUE, TRUE, FALSE))
  expect_equal(ic$edad, c(20, NA, 40, 101))
  expect_equal(as.character(ic$tamano_localidad), c("Menos de 2,500", "2,500 a 14,999", "15,000 a 99,999", "100,000 y m\u00e1s"))
})

test_that("calcular_indicador reproduce definiciones con datos simulados", {
  set.seed(3)
  n <- 4000
  s <- data.frame(UPM = rep(1:400, each = 10), EST_D_TRI = rep(1:20, each = 200), FAC_TRI = 250,
                  R_DEF = "00", C_RES = 1, EDA = sample(10:80, n, TRUE), CLASE1 = 0, CLASE2 = 0, EMP_PPAL = 0,
                  CVE_ENT = rep(c(9, 15), each = n / 2))
  s$CLASE1 <- ifelse(runif(n) < .6, 1, 2)
  s$CLASE2 <- ifelse(s$CLASE1 == 1, ifelse(runif(n) < .03, 2, 1), 3)
  s$EMP_PPAL <- ifelse(s$CLASE2 == 1, ifelse(runif(n) < .55, 1, 2), 0)
  e <- marcar_encuesta(s, "enoe", 2025, "sdem", trimestre = 4)
  u <- s$EDA >= 15
  td <- calcular_indicador(e, "tasa_desocupacion", mensajes = FALSE)
  expect_equal(td$estimacion, 100 * sum(s$CLASE2[u] == 2) / sum(s$CLASE1[u] == 1))
  tp <- calcular_indicador(e, "tasa_participacion", mensajes = FALSE)
  expect_equal(tp$estimacion, 100 * mean(s$CLASE1[u] == 1))
  pea <- calcular_indicador(e, "poblacion_economicamente_activa", mensajes = FALSE)
  expect_equal(pea$estimacion, 250 * sum(s$CLASE1[u] == 1))
  ent <- calcular_indicador(e, "tasa_informalidad", por = "cve_ent", mensajes = FALSE)
  expect_equal(ent$cve_ent, c("09", "15"))
  expect_error(calcular_indicador(e, "ingreso_corriente"), "no tiene")
  expect_equal(nrow(indicadores_disponibles("enoe")), 4)
})

test_that("Fay-Herriot recupera el modelo y mejora la precisión", {
  set.seed(10)
  m <- 120
  x <- rnorm(m)
  verdad <- 40 + 6 * x + rnorm(m, 0, 2)
  ee <- runif(m, 1, 8)
  dir <- data.frame(area = sprintf("A%03d", 1:m), estimacion = verdad + rnorm(m, 0, ee), error_estandar = ee, x = x)
  dir$estimacion[1:5] <- NA
  r <- estimar_areas(dir, "x", mensajes = FALSE)
  mod <- attr(r, "modelo")
  expect_equal(unname(mod$coeficientes[2]), 6, tolerance = .15)
  expect_equal(sqrt(mod$varianza_area), 2, tolerance = .6)
  expect_true(all(r$gamma[!is.na(r$gamma)] > 0 & r$gamma[!is.na(r$gamma)] < 1))
  expect_equal(sum(r$tipo == "sint\u00e9tica"), 5)
  ok <- !is.na(r$directa)
  expect_true(all(r$ee_eblup[ok] <= r$ee_directa[ok] + 1e-8))
  # El EBLUP se acerca más a la verdad que la directa
  expect_lt(mean((r$eblup[ok] - verdad[ok])^2), mean((r$directa[ok] - verdad[ok])^2))
  expect_message(estimar_areas(dir, "x"), "Fay-Herriot")
  expect_error(estimar_areas(dir[1:4, ], "x", mensajes = FALSE), "pocas")
})

test_that("Fay-Herriot toma covariables de contextoMX", {
  skip_if_not_installed("contextoMX")
  ctx <- contextoMX::contexto_municipal
  set.seed(4)
  mun <- sample(ctx$cvegeo[ctx$cve_ent == "15"], 60)
  y <- 100 - ctx$pct_viv_agua_entubada[match(mun, ctx$cvegeo)] + rnorm(60, 0, 3)
  dir <- data.frame(cvegeo = mun, estimacion = y, error_estandar = runif(60, 2, 6))
  r <- estimar_areas(dir, "pct_viv_agua_entubada", areas = ctx$cvegeo[ctx$cve_ent == "15"], mensajes = FALSE)
  expect_equal(nrow(r), 125)
  expect_equal(sum(r$tipo == "modelo"), 60)
})

test_that("la bitácora y la ficha metodológica documentan el análisis", {
  f <- tempfile(fileext = ".qmd")
  expect_message(crear_bitacora(f, "enoe", 2025, "sdem", titulo = "Prueba"), "Cre")
  x <- readLines(f, encoding = "UTF-8")
  expect_true(any(grepl('leer_encuesta\\("enoe", 2025, "sdem"\\)', x)))
  expect_true(any(grepl("Prueba", x)))
  expect_error(crear_bitacora(f), "Ya existe")
  d <- disenar(marcar_encuesta(simular(), "enigh", 2024, "concentrado"), mensajes = FALSE)
  fi <- ficha_metodologica(d)
  expect_equal(fi$valor[fi$concepto == "Unidades primarias de muestreo"], "60")
  expect_equal(fi$valor[fi$concepto == "Factor de expansi\u00f3n"], "factor")
})
