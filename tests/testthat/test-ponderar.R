panel_prueba <- function(n = 800) {
  set.seed(10)
  data.frame(
    sexo = sample(c("Mujer", "Hombre"), n, TRUE, c(.6, .4)),
    edad = grupos_edad(sample(c(24, 37, 52, 68), n, TRUE, c(.4, .3, .2, .1))),
    escolaridad = sample(c("B\u00e1sica o menos", "Media superior", "Superior"), n, TRUE, c(.2, .35, .45)),
    y = rnorm(n))
}

test_that("los márgenes cuadran entre variables y cubren todos los estados", {
  s <- aggregate(total ~ cve_ent + variable, margenes_poblacion, sum)
  expect_equal(length(unique(s$cve_ent)), 32)
  expect_true(all(tapply(s$total, s$cve_ent, function(z) diff(range(z))) == 0))
  m <- margenes_mx()
  expect_equal(as.numeric(tapply(m$pct, m$variable, sum)), rep(100, 4), tolerance = 1e-3)
  expect_equal(sum(m$total[m$variable == "sexo"]), sum(m$total[m$variable == "edad"]))
  expect_error(margenes_mx(variables = "religion"), "religion")
})

test_that("margenes_mx filtra estados", {
  skip_if_not_installed("territorioMX")
  a <- margenes_mx("CDMX", "sexo"); b <- margenes_mx(c("CDMX", "Jalisco"), "sexo")
  expect_equal(a$total, margenes_poblacion$total[margenes_poblacion$cve_ent == "09" & margenes_poblacion$variable == "sexo"])
  expect_true(all(b$total > a$total))
  expect_error(suppressWarnings(margenes_mx("Narnia")), "Narnia")
})

test_that("grupos_edad respeta los cortes", {
  g <- grupos_edad(c(17, 18, 29, 30, 44, 45, 59, 60, 110, NA))
  expect_equal(as.integer(g), c(NA, 1L, 1L, 2L, 2L, 3L, 3L, 4L, 4L, NA))
})

test_that("calibrar reproduce los márgenes y coincide con un raking hecho a mano", {
  p <- panel_prueba(); m <- margenes_mx(variables = c("sexo", "edad", "escolaridad"))
  x <- calibrar(p, m, mensajes = FALSE)
  k <- comparar_composicion(x, m, "peso")
  expect_lt(max(abs(k$diferencia)), 0.01)
  expect_equal(sum(x$peso), sum(m$total[m$variable == "sexo"]), tolerance = 1e-6)
  w <- rep(1, nrow(p))
  for (i in 1:200) for (v in unique(m$variable)) {
    o <- m[m$variable == v, ]; t <- setNames(o$total, o$categoria); a <- tapply(w, as.character(p[[v]]), sum)
    w <- w * as.numeric((t[names(a)] / a)[as.character(p[[v]])])
  }
  expect_equal(x$peso, w, tolerance = 1e-5)
})

test_that("calibrar acepta porcentajes y pesos iniciales", {
  p <- panel_prueba(); p$base <- runif(nrow(p), 0.5, 2)
  m <- margenes_mx(variables = c("sexo", "edad"))[, c("variable", "categoria", "pct")]
  x <- calibrar(p, m, peso = "base", nombre = "w", mensajes = FALSE)
  expect_equal(sum(x$w), nrow(p), tolerance = 1e-3)
  expect_lt(max(abs(comparar_composicion(x, m, "w")$diferencia)), 0.01)
})

test_that("los límites acotan los pesos", {
  p <- panel_prueba(); m <- margenes_mx(variables = c("sexo", "edad", "escolaridad"))
  libre <- calibrar(p, m, mensajes = FALSE)
  x <- calibrar(p, m, limites = c(0.2, 4), mensajes = FALSE)
  expect_gt(max(libre$peso) / mean(libre$peso), 4)
  expect_lte(max(x$peso) / mean(x$peso), 4 + 1e-3)
  expect_gte(min(x$peso) / mean(x$peso), 0.2 - 1e-3)
  # Y aun as\u00ed cumplen los m\u00e1rgenes
  expect_lt(max(abs(comparar_composicion(x, m, "peso")$diferencia)), 0.05)
  # Con l\u00edmites imposibles manda el l\u00edmite, y se avisa
  expect_message(z <- calibrar(p, m, limites = c(0.9, 1.1)), "muy estrechos")
  expect_lte(max(z$peso) / mean(z$peso), 1.1 + 1e-3)
  expect_equal(sum(z$peso), sum(x$peso), tolerance = 1e-6)
  expect_error(calibrar(p, m, limites = c(2, 5)), "limites")
  expect_gt(tamano_efectivo(x$peso), tamano_efectivo(libre$peso))
})

test_that("calibrar se detiene con datos que no se pueden ponderar", {
  p <- panel_prueba(100); m <- margenes_mx(variables = "sexo")
  q <- p; q$sexo[3] <- NA; expect_error(calibrar(q, m), "sin dato")
  q <- p; q$sexo[3] <- "Otro"; expect_error(calibrar(q, m), "Otro")
  expect_error(calibrar(p[p$sexo == "Mujer", ], m), "Hombre")
  expect_error(calibrar(p[, "y", drop = FALSE], m), "sexo")
  q <- p; q$b <- 0; expect_error(calibrar(q, m, peso = "b"), "positivos")
})

test_that("tamano_efectivo sigue la fórmula de Kish", {
  expect_equal(as.numeric(tamano_efectivo(rep(3, 50))), 50)
  expect_equal(as.numeric(tamano_efectivo(c(1, 3))), 16 / 10)
  expect_equal(attr(tamano_efectivo(c(1, 3)), "efecto_diseno"), 1.25)
})

test_that("la propensión reduce el sesgo cuando la selección depende de lo observado", {
  set.seed(4)
  N <- 40000
  pob <- data.frame(edad = runif(N, 18, 80), urbano = rbinom(N, 1, .7))
  pob$y <- 10 + 0.2 * pob$edad - 3 * pob$urbano + rnorm(N)
  ref <- pob[sample(N, 3000), ]; ref$f <- N / 3000
  panel <- pob[rbinom(N, 1, plogis(-3 + 0.05 * (50 - pob$edad) + pob$urbano)) == 1, ]
  x <- ponderar_propension(panel, ref, c("edad", "urbano"), "f", mensajes = FALSE)
  crudo <- abs(mean(panel$y) - mean(pob$y)); pond <- abs(weighted.mean(x$y, x$peso_propension) - mean(pob$y))
  expect_gt(crudo, 1); expect_lt(pond, crudo / 5)
  expect_equal(sum(x$peso_propension), N, tolerance = 1e-6)
  expect_error(ponderar_propension(panel, ref, "ingreso", "f"), "ingreso")
})

test_that("disenar_calibrado sirve con estimar", {
  p <- panel_prueba(); x <- calibrar(p, margenes_mx(variables = c("sexo", "edad")), mensajes = FALSE)
  x$z <- x$y * 2
  r <- estimar(disenar_calibrado(x), "z", mensajes = FALSE)
  expect_equal(r$estimacion, weighted.mean(x$z, x$peso), tolerance = 1e-6)
  expect_error(disenar_calibrado(p), "calibrar")
})
