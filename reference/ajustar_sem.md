# Modelos de ecuaciones estructurales y factoriales con diseño de encuesta

Ajusta un modelo de lavaan tomando en cuenta ponderadores, UPM **y
estratos**, también con preguntas ordinales (escalas Likert, sí/no). Es
lo que hacía el paquete lavaan.survey, ahora retirado de CRAN, extendido
a variables ordinales, que aquél no manejaba.

## Usage

``` r
ajustar_sem(
  diseno,
  modelo,
  ordinales = NULL,
  metodo = c("auto", "linealizacion", "replicas"),
  replicas = 300,
  mensajes = TRUE,
  ...
)
```

## Arguments

- diseno:

  Diseño de
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md),
  [`disenar_calibrado()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar_calibrado.md)
  o
  [`survey::svydesign()`](https://rdrr.io/pkg/survey/man/svydesign.html).

- modelo:

  Modelo en sintaxis de lavaan.

- ordinales:

  Nombres de las variables ordinales; `TRUE` si todas lo son. Pueden ser
  factores (en su orden) o números.

- metodo:

  `"auto"`, `"linealizacion"` o `"replicas"`.

- replicas:

  Número de réplicas.

- mensajes:

  Si es `TRUE`, resume lo que hizo.

- ...:

  Otros argumentos de
  [`lavaan::sem()`](https://rdrr.io/pkg/lavaan/man/sem.html), como
  `group`, `group.equal` o `std.lv`.

## Value

Un objeto de lavaan: funcionan
[`summary()`](https://rdrr.io/r/base/summary.html),
`standardizedSolution()`, `fitMeasures()` y `lavTestLRT()`.

## Details

Con ítems ordinales, el modelo se ajusta a los umbrales y las
correlaciones policóricas (WLSMV). La función calcula la matriz de
covarianzas de esos estadísticos según el diseño de la muestra y se la
da a lavaan. Por eso quedan corregidos los errores estándar y también la
ji cuadrada, el CFI, el TLI y el RMSEA, que salen en las versiones
`.scaled`.

## Métodos

- `"linealizacion"`: series de Taylor. Exacta y rápida. Se usa cuando
  todas las variables son ordinales, o todas continuas, sin covariables.

- `"replicas"`: vuelve a calcular los estadísticos con ponderadores
  réplica (bootstrap que respeta estratos y UPM). Se usa cuando hay
  covariables o se mezclan variables ordinales y continuas. Tarda más y
  depende de la semilla.

## Límites

- Los casos con algún dato faltante en el modelo se excluyen, pero su
  UPM sigue contando en la varianza.

- Con `group`, lavaan supone grupos independientes. Si los grupos
  conviven en las mismas UPM (hombres y mujeres, por ejemplo), las
  pruebas *entre* grupos son aproximadas.

- Los índices de ajuste con WLSMV tienden a verse mejor que con ML: los
  puntos de corte usuales no están pensados para ellos.

## References

Oberski D (2014).
[doi:10.18637/jss.v057.i01](https://doi.org/10.18637/jss.v057.i01) .

Muthén B, Satorra A (1995). Complex sample data in structural equation
modeling. *Sociological Methodology* 25, 267-316.

## See also

[`correlacion_policorica()`](https://miguelmarrios.github.io/encuestasMX/reference/correlacion_policorica.md)

## Examples

``` r
# Encuesta inventada: 60 UPM en 6 estratos y cuatro preguntas ordinales
set.seed(1)
upm <- rep(1:60, each = 10)
f <- rnorm(60, 0, 0.5)[upm] + rnorm(600)
d <- data.frame(upm, estrato = ceiling(upm / 10), peso = runif(600, 1, 3))
for (i in 1:4) d[[paste0("p", i)]] <- as.integer(cut(f + rnorm(600), c(-Inf, -1, 0.3, Inf)))
s <- survey::svydesign(~upm, strata = ~estrato, weights = ~peso, data = d)
m <- ajustar_sem(s, "factor =~ p1 + p2 + p3 + p4", ordinales = TRUE)
#> ✔ Ajusté el modelo con 600 casos, 60 UPM y 6 estratos.
#> ℹ Correlaciones policóricas (WLSMV); varianzas del diseño por linealización.
#> ℹ Reporta los índices .scaled: son los que toman en cuenta el diseño.
lavaan::fitMeasures(m, c("cfi.scaled", "rmsea.scaled"))
#>   cfi.scaled rmsea.scaled 
#>            1            0 
```
