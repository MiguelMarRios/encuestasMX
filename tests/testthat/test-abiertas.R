ejemplo_ensu <- function() marcar_encuesta(
  data.frame(ID_VIV = as.character(1:200), ID_PER = as.character(1:200), CVE_ENT = "09", BP1_1 = rep(c("1", "2", "2", "9"), 50),
             UPM_DIS = rep(1:40, each = 5), EST_DIS = rep(1:4, each = 50), FAC_SEL = 10, FAC_VIV = 5), "ensu", 2026, "cb", trimestre = 3)

test_that("el registro incluye las encuestas de datos abiertos y no repite tablas", {
  r <- encuestas_disponibles()
  expect_true(all(c("ensu", "endutih", "endireh", "enadid", "enadis", "enape", "enasic", "enbiare", "encig", "encuci", "enif", "ensafi",
                    "enti", "enut", "molec", "mopradef") %in% r$encuesta))
  expect_false(anyDuplicated(r[c("encuesta", "edicion", "trimestres", "tabla")]) > 0)
  expect_true(all(2015:2026 %in% r$edicion[r$encuesta == "envipe"]))
  a <- r[r$lectura == "abiertos", ]
  expect_true(all(nzchar(a$llaves)))
  expect_false(anyNA(a[a$diseno, c("upm", "estrato", "factor")]))
  expect_true(all(a$panel == (a$encuesta == "ensu")))
  expect_true(all(grepl("^(d|e|m)[a-z]+/.*[.]zip$", registro_abiertos$url)))
})

test_that("resumen_encuestas() da una fila por encuesta, con nombre y tema", {
  x <- resumen_encuestas()
  expect_false(anyDuplicated(x$encuesta) > 0)
  expect_false(anyNA(x))
  expect_true(x$diccionario[x$encuesta == "endireh"])
  expect_false(x$diccionario[x$encuesta == "intercensal"])
})

test_that("cada tabla de datos abiertos tiene diccionario con sus variables de diseño", {
  a <- registro_abiertos; v <- dic_inegi$variables
  k <- function(x) paste(x$encuesta, x$edicion, ifelse(is.na(x$trimestre) | x$trimestre == "", "", as.character(x$trimestre)), x$tabla)
  expect_true(all(k(a) %in% k(v)))
})

test_that("ENSU: indicador, codificación y porcentaje de cada respuesta", {
  x <- ejemplo_ensu()
  expect_equal(calcular_indicador(x, "percepcion_inseguridad_ciudad", mensajes = FALSE)$estimacion, 50)
  y <- codificar(x, mensajes = FALSE)
  expect_equal(levels(y$bp1_1), c("Seguro", "Inseguro"))
  expect_equal(sum(is.na(y$bp1_1)), 50)
  d <- disenar(y, mensajes = FALSE)
  r <- estimar(d, "bp1_1", mensajes = FALSE)
  expect_equal(as.character(r$respuesta), c("Seguro", "Inseguro"))
  expect_equal(r$estimacion, 100 * c(1, 2) / 3)
  p <- estimar(d, "bp1_1", por = "cve_ent", mensajes = FALSE)
  expect_equal(names(p)[1:3], c("cve_ent", "respuesta", "estimacion"))
  expect_error(leer_encuesta("ensu", 2026, "cb"), "trimestre")
  expect_error(leer_encuesta("ensu", 2020, "cb", trimestre = 2), "No hay microdatos")
})

test_that("las respuestas por grupo coinciden con survey", {
  y <- disenar(codificar(ejemplo_ensu(), mensajes = FALSE), mensajes = FALSE)
  m <- survey::svymean(~bp1_1, y, na.rm = TRUE)
  r <- estimar(y, "bp1_1", mensajes = FALSE)
  expect_equal(r$estimacion / 100, unname(as.numeric(coef(m))))
  expect_equal(r$error_estandar / 100, unname(as.numeric(survey::SE(m))))
})

test_that("se lee un csv en UTF-8 con BOM, comillas y saltos de línea dentro de las celdas", {
  f <- withr::local_tempfile(fileext = ".csv")
  con <- file(f, "wb")
  writeBin(c(as.raw(c(0xef, 0xbb, 0xbf)), charToRaw(enc2utf8("LLAVEMOD,LLAVEVIV,ID_AREA,P1,UPM_DIS,EST_DIS,FAC_ELE,NOTA\r\n\"1\r\n\",1,1,1,1,1,10,Cancún\r\n\"2\r\n\",2,1,2,2,1,10,\"a, b\"\r\n"))), con)
  close(con)
  x <- leer_encuesta("mopradef", 2025, "tmopradef", archivo = f, mensajes = FALSE)
  expect_equal(x$llavemod, c("1", "2"))
  expect_equal(x$nota, c("Canc\u00fan", "a, b"))
  g <- withr::local_tempfile(fileext = ".csv")
  writeBin(iconv(enc2utf8("LLAVEMOD,UPM_DIS,EST_DIS,FAC_ELE,NOTA\n1,1,1,10,Cancún\n"), "UTF-8", "latin1", toRaw = TRUE)[[1]], g)
  expect_equal(leer_encuesta("mopradef", 2025, "tmopradef", archivo = g, mensajes = FALSE)$nota, "Canc\u00fan")
})

test_that("se unen tablas cuya llave de persona cambia de nombre", {
  m <- marcar_encuesta(data.frame(llaveviv = "1", llavehog = "1", llavemod = "1102", fac_ele = 1, upm_dis = 1, est_dis = 1), "enasic", 2022, "tper_ele")
  s <- marcar_encuesta(data.frame(llaveviv = "1", llavehog = "1", llavesde = c("1101", "1102"), edad = c(40, 70), upm_dis = 1, est_dis = 1, fac_hog = 1), "enasic", 2022, "tcsdempo")
  expect_equal(unir_tablas(m, s, "edad", mensajes = FALSE)$edad, 70)
})

test_that("sin variables de diseño publicadas se dice por qué", {
  x <- marcar_encuesta(data.frame(folio = 1, factor = 1), "enape", 2021, "tvivienda")
  expect_error(disenar(x), "no public")
})

test_that("armonizar() funciona con las encuestas nuevas", {
  x <- marcar_encuesta(data.frame(upm = 1, viv_sel = 1, hogar = 1, num_ren = 1:2, cve_ent = "9", sexo = c("1", "2"), edad = c("20", "98"), tloc = c("1", "4"),
                                  upm_dis = 1, est_dis = 1, fac_per = 1), "endutih", 2025, "usuarios")
  y <- armonizar(x, mensajes = FALSE)
  expect_equal(y$cve_ent, c("09", "09"))
  expect_equal(y$mujer, c(FALSE, TRUE))
  expect_equal(y$edad, c(20L, NA))
  expect_equal(as.character(y$tamano_localidad), c("100,000 y m\u00e1s", "Menos de 2,500"))
  expect_equal(levels(codificar(x, mensajes = FALSE)$sexo), c("Hombre", "Mujer"))
})
