# Diseño de una muestra calibrada

Devuelve el diseño del paquete survey que guardó
[`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md),
para usar
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
con errores estándar que reconocen la calibración.

## Usage

``` r
disenar_calibrado(datos)
```

## Arguments

- datos:

  Salida de
  [`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md).

## Value

Un objeto `survey.design`.

## Examples

``` r
set.seed(1)
panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 300, TRUE, c(.35, .65)), y = rnorm(300))
x <- calibrar(panel, margenes_mx(variables = "sexo"), mensajes = FALSE)
estimar(disenar_calibrado(x), "y", mensajes = FALSE)
#>     estimacion error_estandar       cv         li        ls n_muestra precision
#> 1 -0.002941582     0.06540866 2223.588 -0.1105293 0.1046461       300      baja
```
