# Revisar qué variables existen en cada ola

Antes de juntar ediciones, dice qué variables están en todas, cuáles
faltan en alguna ola y cuáles cambiaron de codificación (sus categorías
no son las mismas en todas las olas donde aparecen).

## Usage

``` r
revisar_variables(..., variables = NULL, max_categorias = 20)
```

## Arguments

- ...:

  Tablas de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
  de la misma encuesta y tabla, en distintas ediciones u olas. También
  acepta una lista.

- variables:

  Opcional: variables a revisar. Por omisión, todas.

- max_categorias:

  Una variable con hasta este número de valores distintos se trata como
  categórica y se compara su codificación.

## Value

Un data frame con una fila por variable, una columna lógica por ola
(`TRUE` si existe), `en_todas`, `categorias_cambian` y `nota`.

## Examples

``` r
a <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 2, 1, 2), p1 = 1),
                     "enigh", 2022, "concentrado")
b <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 3, 1, 3), p2 = 1),
                     "enigh", 2024, "concentrado")
revisar_variables(a, b)
#>   variable  2022  2024 en_todas categorias_cambian
#> 1      upm  TRUE  TRUE     TRUE              FALSE
#> 2  est_dis  TRUE  TRUE     TRUE              FALSE
#> 3   factor  TRUE  TRUE     TRUE              FALSE
#> 4     sexo  TRUE  TRUE     TRUE               TRUE
#> 5       p1  TRUE FALSE    FALSE                 NA
#> 6       p2 FALSE  TRUE    FALSE                 NA
#>                                                        nota
#> 1                                                          
#> 2                                                          
#> 3                                                          
#> 4 Sus categorías cambian entre olas: revisa el cuestionario
#> 5                                             Falta en 2024
#> 6                                             Falta en 2022
```
