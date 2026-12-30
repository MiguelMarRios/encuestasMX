# Unir tablas de una misma encuesta

Une dos tablas de la misma encuesta y edición con las llaves que define
el INEGI (por ejemplo `folioviv`, `foliohog` y `numren` en la ENIGH). La
tabla de unidades más finas (personas) recibe las columnas de la más
gruesa (hogares o viviendas), sin duplicar a nadie: si la tabla gruesa
tiene llaves repetidas, la función se detiene en lugar de multiplicar
renglones. Avisa cuántos registros no encontraron pareja.

## Usage

``` r
unir_tablas(x, y, columnas = NULL, mensajes = TRUE)
```

## Arguments

- x, y:

  Tablas de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
  de la misma encuesta y edición.

- columnas:

  Opcional: columnas de la tabla gruesa que quieres traer. Por omisión,
  todas las que no estén ya en la fina.

- mensajes:

  Si es `TRUE`, narra la unión.

## Value

La tabla fina con las columnas de la gruesa.

## Details

El resultado conserva el diseño muestral de la tabla que lo trae, así
que puedes pasarlo directo a
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md).

## Examples

``` r
hog <- marcar_encuesta(data.frame(folioviv = c("1", "2"), foliohog = "1", upm = c("a", "b"),
                                  est_dis = "1", factor = c(10, 20), ing_cor = c(100, 200)),
                       "enigh", 2024, "concentrado")
per <- marcar_encuesta(data.frame(folioviv = c("1", "1", "2"), foliohog = "1",
                                  numren = c("01", "02", "01"), edad = c(40, 12, 70)),
                       "enigh", 2024, "poblacion")
unir_tablas(per, hog)
#> ✔ Uní 4 columnas de concentrado a 3 registros de poblacion con folioviv y
#>   foliohog.
#>   folioviv foliohog numren edad upm est_dis factor ing_cor
#> 1        1        1     01   40   a       1     10     100
#> 2        1        1     02   12   a       1     10     100
#> 3        2        1     01   70   b       1     20     200
```
