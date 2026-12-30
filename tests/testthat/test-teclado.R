test_that("el teclado sirve la página y recibe el código sólo con su clave", {
  skip_if_not_installed("httpuv"); skip_on_cran()
  url <- suppressMessages(teclado(navegador = FALSE)); on.exit(cerrar_teclado(), add = TRUE)
  withr::local_envvar(RSTUDIO = NA, RSTUDIO_PROGRAM_MODE = NA)
  p <- regmatches(url, regexec("^http://127[.]0[.]0[.]1:([0-9]+)/([a-z0-9]{24})/", url))[[1]]
  f <- encuestasMX:::atender_teclado(p[3], as.integer(p[2]), FALSE)
  req <- function(ruta, metodo = "GET", host = paste0("127.0.0.1:", p[2]), origen = NULL, cuerpo = "")
    list(HTTP_HOST = host, HTTP_ORIGIN = origen, PATH_INFO = ruta, REQUEST_METHOD = metodo, rook.input = list(read = function() charToRaw(cuerpo)))
  raiz <- paste0("/", p[3], "/")
  expect_equal(f(req(raiz))$status, 200L)
  expect_equal(f(req("/"))$status, 404L)
  expect_equal(f(req(raiz, host = "malo.com"))$status, 403L)
  expect_equal(f(req(raiz, origen = "https://malo.com"))$status, 403L)
  expect_output(expect_equal(f(req(paste0(raiz, "codigo"), "POST", cuerpo = "x <- 1"))$status, 200L), "x <- 1", fixed = TRUE)
  # Sin RStudio no hay script que leer
  expect_equal(f(req(paste0(raiz, "script")))$status, 204L)
  expect_equal(f(req(paste0(raiz, "escribe"), "POST", cuerpo = "mal"))$status, 400L)
  expect_equal(f(req(paste0(raiz, "escribe"), "POST", cuerpo = "0 0 0\nx"))$status, 409L)
  expect_true(cerrar_teclado()); expect_false(cerrar_teclado())
})

test_that("copiar_teclado() no escribe encima sin permiso", {
  f <- withr::local_tempfile(fileext = ".html")
  copiar_teclado(f)
  expect_gt(file.size(f), 5e5)
  expect_error(copiar_teclado(f), "reemplazar")
})
