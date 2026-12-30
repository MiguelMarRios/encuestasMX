tabla <- function() {
  d <- data.frame(folio = c("1", "2", "3", "4"), sexo = c("1", "2", "9", "1"), edad = c("30", "99", "15", "41"), gusto = c("1", "2", "3", "7"))
  poner_diccionario(d, data.frame(variable = c("sexo", "edad", "gusto"), descripcion = c("Sexo", "Edad", "\u00bfLe gusta?")),
    data.frame(variable = c("sexo", "sexo", "sexo", "edad", "gusto", "gusto", "gusto"), valor = c(1, 2, 9, 99, 1, 2, 3),
               etiqueta = c("Hombre", "Mujer", "No especificado", "No especificado", "S\u00ed", "No", "No aplica")))
}
test_that("codificar pone respuestas y vacía los códigos especiales", {
  x <- codificar(tabla(), mensajes = FALSE)
  expect_equal(as.character(x$sexo), c("Hombre", "Mujer", NA, "Hombre"))
  expect_equal(as.numeric(as.character(x$edad)), c(30, NA, 15, 41))
  expect_match(as.character(x$gusto)[4], "7")   # lo que no está en el diccionario se conserva
  y <- codificar(tabla(), variables = "sexo", no_respuesta = "conservar", mensajes = FALSE)
  expect_equal(as.character(y$sexo)[3], "No especificado"); expect_equal(as.character(y$gusto), as.character(tabla()$gusto))
})
test_that("revisar_datos señala sin tocar y corregir_datos sólo hace lo que se pide", {
  d <- tabla(); r <- revisar_datos(d)
  expect_s3_class(r, "revision_datos"); expect_true(all(c("no_sabe", "no_aplica", "catalogo") %in% r$tipo))
  x <- corregir_datos(d, r$id[r$variable == "sexo"][1], mensajes = FALSE)
  expect_true(is.na(x$sexo[3])); expect_equal(as.character(x$edad), as.character(d$edad))
  z <- corregir_datos(d, "todo", mensajes = FALSE)
  expect_equal(as.character(z$gusto)[4], "7")   # un código desconocido no se borra solo
  expect_gt(nrow(ver_correcciones(z)), 0)
})
test_that("calcular_indicador y armonizar piden códigos originales", {
  d <- marcar_encuesta(data.frame(folioviv = c("1", "2"), foliohog = "1", ubica_geo = c("01001", "01002"), tam_loc = c("1", "4"), sexo_jefe = c("1", "2"),
                                  edad_jefe = c("30", "40"), upm = 1:2, est_dis = 1, factor = 1, ing_cor = 1), "enigh", 2024, "concentrado")
  x <- codificar(d, mensajes = FALSE)
  expect_equal(as.character(x$sexo_jefe), c("Hombre", "Mujer"))
  expect_error(armonizar(x), "codificada")
})
test_that("consultar_diccionario busca sin acentos", {
  expect_equal(consultar_diccionario(tabla(), "gusta")$variable, "gusto")
})
test_that("la ENSANUT de un año avisa si se estima por estado", {
  d <- data.frame(upm = rep(1:4, each = 5), est = 1, w = 1, y = rep(0:1, 10), estado = rep(c("A", "B"), 10))
  attr(d, "encuestasMX") <- list(encuesta = "ensanut", edicion = 2022L, tabla = "hogar", registro = list(encuesta = "ensanut", familia = "ensanut", tabla = "hogar",
    unidad = "hogares", llaves = "y", diseno = TRUE, upm = "upm", estrato = "est", factor = "w", niveles = "", serie = "", panel = FALSE, validada = TRUE))
  s <- disenar(d, mensajes = FALSE)
  expect_warning(estimar(s, "y", por = "estado", mensajes = FALSE), "no representa a los estados")
  expect_silent(estimar(s, "y", mensajes = FALSE))
})
