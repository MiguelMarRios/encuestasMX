# Grupos de edad de los márgenes

Convierte la edad en años en los grupos de
[`margenes_mx()`](https://miguelmarrios.github.io/encuestasMX/reference/margenes_mx.md):
18 a 29, 30 a 44, 45 a 59 y 60 y más. Las personas menores de 18 quedan
en `NA`.

## Usage

``` r
grupos_edad(edad)
```

## Arguments

- edad:

  Edad en años.

## Value

Un factor.

## Examples

``` r
grupos_edad(c(17, 18, 35, 59, 80))
#> [1] <NA>     18 a 29  30 a 44  45 a 59  60 y más
#> Levels: 18 a 29 30 a 44 45 a 59 60 y más
```
