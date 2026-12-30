ola <- function(ed, media = 100, n_upm = 40, semilla = ed, extra = NULL) {
  set.seed(semilla)
  n <- n_upm * 5
  d <- data.frame(folioviv = sprintf("%04d", seq_len(n)), foliohog = "1", upm = rep(seq_len(n_upm), each = 5),
                  est_dis = rep(1:4, each = n / 4), factor = 10, ing_cor = rnorm(n, media, 20),
                  ent = rep(c("09", "15"), length.out = n), sexo_jefe = rep(1:2, length.out = n))
  if (!is.null(extra)) d[[extra]] <- 1
  marcar_encuesta(d, "enigh", ed, "concentrado")
}

test_that("unir_tablas trae columnas de hogares a personas sin duplicar", {
  hog <- ola(2024)
  per <- data.frame(folioviv = rep(hog$folioviv, each = 3), foliohog = "1", numren = rep(c("01", "02", "03"), nrow(hog)),
                    edad = rep(c(45, 20, 8), nrow(hog)))
  per <- marcar_encuesta(per[-1, ], "enigh", 2024, "poblacion")
  expect_message(u <- unir_tablas(per, hog), "registros de poblacion")
  expect_equal(nrow(u), nrow(per))
  expect_equal(u$ing_cor[u$folioviv == "0002"], rep(hog$ing_cor[2], 3))
  expect_equal(attr(u, "encuestasMX")$diseno_de, "concentrado")
  u2 <- unir_tablas(hog, per, mensajes = FALSE)
  expect_equal(nrow(u2), nrow(per))
  d <- disenar(u, mensajes = FALSE)
  expect_equal(sum(weights(d)), 10 * nrow(per))
  expect_error(disenar(per), "unir_tablas")
  dup <- hog; dup <- rbind(dup, dup[1, ]); attr(dup, "encuestasMX") <- attr(hog, "encuestasMX")
  expect_error(unir_tablas(per, dup), "repetida")
  expect_error(unir_tablas(per, ola(2022)), "misma encuesta y edici")
  huerfano <- marcar_encuesta(data.frame(folioviv = "9999", foliohog = "1", numren = "01", edad = 30), "enigh", 2024, "poblacion")
  expect_message(unir_tablas(huerfano, hog), "no encontr")
})

test_that("revisar_variables señala ítems ausentes y recodificados", {
  a <- ola(2022, extra = "solo_2022"); b <- ola(2024, extra = "solo_2024")
  b$sexo_jefe[b$sexo_jefe == 2] <- 3
  r <- revisar_variables(a, b)
  expect_false(r$en_todas[r$variable == "solo_2022"])
  expect_match(r$nota[r$variable == "solo_2024"], "Falta en 2022")
  expect_true(r$categorias_cambian[r$variable == "sexo_jefe"])
  expect_false(r$categorias_cambian[r$variable == "est_dis"])
  expect_true(is.na(r$categorias_cambian[r$variable == "ing_cor"]))
})

test_that("apilar_ediciones junta, avisa y separa estratos por edición", {
  a <- ola(2022, extra = "solo_2022"); b <- ola(2024)
  b$sexo_jefe[b$sexo_jefe == 2] <- 3
  expect_message(x <- apilar_ediciones(b, a), "no est\u00e1 en todas las olas")
  expect_equal(attr(x, "encuestasMX")$olas, c("2022", "2024"))
  expect_true(all(is.na(x$solo_2022[x$.edicion == "2024"])))
  expect_message(apilar_ediciones(a, b), "cambia de categor")
  y <- apilar_ediciones(a, b, solo_comunes = TRUE, mensajes = FALSE)
  expect_false("solo_2022" %in% names(y))
  d <- disenar(x, mensajes = FALSE)
  expect_equal(length(unique(d$variables$.estrato)), 8)
  expect_error(apilar_ediciones(a, a), "repetidas")
  expect_error(apilar_ediciones(a), "al menos dos")
  local_mocked_bindings(crear_registro = function() {
    r <- encuestasMX:::crear_registro_original()
    r$serie[r$encuesta == "enigh" & r$edicion == 2022] <- "Otra serie"
    r
  })
  expect_error(apilar_ediciones(a, b, mensajes = FALSE), "series distintas")
  expect_message(apilar_ediciones(a, b, cruzar_rupturas = TRUE), "ruptura de serie")
})

test_that("comparar_ediciones da la diferencia, su intervalo y si es significativa", {
  x <- apilar_ediciones(ola(2022, 100), ola(2024, 115), mensajes = FALSE)
  r <- comparar_ediciones(x, "ing_cor", mensajes = FALSE)
  m22 <- mean(x$ing_cor[x$.edicion == "2022"]); m24 <- mean(x$ing_cor[x$.edicion == "2024"])
  expect_equal(r$est_2022, m22); expect_equal(r$est_2024, m24)
  expect_equal(r$diferencia, m24 - m22)
  expect_equal(r$cambio_pct, 100 * (m24 / m22 - 1))
  expect_true(r$significativa)
  # Las ediciones son muestras independientes: el error de la diferencia es la suma de varianzas
  e22 <- estimar(disenar(ola(2022, 100), mensajes = FALSE), "ing_cor", mensajes = FALSE)$error_estandar
  e24 <- estimar(disenar(ola(2024, 115), mensajes = FALSE), "ing_cor", mensajes = FALSE)$error_estandar
  expect_equal(r$ee_diferencia, sqrt(e22^2 + e24^2), tolerance = 1e-6)
  r2 <- comparar_ediciones(apilar_ediciones(ola(2022, 100), ola(2024, 100.5), mensajes = FALSE), "ing_cor", mensajes = FALSE)
  expect_false(r2$significativa)
  rd <- comparar_ediciones(x, "ing_cor", deflactor = 1.1, mensajes = FALSE)
  expect_equal(rd$est_2022, m22 * 1.1)
  g <- comparar_ediciones(x, "ing_cor", por = "ent", mensajes = FALSE)
  expect_equal(g$ent, c("09", "15"))
  expect_message(comparar_ediciones(apilar_ediciones(ola(2022, 100), ola(2024, 100.5), mensajes = FALSE), "ing_cor"), "no es estad")
  expect_error(comparar_ediciones(ola(2022), "ing_cor"), "apilar_ediciones")
})

test_that("en encuestas de panel la misma UPM se trata como un conglomerado", {
  set.seed(9)
  n <- 400
  base <- data.frame(cd_a = "01", cve_ent = "09", con = sprintf("%04d", 1:n), v_sel = "1", n_hog = "1", h_mud = "0",
                     n_ren = "01", upm = rep(1:80, each = 5), est_d_tri = rep(1:4, each = 100), fac_tri = 100)
  efecto <- rnorm(80, 0, 5)[base$upm]
  t1 <- base; t1$y <- 50 + efecto + rnorm(n); t2 <- base; t2$y <- 52 + efecto + rnorm(n)
  a <- marcar_encuesta(t1, "enoe", 2025, "sdem", trimestre = 1); b <- marcar_encuesta(t2, "enoe", 2025, "sdem", trimestre = 2)
  x <- apilar_ediciones(a, b, mensajes = FALSE)
  r <- comparar_ediciones(x, "y", mensajes = FALSE)
  e1 <- estimar(disenar(a, mensajes = FALSE), "y", mensajes = FALSE)$error_estandar
  # La covarianza positiva entre olas reduce el error de la diferencia
  expect_lt(r$ee_diferencia, sqrt(2) * e1 / 2)
  expect_equal(attr(x, "encuestasMX")$olas, c("2025-T1", "2025-T2"))
})

test_that("el registro conoce las ediciones antiguas y sus nombres de diseño", {
  expect_equal(encuestasMX:::buscar_registro("enoe", 2019, "sdem", 4)$factor, "fac")
  expect_equal(encuestasMX:::buscar_registro("enoe", 2020, "sdem", 1)$estrato, "est_d")
  expect_equal(encuestasMX:::buscar_registro("enoe", 2020, "sdem", 3)$factor, "fac_tri")
  expect_error(encuestasMX:::buscar_registro("enoe", 2020, "sdem", 2), "ETOE")
  expect_equal(encuestasMX:::buscar_registro("enigh_nc", 2014, "concentrado")$factor, "factor_hog")
  r <- encuestas_disponibles()
  expect_equal(length(unique(r$serie[r$familia == "enigh"])), 3)
  expect_equal(length(unique(r$serie[r$encuesta == "enoe"])), 1)
})

test_that("apilar une ediciones con nombres de diseño distintos y detecta rupturas reales", {
  set.seed(5)
  mk <- function(enc, ed, fac) {
    d <- data.frame(folioviv = sprintf("%04d", 1:200), foliohog = "1", upm = rep(1:40, each = 5),
                    est_dis = rep(1:4, each = 50), w = 10, ing_cor = rnorm(200, 100, 10))
    names(d)[names(d) == "w"] <- fac
    marcar_encuesta(d, enc, ed, "concentrado")
  }
  t14 <- mk("enigh_tradicional", 2014, "factor_hog"); n16 <- mk("enigh", 2016, "factor")
  expect_error(apilar_ediciones(t14, n16, mensajes = FALSE), "series distintas")
  expect_message(x <- apilar_ediciones(t14, n16, cruzar_rupturas = TRUE), "factor_hog")
  expect_equal(attr(x, "encuestasMX")$olas, c("tradicional 2014", "2016"))
  expect_true(all(x$factor == 10))
  r <- comparar_ediciones(x, "ing_cor", mensajes = FALSE)
  expect_equal(r$diferencia, mean(n16$ing_cor) - mean(t14$ing_cor))
  nc <- mk("enigh_nc", 2012, "factor_hog"); nc14 <- mk("enigh_nc", 2014, "factor_hog")
  expect_silent(apilar_ediciones(nc, nc14, mensajes = FALSE))
})
