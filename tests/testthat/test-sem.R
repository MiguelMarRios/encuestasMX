skip_if_not_installed("lavaan", "0.6.17")
encuesta <- function(semilla = 4, H = 8, G = 6, m = 10) {
  set.seed(semilla); n <- H * G * m; st <- rep(1:H, each = G * m); cl <- rep(1:(H * G), each = m)
  f <- stats::rnorm(H, 0, 0.6)[st] + stats::rnorm(H * G, 0, 0.4)[cl] + stats::rnorm(n, 0, 0.7)
  d <- data.frame(cl, st, w = exp(stats::rnorm(n, 0, 0.4)), sexo = rep(c("H", "M"), length.out = n), x = stats::rnorm(n))
  for (j in 1:4) d[[paste0("p", j)]] <- as.integer(cut(0.8 * f + stats::rnorm(n, 0, 0.6), c(-Inf, -0.5, 0.6, Inf)))
  d
}
d <- encuesta(); mod <- "f =~ p1 + p2 + p3 + p4"
s <- survey::svydesign(~cl, strata = ~st, weights = ~w, data = d)
test_that("sin estratos coincide con lavaan (ponderador y UPM)", {
  skip_if_not_installed("lavaan", "0.7.1")
  a <- lavaan::cfa(mod, d, ordered = paste0("p", 1:4), sampling.weights = "w", cluster = "cl")
  b <- ajustar_sem(survey::svydesign(~cl, weights = ~w, data = d), mod, TRUE, mensajes = FALSE)
  ea <- lavaan::standardizedSolution(a); eb <- lavaan::standardizedSolution(b); k <- ea$op == "=~"
  expect_equal(ea$est.std[k], eb$est.std[k], tolerance = 0.03); expect_equal(ea$se[k], eb$se[k], tolerance = 0.2)
})
test_that("la linealizaci\u00f3n coincide con las r\u00e9plicas y con la varianza directa de los umbrales", {
  b <- ajustar_sem(s, mod, TRUE, mensajes = FALSE); V <- lavaan::lavInspect(b, "gamma") / nrow(d)
  # umbral = qnorm(proporci\u00f3n): m\u00e9todo delta con svymean
  for (i in 1:2) {
    p <- survey::svymean(stats::as.formula(paste0("~I(p", i, " <= 1)")), s); q <- unname(stats::coef(p)[2])
    expect_equal(sqrt(V[2 * i - 1, 2 * i - 1]), unname(survey::SE(p)[2]) / stats::dnorm(stats::qnorm(q)), tolerance = 1e-6)
  }
  set.seed(1); r <- ajustar_sem(s, mod, TRUE, metodo = "replicas", replicas = 150, mensajes = FALSE)
  W <- lavaan::lavInspect(r, "gamma") / nrow(d)
  expect_equal(mean(sqrt(diag(W)) / sqrt(diag(V))), 1, tolerance = 0.08)
})
test_that("polic\u00f3ricas: misma correlaci\u00f3n que lavaan y efecto de dise\u00f1o cercano a 1 en muestra simple", {
  r <- correlacion_policorica(s, paste0("p", 1:3))
  R <- lavaan::lavCor(d[c(paste0("p", 1:3), "w")], ordered = paste0("p", 1:3), sampling.weights = "w"); R <- R[paste0("p", 1:3), paste0("p", 1:3)]
  expect_equal(r$correlacion, R[lower.tri(R)], tolerance = 1e-4); expect_equal(r$variable_1, c("p1", "p1", "p2")); expect_true(all(r$li < r$correlacion & r$ls > r$correlacion))
  u <- correlacion_policorica(survey::svydesign(~1, weights = ~1, data = d), c("p1", "p2")); expect_equal(u$efecto_diseno, 1, tolerance = 0.02)
})
test_that("continuas, grupos, covariables y subpoblaciones", {
  b <- ajustar_sem(s, mod, mensajes = FALSE); expect_equal(lavaan::lavInspect(b, "options")$estimator, "ML"); expect_true(all(lavaan::standardizedSolution(b)$se[1:4] > 0))
  g <- ajustar_sem(s, mod, TRUE, group = "sexo", mensajes = FALSE); expect_equal(lavaan::lavInspect(g, "ngroups"), 2)
  gc <- ajustar_sem(s, mod, group = "sexo", mensajes = FALSE); expect_equal(lavaan::lavInspect(gc, "ngroups"), 2)
  set.seed(2); x <- ajustar_sem(s, paste(mod, "\n f ~ x"), paste0("p", 1:4), replicas = 40, mensajes = FALSE)
  e <- lavaan::parameterEstimates(x); expect_true(is.finite(e$se[e$op == "~"]))
  h <- ajustar_sem(subset(s, sexo == "H"), mod, TRUE, mensajes = FALSE); expect_equal(unname(lavaan::lavInspect(h, "nobs")), sum(d$sexo == "H"))
})
test_that("avisa y se detiene con claridad", {
  z <- d; z$p1[1:5] <- NA; sz <- survey::svydesign(~cl, strata = ~st, weights = ~w, data = z)
  expect_message(ajustar_sem(sz, mod, TRUE), "faltantes")
  expect_error(ajustar_sem(s, mod, "nada"), "no est"); expect_error(ajustar_sem(s, "f =~ p1 + p2 + zz"), "zz"); expect_error(ajustar_sem(d, mod), "disenar")
  expect_error(ajustar_sem(s, mod, TRUE, cluster = "cl"), "cluster"); expect_error(correlacion_policorica(s, c("p1", "x")), "continua")
  expect_error(ajustar_sem(s, paste(mod, "\n f ~ x"), TRUE, metodo = "linealizacion"), "replicas")
})
