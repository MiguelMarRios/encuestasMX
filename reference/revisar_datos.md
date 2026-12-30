# Revisar los errores de una encuesta

Busca los problemas que más cambian un resultado sin que se note y
propone cómo arreglar cada uno. No modifica nada: para eso está
[`corregir_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/corregir_datos.md),
que aplica sólo lo que elijas.

## Usage

``` r
revisar_datos(datos, variables = NULL, mensajes = TRUE)
```

## Arguments

- datos:

  Un data frame. Si viene de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md),
  [`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)
  o
  [`ensanutMX::leer_ensanut()`](https://rdrr.io/pkg/ensanutMX/man/leer_ensanut.html),
  usa su diccionario; si no, hace sólo las revisiones que no lo
  necesitan.

- variables:

  Opcional: columnas a revisar.

- mensajes:

  Si es `TRUE`, resume lo que encontró.

## Value

Un data frame de clase `revision_datos`, con una fila por problema:
`id`, `gravedad`, `variable`, `problema`, `casos`, `ejemplo`,
`propuesta` y `corregible`.

## Details

Qué revisa:

- respuestas "no sabe" o "no aplica" guardadas como número (un 99 en una
  escala de 0 a 3);

- códigos que no existen en el diccionario;

- claves de estado o municipio que perdieron el cero inicial;

- factores de expansión con coma decimal, vacíos, en cero o tan
  distintos entre sí que probablemente perdieron el punto;

- renglones con la misma llave;

- texto con acentos rotos o espacios de sobra, y nombres de columna
  sucios.

## Examples

``` r
x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", ubica_geo = c(1001, 9015, 15106),
                sexo_jefe = c(1, 2, 7), upm = 1:3, est_dis = 1,
                factor = c("1250,4", "980,2", "1101,7"))
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
revisar_datos(x)
#> ✖ [1] Factor con coma decimal: R no lo lee como número
#>   factor (3). Ejemplo: 1250,4
#>   Se puede corregir: Cambiarla por punto (1250.4).
#> ! [2] Claves sin el cero inicial (deben tener 5 dígitos)
#>   ubica_geo (2). Ejemplo: 1001
#>   Se puede corregir: Escribir 01001.
#> ! [3] Códigos que no están en el diccionario
#>   sexo_jefe (1). Ejemplo: 7
#>   Se puede corregir: Dejarlos vacíos, si confirmas que son errores de captura.
#> Corrige con `corregir_datos(datos)` y elige, o por número:
#> `corregir_datos(datos, c(1, 2))`.
```
