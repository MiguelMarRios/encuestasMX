# Una ciudad inventada: 200 AGEB con internet y auto conocidos; y depende de ambos y de un efecto propio
ciudad <- function(dir, efecto = 4) {
  set.seed(4); n <- 200; k <- sprintf("09%03d0001%04d", rep(2:11, each = 20), seq_len(n)); a <- runif(n, 20, 95); b <- pmin(pmax(a * .5 + rnorm(n, 15, 12), 2), 98)
  A <- data.frame(cvegeo = k, cve_ent = "09", cvegeo_mun = substr(k, 1, 5), poblacion = 1200, viviendas = 400, pct_viv_internet = a, pct_viv_auto = b)
  M <- A[rep(seq_len(n), each = 5), ]; M$cvegeo_ageb <- M$cvegeo; M$cvegeo <- paste0(M$cvegeo, sprintf("%03d", rep(1:5, n))); M$viviendas <- 80; d <- rep(c(-8, -4, 0, 4, 8), n)
  M$pct_viv_internet <- pmin(pmax(M$pct_viv_internet + d, 0), 100); M$pct_viv_auto <- pmin(pmax(M$pct_viv_auto + d, 0), 100)
  saveRDS(list(ageb = A, manzana = M), file.path(dir, "censo_local_09_v2.rds"))
  A$verdad <- .3 * a + .4 * b + 5 + rnorm(n, 0, efecto); s <- sort(sample(n, 90)); i <- rep(s, each = 25); m <- length(i)
  int <- rbinom(m, 1, a[i] / 100); au <- rbinom(m, 1, b[i] / 100); p <- pmin(pmax((A$verdad[i] + 30 * (int - a[i] / 100) + 40 * (au - b[i] / 100)) / 100, 0), 1)
  H <- data.frame(upm = k[i], est = 1, w = runif(m, 1, 3), internet = ifelse(int == 1, "S\u00ed", "No"), auto = au, y = rbinom(m, 1, p))
  list(A = A, M = M, H = H, d = survey::svydesign(~upm, strata = ~est, weights = ~w, data = H))
}

test_that("por AGEB: usa el contexto y las entrevistas, y el acierto coincide con el real", {
  skip_if_not_installed("contextoMX", "0.5.0"); dir <- withr::local_tempdir(); withr::local_options(contextoMX.carpeta = dir); z <- ciudad(dir)
  e <- estimar_local(z$d, "y", z$A, ageb = "upm", mensajes = FALSE)
  expect_equal(e$cvegeo, z$A$cvegeo); expect_equal(sum(e$origen == "encuesta y modelo"), 90)
  s <- e$origen == "modelo"; r <- cor(e$estimacion[s], z$A$verdad[s])
  expect_gt(r, .8); expect_lt(abs(attr(e, "acierto") - r), .15)
  expect_lt(mean(e$error_estandar[!s]), mean(e$error_estandar[s]))
  cubre <- mean(z$A$verdad >= e$li & z$A$verdad <= e$ls); expect_gt(cubre, .82)
})

test_that("sin la clave de AGEB usa el puente, y avisa si falta", {
  skip_if_not_installed("contextoMX", "0.5.0"); dir <- withr::local_tempdir(); withr::local_options(contextoMX.carpeta = dir); z <- ciudad(dir)
  expect_error(estimar_local(z$d, "y", z$A, mensajes = FALSE), "puente")
  pu <- list(pct_viv_internet = ~ internet == "S\u00ed", pct_viv_auto = ~ auto * 100)
  e <- estimar_local(z$d, "y", z$A, puente = pu, mensajes = FALSE)
  expect_equal(attr(e, "modelo")$camino, "puente"); expect_gt(cor(e$estimacion, z$A$verdad), .8)
  # Con puente, la predicci\u00f3n es la regresi\u00f3n ponderada evaluada en la composici\u00f3n de la AGEB
  b <- coef(lm(I(100 * y) ~ I(100 * (internet == "S\u00ed")) + I(100 * auto), z$H, weights = w))
  expect_equal(e$estimacion, pmin(pmax(b[[1]] + b[[2]] * z$A$pct_viv_internet + b[[3]] * z$A$pct_viv_auto, 0), 100))
  expect_error(estimar_local(z$d, "y", z$A, puente = list(otra = ~auto), mensajes = FALSE), "no est\u00e1n en")
  # Una variable que no depende de nada del Censo no se publica
  z$d$variables$azar <- rbinom(nrow(z$H), 1, .3); expect_message(q <- estimar_local(z$d, "azar", z$A, puente = pu), "No distingue")
  expect_true(all(q$uso == "no publicar"))
})

test_that("las manzanas promedian lo mismo que su AGEB", {
  skip_if_not_installed("contextoMX", "0.5.0"); dir <- withr::local_tempdir(); withr::local_options(contextoMX.carpeta = dir); z <- ciudad(dir)
  expect_error(estimar_local(z$d, "y", z$M, ageb = "upm", mensajes = FALSE), "puente")
  pu <- list(pct_viv_internet = ~ internet == "S\u00ed", pct_viv_auto = ~ auto == 1)
  a <- estimar_local(z$d, "y", z$A, ageb = "upm", puente = pu, mensajes = FALSE); m <- estimar_local(z$d, "y", z$M, ageb = "upm", puente = pu, mensajes = FALSE)
  p <- tapply(m$estimacion * m$viviendas, substr(m$cvegeo, 1, 13), sum) / tapply(m$viviendas, substr(m$cvegeo, 1, 13), sum); dentro <- a$estimacion > 12 & a$estimacion < 88
  expect_equal(as.numeric(p)[dentro], a$estimacion[dentro], tolerance = 1e-6)
  expect_true(all(m$error_estandar > a$error_estandar[match(substr(m$cvegeo, 1, 13), a$cvegeo)]))
})

test_that("se puede cuadrar con una estimaci\u00f3n directa", {
  skip_if_not_installed("contextoMX", "0.5.0"); dir <- withr::local_tempdir(); withr::local_options(contextoMX.carpeta = dir); z <- ciudad(dir)
  e <- estimar_local(z$d, "y", z$A, ageb = "upm", ajustar_a = data.frame(cve_ent = 9, estimacion = 50), mensajes = FALSE)
  expect_equal(weighted.mean(e$estimacion, e$viviendas), 50, tolerance = .01)
})

test_that("la clave de AGEB de la ENSANUT se reconoce y el modelo de efectos anidados coincide con lme4", {
  skip_if_not_installed("lme4"); set.seed(2); n <- 150; ent <- rep(c("01", "02", "03", "04", "05"), each = 30); mun <- paste0(ent, sprintf("%03d", rep(1:10, 15))); Z <- cbind(1, rnorm(n)); D <- rep(4, n)
  y <- 50 + 5 * Z[, 2] + rnorm(5, 0, 3)[match(ent, unique(ent))] + rnorm(50, 0, 4)[match(mun, unique(mun))] + rnorm(n, 0, 5) + rnorm(n, 0, 2)
  f <- modelo_contexto(y, D, Z, ent, mun, ajuste = FALSE); g <- lme4::lmer(y ~ Z[, 2] + (1 | ent) + (1 | mun)); v <- as.data.frame(lme4::VarCorr(g))$vcov
  expect_equal(unname(f$a$b), unname(lme4::fixef(g)), tolerance = .01); expect_equal(f$s, c(v[2], v[1], v[3] - 4), tolerance = .05)
})
