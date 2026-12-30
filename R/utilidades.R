avisar <- function(mensajes, ...) if (isTRUE(mensajes)) cli::cli_inform(c(...), .envir = parent.frame())

necesita <- function(...) {
  for (p in c(...)) if (!requireNamespace(p, quietly = TRUE))
    cli::cli_abort("Para usar esta funci\u00f3n instala el paquete {.pkg {p}}.")
}

y_lista <- function(x) {
  x <- unique(as.character(x))
  if (!length(x)) return("")
  if (length(x) < 2) return(x)
  paste(paste(x[-length(x)], collapse = ", "), "y", x[length(x)])
}

pl <- function(n, uno, varios) if (n == 1) uno else varios

num <- function(x) formatC(x, format = "d", big.mark = ",")

`%||%` <- function(a, b) if (is.null(a) || (length(a) == 1 && is.na(a))) b else a

# Convierte a número sin perder nada en silencio. as.numeric() sobre un factor de R da el
# número de nivel, no el valor, y sobre "1,250.4" da NA: las dos cosas arruinan un ponderador.
numero_seguro <- function(x, nombre) {
  if (is.numeric(x) && !is.factor(x)) y <- as.numeric(x)
  else if (is.logical(x) && all(is.na(x))) y <- rep(NA_real_, length(x))
  else {
    s <- trimws(as.character(x)); vacio <- is.na(s) | s %in% c("", "NA", ".")
    y <- rep(NA_real_, length(s)); y[!vacio] <- suppressWarnings(as.numeric(s[!vacio]))
    mal <- !vacio & is.na(y)
    if (any(mal)) {
      ej <- s[mal][1]; n <- num(sum(mal))
      cli::cli_abort(c("La columna {.field {nombre}} trae {n} valor{if (sum(mal) == 1) '' else 'es'} que no se pueden leer como n\u00famero, como {.val {ej}}.",
                       "i" = "Revisa la coma decimal o de miles. {.fn revisar_datos} y {.fn corregir_datos} ayudan."))
    }
  }
  if (any(is.infinite(y))) cli::cli_abort("La columna {.field {nombre}} trae valores infinitos.")
  y
}

# Entero a partir de c\u00f3digos: pasa por texto para que un factor de R no entregue su n\u00famero de nivel
entero <- function(x) suppressWarnings(as.integer(as.character(x)))

# Clave con ceros a la izquierda. formatC(NA) devuelve el texto "NA", que luego parece un grupo m\u00e1s
con_ceros <- function(x, ancho) { n <- entero(x); ifelse(is.na(n), NA_character_, formatC(n, width = ancho, flag = "0", format = "d")) }

# Municipio de 5 d\u00edgitos desde ubica_geo, que en ediciones viejas trae 9 (con localidad)
clave_municipal <- function(x) {
  s <- trimws(if (is.numeric(x)) ifelse(is.na(x), NA, format(x, scientific = FALSE, trim = TRUE)) else as.character(x))
  s[!grepl("^[0-9]+$", s)] <- NA
  largo <- if (any(nchar(s) > 5, na.rm = TRUE)) 9 else 5
  f <- largo - nchar(s); f[is.na(f) | f < 0] <- 0
  ifelse(is.na(s), NA_character_, substr(paste0(strrep("0", f), s), 1, 5))
}
