# Correlaciones policóricas con diseño de encuesta

Correlación entre preguntas ordinales (tetracórica si son de sí o no),
con el error estándar que corresponde al diseño de la muestra.

## Usage

``` r
correlacion_policorica(diseno, variables, confianza = 0.95)
```

## Arguments

- diseno:

  Diseño de
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md),
  [`disenar_calibrado()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar_calibrado.md)
  o
  [`survey::svydesign()`](https://rdrr.io/pkg/survey/man/svydesign.html).

- variables:

  Dos o más variables ordinales del diseño.

- confianza:

  Nivel del intervalo. Se calcula con la transformación de Fisher, para
  que no pase de -1 o 1.

## Value

Un data frame con cada par: `correlacion`, `error_estandar`, `li`, `ls`
y `efecto_diseno` (cuántas veces crece la varianza respecto a una
muestra simple del mismo tamaño).

## Examples

``` r
set.seed(1)
upm <- rep(1:40, each = 10); f <- rnorm(400)
d <- data.frame(upm, a = cut(f + rnorm(400), 3, FALSE), b = cut(f + rnorm(400), 4, FALSE))
correlacion_policorica(survey::svydesign(~upm, weights = ~1, data = d), c("a", "b"))
#>   variable_1 variable_2 correlacion error_estandar        li        ls
#> 1          a          b   0.4549294     0.05669034 0.3370767 0.5587449
#>   efecto_diseno
#> 1      1.058982
```
