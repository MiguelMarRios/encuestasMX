# Comparar la composición de una muestra con la población

Muestra, para cada variable de los márgenes, qué porcentaje hay en la
muestra sin ponderar, con un peso dado y en la población. Úsalo antes de
calibrar para ver qué tan sesgada viene la muestra, y después para
revisar el resultado.

## Usage

``` r
comparar_composicion(datos, margenes, peso = NULL)
```

## Arguments

- datos:

  Un data frame con una fila por persona entrevistada.

- margenes:

  Objetivos: un data frame con `variable`, `categoria` y `total` (o
  `pct`), como el de
  [`margenes_mx()`](https://miguelmarrios.github.io/encuestasMX/reference/margenes_mx.md).
  Los nombres de `variable` deben ser columnas de `datos`, y sus
  valores, las categorías.

- peso:

  Opcional: columna de pesos.

## Value

Un data frame con `pct_muestra`, `pct_ponderado`, `pct_objetivo` y
`diferencia` (ponderado menos objetivo, en puntos).

## Examples

``` r
set.seed(1)
panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 300, TRUE, c(.35, .65)))
comparar_composicion(panel, margenes_mx(variables = "sexo"))
#>   variable categoria pct_muestra pct_ponderado pct_objetivo diferencia
#> 1     sexo     Mujer       31.67         31.67        52.84     -21.17
#> 2     sexo    Hombre       68.33         68.33        47.16      21.17
```
