# Contraste con paquetes de referencia: mismos datos, mismo método, mismo número

test_that("estimar_areas coincide con sae::mseFH (REML) en los datos milk", {
  skip_if_not_installed("sae")
  e <- new.env(); utils::data("milk", package = "sae", envir = e); m <- e$milk
  m$x <- factor(m$MajorArea); m$v <- m$SD^2
  ref <- sae::mseFH(yi ~ x, v, data = m, method = "REML", MAXITER = 1000, PRECISION = 1e-12)
  d <- data.frame(area = m$SmallArea, estimacion = m$yi, error_estandar = m$SD, stats::model.matrix(~x, m)[, -1])
  r <- estimar_areas(d, c("x2", "x3", "x4"), mensajes = FALSE)
  expect_equal(attr(r, "modelo")$varianza_area, ref$est$fit$refvar, tolerance = 1e-5)
  r <- r[match(m$SmallArea, r$area), ]
  expect_equal(r$eblup, as.numeric(ref$est$eblup), tolerance = 1e-6)
  expect_equal(r$ee_eblup^2, as.numeric(ref$mse), tolerance = 1e-5)
})

test_that("ponderar_propension coincide con WeightIt", {
  skip_if_not_installed("WeightIt")
  set.seed(4); n <- 5000
  pob <- data.frame(edad = runif(n, 18, 80), urbano = rbinom(n, 1, .7), g = sample(letters[1:3], n, TRUE))
  ref <- pob[1:1500, ]; ref$f <- runif(1500, 5, 20)
  panel <- pob[rbinom(n, 1, plogis(-2 + 0.03 * (50 - pob$edad) + pob$urbano)) == 1, ]
  x <- ponderar_propension(panel, ref, c("edad", "urbano", "g"), "f", mensajes = FALSE)$peso_propension
  j <- rbind(cbind(panel, t = 1, sw = 1), cbind(ref[, 1:3], t = 0, sw = ref$f * nrow(panel) / sum(ref$f)))
  w <- suppressWarnings(WeightIt::weightit(t ~ edad + urbano + g, data = j, method = "glm", estimand = "ATC", s.weights = "sw"))
  w <- unname(w$weights[j$t == 1])
  expect_equal(x / sum(x), w / sum(w), tolerance = 1e-6)
})

test_that("calibrar coincide con survey::calibrate(calfun = \"raking\")", {
  set.seed(9)
  p <- data.frame(sexo = sample(c("Mujer", "Hombre"), 900, TRUE, c(.6, .4)),
                  edad = as.character(grupos_edad(sample(c(24, 37, 52, 68), 900, TRUE, c(.4, .3, .2, .1)))))
  m <- margenes_mx(variables = c("sexo", "edad")); N <- sum(m$total[m$variable == "sexo"]); p$w <- N / 900
  X <- stats::model.matrix(~ sexo + edad, p)
  tot <- stats::setNames(c(N, m$total[match(colnames(X)[-1], paste0(m$variable, m$categoria))]), colnames(X))
  ref <- survey::calibrate(survey::svydesign(~1, weights = ~w, data = p), ~ sexo + edad, tot, calfun = "raking", epsilon = 1e-10, maxit = 100)
  expect_equal(calibrar(p, m, mensajes = FALSE)$peso, as.numeric(stats::weights(ref)), tolerance = 1e-6)
})
