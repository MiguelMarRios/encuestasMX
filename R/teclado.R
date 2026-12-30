estado_teclado <- new.env(parent = emptyenv())

#' Escribir código con sugerencias, como en el teclado del teléfono
#'
#' Va sugiriendo lo que sigue mientras escribes: la función, la encuesta, el
#' año, la tabla y la variable. También busca por tema: si escribes "internet"
#' o "violencia" te dice en qué encuesta, tabla y columna está y te arma el
#' código. Marca lo que no existe (un año sin encuesta, una variable de otra
#' tabla) antes de que lo corras y aprende de lo que eliges.
#'
#' En RStudio se abre en el panel *Viewer* y sigue a tu script: lee la línea
#' donde está el cursor y, al tocar una sugerencia, la escribe ahí. Para no
#' soltar el teclado, asigna un atajo a *Aceptar la sugerencia* en *Tools >
#' Modify Keyboard Shortcuts*. Mientras R está ocupado, las sugerencias
#' esperan.
#'
#' Fuera de RStudio se abre en el navegador con su propio editor. Con *Tab*
#' aceptas la primera sugerencia, con Alt+2 y Alt+3 las otras dos y con la
#' flecha hacia abajo entras a la lista. *Mandar a R* escribe el código en la
#' consola. Nunca lo ejecuta: eso lo decides tú.
#'
#' En JupyterLab usa [activar_sugerencias()], que las pone en el menú de Tab.
#'
#' Todo ocurre en tu computadora y funciona sin internet.
#'
#' @param navegador Función que abre la dirección, o `FALSE` para no abrirla.
#'   Por omisión, el panel de RStudio si lo hay; si no, tu navegador.
#' @param script Si es `TRUE` y usas el editor propio en RStudio, *Mandar a R*
#'   abre el código en un script nuevo.
#' @param mensajes Si es `TRUE`, dice en qué dirección quedó abierto.
#' @return La dirección local del editor, de forma invisible.
#'   `cerrar_teclado()` devuelve `TRUE` si había uno abierto y
#'   `copiar_teclado()`, la ruta del archivo.
#' @examplesIf interactive()
#' teclado()
#' @export
teclado <- function(navegador = NULL, script = TRUE, mensajes = TRUE) {
  if (is.null(navegador) && isTRUE(getOption("jupyter.in_kernel"))) {
    # En un cuaderno R no atiende p\u00e1ginas mientras descansa: se abre la copia que funciona sola
    avisar(mensajes, "i" = "En Jupyter el teclado no puede escribir en tu cuaderno: copia el c\u00f3digo y p\u00e9galo. Para sugerencias con Tab usa {.fn activar_sugerencias}.")
    utils::browseURL(pagina_teclado())
    return(invisible(pagina_teclado()))
  }
  necesita("httpuv")
  cerrar_teclado()
  clave <- paste(sample(c(letters, 0:9), 24, replace = TRUE), collapse = "")
  servidor <- NULL
  for (i in 1:20) {
    puerto <- httpuv::randomPort(host = "127.0.0.1")
    servidor <- tryCatch(httpuv::startServer("127.0.0.1", puerto, list(call = atender_teclado(clave, puerto, isTRUE(script)))), error = function(e) NULL)
    if (!is.null(servidor)) break
  }
  if (is.null(servidor)) cli::cli_abort("No pude abrir un puerto local para el teclado.")
  estado_teclado$servidor <- servidor
  en_rstudio <- is.null(navegador) && hay_rstudio()
  url <- sprintf("http://127.0.0.1:%d/%s/?r=1%s", puerto, clave, if (en_rstudio) "&s=1" else "")
  if (isTRUE(mensajes)) {
    cli::cli_inform(if (en_rstudio) c("v" = "Teclado abierto en el panel Viewer. Escribe en tu script y toca una sugerencia.")
                    else c("v" = "Teclado abierto. Al terminar usa {.emph Mandar a R}.", "i" = "Si no se abri\u00f3, entra a {.url {url}}"))
  }
  if (en_rstudio) rstudioapi::viewer(url)
  else if (is.null(navegador)) utils::browseURL(url)
  else if (!identical(navegador, FALSE) && !identical(navegador, "")) utils::browseURL(url, browser = navegador)
  invisible(url)
}

hay_rstudio <- function() requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable() && rstudioapi::hasFun("getSourceEditorContext")

# Para los complementos de RStudio (inst/rstudio/addins.dcf)
abrir_teclado <- function() teclado()

# Deja el recado; la p\u00e1gina, que ya sabe qu\u00e9 sugiri\u00f3, lo recoge en su siguiente vuelta y escribe
aceptar_sugerencia <- function() {
  if (is.null(estado_teclado$servidor)) return(invisible(abrir_teclado()))
  estado_teclado$acepta <- TRUE
  invisible()
}

# RStudio contesta de a una pregunta: mientras espera una, no se hace otra
leer_script <- function() {
  if (isTRUE(estado_teclado$leyendo)) return(NULL)
  estado_teclado$leyendo <- TRUE; on.exit(estado_teclado$leyendo <- FALSE)
  tryCatch(rstudioapi::getSourceEditorContext(), error = function(e) NULL)
}

huella <- function(ctx) {
  if (is.null(ctx) || !length(ctx$selection)) return("")
  p <- ctx$selection[[1]]$range$end
  paste(ctx$id, p[[1]], p[[2]], sum(nchar(ctx$contents)), if (p[[1]] <= length(ctx$contents)) ctx$contents[p[[1]]] else "", sep = "|")
}

# quita: caracteres antes del cursor, despu\u00e9s del cursor, y si hay que saltar el par\u00e9ntesis que RStudio ya cerr\u00f3
escribir_en_script <- function(ctx, quita, pone) {
  p <- ctx$selection[[1]]$range$end; f <- p[[1]]; linea <- if (f <= length(ctx$contents)) ctx$contents[f] else ""
  ini <- max(1, p[[2]] - quita[1]); fin <- min(nchar(linea) + 1, p[[2]] + quita[2]); resto <- substring(linea, fin)
  if (nzchar(pone) || fin > ini) rstudioapi::modifyRange(rstudioapi::document_range(rstudioapi::document_position(f, ini), rstudioapi::document_position(f, fin)), pone, id = ctx$id)
  l <- strsplit(paste0(pone, "."), "\n", fixed = TRUE)[[1]]; n <- length(l)
  col <- nchar(l[n]) - 1 + if (n == 1) ini else 1
  if (quita[3] > 0) col <- col + max(0, regexpr(")", resto, fixed = TRUE))
  rstudioapi::setCursorPosition(rstudioapi::document_position(f + n - 1, col), id = ctx$id)
  try(rstudioapi::executeCommand("activateSource", quiet = TRUE), silent = TRUE)
  invisible()
}

#' @rdname teclado
#' @export
cerrar_teclado <- function() {
  habia <- !is.null(estado_teclado$servidor)
  if (habia) {
    try(httpuv::stopServer(estado_teclado$servidor), silent = TRUE)
    estado_teclado$servidor <- NULL; estado_teclado$huella <- NULL; estado_teclado$acepta <- NULL
  }
  invisible(habia)
}

#' @rdname teclado
#' @param archivo Dónde guardar una copia que se abre con doble clic, sin R.
#' @param reemplazar Si es `TRUE`, escribe encima del que ya exista.
#' @export
copiar_teclado <- function(archivo, reemplazar = FALSE) {
  if (file.exists(archivo) && !isTRUE(reemplazar)) cli::cli_abort("{.file {archivo}} ya existe. Usa {.code reemplazar = TRUE} para escribir encima.")
  if (!file.copy(pagina_teclado(), archivo, overwrite = isTRUE(reemplazar))) cli::cli_abort("No pude escribir {.file {archivo}}.")
  invisible(archivo)
}

pagina_teclado <- function() system.file("teclado", "teclado.html", package = "encuestasMX", mustWork = TRUE)

atender_teclado <- function(clave, puerto, script) {
  raiz <- paste0("/", clave, "/"); anfitrion <- sprintf(c("127.0.0.1:%d", "localhost:%d"), puerto)
  responde <- function(estado, tipo, cuerpo, acepta = FALSE)
    list(status = estado, body = cuerpo, headers = list("X-Acepta" = if (acepta) "si" else "no", "Content-Type" = tipo, "Cache-Control" = "no-store",
                                                        "X-Content-Type-Options" = "nosniff", "Referrer-Policy" = "no-referrer"))
  function(req) {
    # S\u00f3lo contesta a la p\u00e1gina que abri\u00f3 teclado()
    # (en RStudio Server el panel pasa por el servidor, con otro nombre: ah\u00ed protege la clave de la direcci\u00f3n)
    servidor <- identical(Sys.getenv("RSTUDIO_PROGRAM_MODE"), "server")
    if (!servidor && !isTRUE(req$HTTP_HOST %in% anfitrion)) return(responde(403L, "text/plain", "No"))
    origen <- if (servidor) NULL else req$HTTP_ORIGIN
    if (!is.null(origen) && !origen %in% paste0("http://", anfitrion)) return(responde(403L, "text/plain", "No"))
    if (identical(req$PATH_INFO, raiz) && req$REQUEST_METHOD == "GET") {
      f <- pagina_teclado()
      return(responde(200L, "text/html; charset=utf-8", readBin(f, "raw", file.size(f))))
    }
    if (identical(req$PATH_INFO, paste0(raiz, "script")) && req$REQUEST_METHOD == "GET") {
      if (isTRUE(estado_teclado$leyendo)) return(responde(304L, "text/plain", ""))
      ctx <- leer_script()
      if (is.null(ctx) || !length(ctx$selection)) return(responde(204L, "text/plain", ""))
      h <- huella(ctx); acepta <- isTRUE(estado_teclado$acepta); estado_teclado$acepta <- FALSE
      if (identical(req$QUERY_STRING, "?nuevo") || !identical(h, estado_teclado$huella)) {
        estado_teclado$huella <- h
        p <- ctx$selection[[1]]$range$end
        # Sin jsonlite: primer rengl\u00f3n con la posici\u00f3n y luego el texto tal cual
        return(responde(200L, "text/plain; charset=utf-8", enc2utf8(paste(c(paste(p[[1]], p[[2]]), ctx$contents), collapse = "\n")), acepta))
      }
      return(responde(200L, "text/plain", "=", acepta))
    }
    if (req$REQUEST_METHOD == "POST" && identical(req$PATH_INFO, paste0(raiz, "escribe"))) {
      cuerpo <- req$rook.input$read()
      if (length(cuerpo) > 1e5) return(responde(413L, "text/plain", "Muy largo"))
      x <- rawToChar(cuerpo); Encoding(x) <- "UTF-8"
      corte <- regexpr("\n", x, fixed = TRUE)[1]
      if (corte < 1) return(responde(400L, "text/plain", "No"))
      quita <- suppressWarnings(as.integer(strsplit(substr(x, 1, corte - 1), " ")[[1]])); pone <- substring(x, corte + 1)
      if (length(quita) != 3 || anyNA(quita) || any(quita < 0)) return(responde(400L, "text/plain", "No"))
      ctx <- leer_script()
      if (is.null(ctx) || !identical(huella(ctx), estado_teclado$huella)) return(responde(409L, "text/plain", "Cambi\u00f3"))
      escribir_en_script(ctx, quita, pone)
      return(responde(200L, "text/plain", "ok"))
    }
    if (identical(req$PATH_INFO, paste0(raiz, "nuevo")) && req$REQUEST_METHOD == "POST") {
      rstudioapi::documentNew("library(encuestasMX)\n\n", type = "r", position = rstudioapi::document_position(3, 1))
      return(responde(200L, "text/plain", "ok"))
    }
    if (identical(req$PATH_INFO, paste0(raiz, "codigo")) && req$REQUEST_METHOD == "POST") {
      cuerpo <- req$rook.input$read()
      if (length(cuerpo) > 1e6) return(responde(413L, "text/plain", "Muy largo"))
      texto <- rawToChar(cuerpo); Encoding(texto) <- "UTF-8"
      recibir_codigo(texto, script)
      return(responde(200L, "text/plain", "ok"))
    }
    responde(404L, "text/plain", "No")
  }
}

# El c\u00f3digo se muestra, nunca se ejecuta solo
recibir_codigo <- function(texto, script) {
  cat("\n", texto, "\n", sep = "")
  if (script && requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable())
    try(rstudioapi::documentNew(texto, type = "r"), silent = TRUE)
  invisible(texto)
}
