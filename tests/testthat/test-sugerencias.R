s <- function(x) as.vector(encuestasMX:::sugerir(x))

test_that("sugiere encuestas, años, tablas y trimestres que existen", {
  expect_true(all(c("\"endutih\"", "\"enoe\"") %in% s("leer_encuesta(")))
  expect_equal(s("x <- leer_encuesta(\"endu"), "endutih")
  expect_equal(s("leer_encuesta(\"violencia")[1], "endireh")
  expect_equal(s("leer_encuesta(\"endutih\", ")[1], "2025")
  expect_equal(s("leer_encuesta(\"endutih\", 202"), as.character(2025:2020))
  expect_true("\"usuarios\"" %in% s("leer_encuesta(\"endutih\", 2025, "))
  expect_equal(s("leer_encuesta(\"ensu\", 2020, \"cs\", trimestre = "), c("1", "3", "4"))
  expect_equal(s("leer_encuesta(edicion = 2025, encuesta = \"endutih\", tabla = \"us"), c("usuarios", "usuarios2"))
})

test_that("sugiere indicadores, variables y respuestas de la tabla en uso", {
  p <- "leer_encuesta(\"endutih\", 2025, \"usuarios\") |>\n  "
  expect_equal(s(paste0(p, "calcular_indicador(")), c("\"usuarios_internet\"", "\"usuarios_computadora\""))
  expect_true("p7_1" %in% s(paste0(p, "disenar() |>\n  estimar(\"internet")))
  expect_true("\"cve_ent\"" %in% s(paste0(p, "disenar() |> estimar(\"p7_1\", por = ")))
  expect_true("edad" %in% s(paste0(p, "disenar(eda")))
  expect_equal(s(paste0(p, "disenar(sexo == \"")), c("1", "2"))
  expect_equal(s(paste0(p, "codificar() |> disenar(sexo == ")), c("\"Hombre\"", "\"Mujer\""))
})

test_that("usa los objetos de la sesión", {
  assign(".prueba_x", marcar_encuesta(data.frame(upm_dis = 1, est_dis = 1, fac_p18 = 1), "encig", 2025, "principal"), globalenv())
  on.exit(rm(".prueba_x", envir = globalenv()))
  expect_true("p4_1a" %in% s("codificar(.prueba_x, \"agua potable"))
  expect_true("p4_1a" %in% s(".prueba_x |> codificar(\"agua potable"))
})

test_that("lo que no es de encuestas queda igual", {
  expect_length(s("mean(x, "), 0)
  expect_length(s("x <- 1"), 0)
  antes <- activar_sugerencias(mensajes = FALSE); on.exit(activar_sugerencias(FALSE, mensajes = FALSE))
  expect_match(attr(encuestasMX:::sugerir("leer_encuesta(\"endu"), "que"), "Internet")
  completa <- function(x) { u <- asNamespace("utils"); u$.assignLinebuffer(x); u$.assignEnd(nchar(x)); u$.guessTokenFromLine(); u$.completeToken(); u$.retrieveCompletions() }
  expect_true(any(grepl("^read[.]csv", completa("read.cs"))))
  expect_equal(completa("leer_encuesta(\"endu"), "endutih")
  activar_sugerencias(FALSE, mensajes = FALSE)
  expect_false(identical(utils::rc.getOption("custom.completer"), encuestasMX:::completar_encuestas))
})
