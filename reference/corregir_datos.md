# Corregir los errores que elijas

Aplica las correcciones de
[`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md).
En una sesión interactiva pregunta por cada tipo de problema; en un
script, dile cuáles. Los datos originales no cambian: devuelve una copia
corregida, con la lista de lo que se hizo.

## Usage

``` r
corregir_datos(datos, cuales = NULL, mensajes = TRUE)
```

## Arguments

- datos:

  El mismo data frame que revisaste.

- cuales:

  Números de la columna `id` de
  [`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md),
  o `"todo"`. Si se omite en una sesión interactiva, pregunta.

- mensajes:

  Si es `TRUE`, dice qué corrigió.

## Value

`datos` corregidos.
[`ver_correcciones()`](https://miguelmarrios.github.io/encuestasMX/reference/ver_correcciones.md)
muestra lo que se hizo.

## Details

Nunca adivina: los problemas sin arreglo seguro, como un factor que
perdió el punto decimal, sólo se señalan.

## Examples

``` r
x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", ubica_geo = c(1001, 9015, 15106),
                sexo_jefe = c(1, 2, 2), upm = 1:3, est_dis = 1,
                factor = c("1250,4", "980,2", "1101,7"))
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
y <- corregir_datos(x, "todo")
#> ✔ 2 correcciones aplicadas: 5 valores. El detalle está en `ver_correcciones()`.
y$factor
#> [1] 1250.4  980.2 1101.7
ver_correcciones(y)
#>    variable                                           problema casos ejemplo
#> 1    factor   Factor con coma decimal: R no lo lee como número     3  1250,4
#> 2 ubica_geo Claves sin el cero inicial (deben tener 5 dígitos)     2    1001
#>                      propuesta
#> 1 Cambiarla por punto (1250.4)
#> 2               Escribir 01001
```
