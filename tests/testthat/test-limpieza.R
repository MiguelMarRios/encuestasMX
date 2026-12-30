# Lo que antes salía mal sin avisar: factores, UPM, vacíos, decimales y errores en cero
base <- function() {
  set.seed(1); n <- 400
  data.frame(upm = rep(1:40, each = 10), est_dis = rep(1:4, each = 100), factor = round(runif(n, 50, 2000), 2),
             ing_cor = rlnorm(n, 10), g = rep(c("a", "b"), n / 2), si = rbinom(n, 1, .3))
}
m <- function(d, ed = 2024) marcar_encuesta(d, "enigh", ed, "concentrado")

test_that("el factor de expansión no se corrompe al convertirlo", {
  x <- base(); v <- weighted.mean(x$ing_cor, x$factor)
  for (f in list(as.character(x$factor), factor(x$factor))) {
    y <- x; y$factor <- f
    expect_equal(estimar(disenar(m(y), mensajes = FALSE), "ing_cor", mensajes = FALSE)$estimacion, v)
  }
  y <- x; y$factor <- format(x$factor, big.mark = ",", trim = TRUE); expect_error(disenar(m(y)), "no se pueden leer")
  y$factor <- sub(".", ",", x$factor, fixed = TRUE); expect_error(disenar(m(y)), "no se pueden leer")
})

test_that("una UPM o un estrato vacío detiene el diseño", {
  for (v in c("upm", "est_dis")) { y <- base(); y[[v]][1:5] <- NA; expect_error(disenar(m(y)), "vac\u00eda en 5 registros") }
})

test_that("los casos sin dato se avisan", {
  y <- base(); y$ing_cor[1:100] <- NA; d <- disenar(m(y), mensajes = FALSE)
  expect_message(estimar(d, "ing_cor", tipo = "total"), "100 casos")
  y <- base(); y$g[1:10] <- NA
  expect_message(estimar(disenar(m(y), mensajes = FALSE), "si", por = "g"), "10 casos")
  expect_message(disenar(m(y), filtro = g == "a"), "10 registros no tienen")
})

test_that("un error de cero no se presenta como precisión alta", {
  y <- base(); y$g <- ifelse(y$upm == 1, "una", ifelse(y$upm <= 12, "iguales", "resto")); y$si[y$g == "iguales"] <- 1
  r <- estimar(disenar(m(y), mensajes = FALSE), "si", por = "g", mensajes = FALSE)
  expect_true(all(is.na(r$error_estandar[r$g != "resto"])))
  expect_true(all(r$precision[r$g != "resto"] == "sin dato"))
  expect_gt(r$error_estandar[r$g == "resto"], 0)
  expect_true(all(r$li >= 0 & r$ls <= 100, na.rm = TRUE))
})

test_that("apilar no parte una categoría en dos y el total avisa", {
  a <- base(); a$sexo_jefe <- 1; b <- base(); b$sexo_jefe <- "1"
  z <- apilar_ediciones(m(a, 2022), m(b), mensajes = FALSE)
  expect_length(unique(z$sexo_jefe), 1)
  expect_message(estimar(disenar(z, mensajes = FALSE), "ing_cor", tipo = "total"), "el total las suma")
  z$g[z$.edicion == "2022" & z$g == "b"] <- NA
  expect_equal(sum(is.na(comparar_ediciones(z, "ing_cor", por = "g", mensajes = FALSE)$significativa)), 1)
})

test_that("claves vacías quedan como NA y no como el texto NA", {
  y <- base(); y$ubica_geo <- 9007; y$ubica_geo[1] <- NA; y$sexo_jefe <- factor(1); y$edad_jefe <- factor(rep(c("20", "55"), 200)); y$tam_loc <- 1
  r <- armonizar(m(y), mensajes = FALSE)
  expect_true(is.na(r$cve_ent[1])); expect_equal(unique(r$cvegeo[-1]), "09007"); expect_setequal(r$edad, c(20, 55))
  expect_equal(clave_municipal(c("090070001", "10010001")), c("09007", "01001"))
})

test_that("calibrar y Fay-Herriot revisan sus entradas", {
  p <- data.frame(sexo = rep(c("Mujer", "Hombre"), 5)); mg <- data.frame(variable = "sexo", categoria = c("Mujer", "Hombre"), pct = .5)
  expect_error(calibrar(p, mg), "sumar 100")
  p$sexo[1] <- NA
  mg$pct <- 50; expect_message(r <- comparar_composicion(p, mg), "1 caso"); expect_equal(sum(r$pct_ponderado), 100, tolerance = 1e-3)
  expect_error(tamano_efectivo(c(1, NA)), "vac")
  d <- data.frame(area = paste0("A", 1:20), estimacion = rnorm(20, 50, 5), error_estandar = 2, x = rnorm(20))
  expect_error(estimar_areas(rbind(d, d[2, ]), "x"), "repetidas")
})
