# Crear una bitácora de análisis

Copia una plantilla de Quarto con las secciones que hacen reproducible
un análisis con encuestas: pregunta, fuente, decisiones de limpieza,
diseño, estimaciones, ficha metodológica y versiones de los paquetes.

## Usage

``` r
crear_bitacora(
  archivo,
  encuesta = "ENCUESTA",
  edicion = "EDICION",
  tabla = "TABLA",
  titulo = "Análisis",
  autor = ""
)
```

## Arguments

- archivo:

  Ruta del `.qmd` que se va a crear.

- encuesta, edicion, tabla:

  Opcionales: llenan la lectura de datos.

- titulo, autor:

  Opcionales: llenan el encabezado.

## Value

La ruta, de forma invisible.

## Examples

``` r
f <- tempfile(fileext = ".qmd")
crear_bitacora(f, "enoe", 2025, "sdem", titulo = "Desocupación por estado")
#> ✔ Creé /tmp/Rtmpde6Y7q/file199e7268a6be.qmd.
#> ℹ Llena cada sección y renderiza con Quarto.
```
