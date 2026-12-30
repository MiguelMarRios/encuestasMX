# Estimar para áreas pequeñas (Fay-Herriot)

Mejora estimaciones directas por municipio (o por cualquier área) que la
muestra no alcanza a sostener, combinándolas con un modelo de regresión
sobre variables de contexto. Es el modelo de Fay y Herriot (1979), el
que usan las oficinas de estadística para áreas pequeñas: en cada área,
la estimación final pesa más la encuesta cuando es precisa y más el
modelo cuando no lo es. Las áreas sin muestra reciben la predicción
sintética del modelo.

## Usage

``` r
estimar_areas(
  directas,
  covariables,
  area = NULL,
  estimacion = "estimacion",
  error = "error_estandar",
  areas = NULL,
  mensajes = TRUE
)
```

## Arguments

- directas:

  Data frame con una fila por área: la clave, la estimación directa y su
  error estándar, como la salida de
  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
  con `por`.

- covariables:

  Nombres de las covariables. Si no están en `directas` y la clave es
  municipal, se toman de
  [`contextoMX::contexto_municipal`](https://rdrr.io/pkg/contextoMX/man/contexto_municipal.html).

- area, estimacion, error:

  Columnas con la clave del área, la estimación directa y su error
  estándar.

- areas:

  Opcional: vector con todas las claves para las que quieres resultado,
  también las que no tienen muestra. Por omisión, las de `directas`; con
  covariables de contextoMX y `areas = "todas"`, los 2,469 municipios.

- mensajes:

  Si es `TRUE`, resume cuánto mejoró la precisión.

## Value

Un data frame por área con `directa`, `ee_directa`, `cv_directa`,
`eblup`, `ee_eblup`, `cv_eblup`, `gamma` (peso de la encuesta), `tipo`
(`"modelo"` o `"sintética"`) y `precision`. El atributo `"modelo"` trae
los coeficientes, la varianza de área y la correlación entre la
estimación directa y la del modelo.

## Details

La varianza del efecto de área se estima por máxima verosimilitud
restringida (REML) y el error cuadrático medio, con la aproximación de
Prasad y Rao corregida para REML (Datta y Lahiri, 2000).

## References

Fay, R. E. y Herriot, R. A. (1979). Estimates of income for small
places. *Journal of the American Statistical Association*, 74, 269-277.

## Examples

``` r
set.seed(2)
m <- 60
x <- rnorm(m)
verdad <- 50 + 8 * x + rnorm(m, 0, 3)
ee <- runif(m, 2, 9)
directas <- data.frame(area = sprintf("A%02d", 1:m), estimacion = verdad + rnorm(m, 0, ee),
                       error_estandar = ee, x = x)
r <- estimar_areas(directas, "x")
#> ✔ Modelo de Fay-Herriot con 60 áreas con muestra y 1 covariable.
#> ℹ El coeficiente de variación bajó 58 % en la mediana de las áreas; las de
#>   precisión baja pasaron de 0 a 0.
head(r)
#>   area  directa ee_directa cv_directa    eblup ee_eblup cv_eblup      gamma
#> 1  A01 45.51021   8.249138  18.125905 41.85672 2.233953 5.337143 0.05970684
#> 2  A02 56.87585   4.112019   7.229815 52.31673 2.112688 4.038266 0.20353329
#> 3  A03 64.84454   5.886533   9.077917 63.65586 2.290131 3.597676 0.11087228
#> 4  A04 35.27862   7.286514  20.654190 39.24581 2.259765 5.757978 0.07525902
#> 5  A05 61.98273   8.694978  14.028065 49.52875 2.177399 4.396233 0.05406336
#> 6  A06 36.94094   8.680180  23.497457 49.94421 2.176128 4.357118 0.05423784
#>     tipo precision
#> 1 modelo      alta
#> 2 modelo      alta
#> 3 modelo      alta
#> 4 modelo      alta
#> 5 modelo      alta
#> 6 modelo      alta
```
