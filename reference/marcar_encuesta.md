# Marcar una tabla como encuesta del INEGI

Si leíste los microdatos por tu cuenta, indica de qué encuesta son para
que
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
use el diseño correcto. Pasa los nombres de columna a minúsculas.

## Usage

``` r
marcar_encuesta(datos, encuesta, edicion, tabla, trimestre = NULL)
```

## Arguments

- datos:

  Un data frame con los microdatos.

- encuesta:

  Clave de la encuesta: `"enigh"`, `"enoe"`, `"ensu"`, `"endutih"`,
  `"endireh"`, `"envipe"`...
  [`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
  da la lista, con su tema y sus ediciones. `"ensanut"` usa el paquete
  ensanutMX.

- edicion:

  Año de la edición. En la ENVIPE es el año del levantamiento (la ENVIPE
  2026 mide los delitos de 2025).

- tabla:

  Tabla de microdatos; ver
  [`encuestas_disponibles()`](https://miguelmarrios.github.io/encuestasMX/reference/encuestas_disponibles.md).

- trimestre:

  Para la ENOE y la ENSU: 1, 2, 3 o 4.

## Value

`datos`, con el atributo `"encuestasMX"`.

## Examples

``` r
x <- data.frame(UPM = c("1", "2"), EST_DIS = "1", FACTOR = c(10, 20), ING_COR = c(1, 2))
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
attr(x, "encuestasMX")
#> $encuesta
#> [1] "enigh"
#> 
#> $edicion
#> [1] 2024
#> 
#> $tabla
#> [1] "concentrado"
#> 
#> $trimestre
#> NULL
#> 
```
