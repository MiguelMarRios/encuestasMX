# Márgenes de población para calibrar

La población de 18 años o más de México por sexo, grupo de edad,
escolaridad y tamaño de localidad, estimada con la Encuesta Intercensal
2025. Son los objetivos que usa
[`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
para que una muestra represente al país o a uno o varios estados.

## Usage

``` r
margenes_mx(estado = NULL, variables = NULL)
```

## Arguments

- estado:

  Opcional: estados (en cualquier forma que acepte territorioMX). Con
  `NULL`, todo el país.

- variables:

  Opcional: cuáles de `"sexo"`, `"edad"`, `"escolaridad"` y
  `"tamano_localidad"`.

## Value

Un data frame con `variable`, `categoria`, `total` y `pct`.

## Examples

``` r
margenes_mx()
#>            variable       categoria    total   pct
#> 1              sexo           Mujer 50555387 52.84
#> 2              sexo          Hombre 45121903 47.16
#> 3              edad         18 a 29 24432721 25.54
#> 4              edad         30 a 44 28622502 29.92
#> 5              edad         45 a 59 23435986 24.49
#> 6              edad        60 y más 19186081 20.05
#> 7       escolaridad  Básica o menos 47263443 49.40
#> 8       escolaridad  Media superior 24561792 25.67
#> 9       escolaridad        Superior 23852055 24.93
#> 10 tamano_localidad  Menos de 2,500 19202654 20.07
#> 11 tamano_localidad  2,500 a 14,999 13873090 14.50
#> 12 tamano_localidad 15,000 a 99,999 14559209 15.22
#> 13 tamano_localidad   100,000 y más 48042337 50.21
margenes_mx("CDMX", variables = c("sexo", "edad"))
#>   variable categoria   total   pct
#> 1     sexo     Mujer 4005627 53.51
#> 2     sexo    Hombre 3480750 46.49
#> 3     edad   18 a 29 1635214 21.84
#> 4     edad   30 a 44 2162078 28.88
#> 5     edad   45 a 59 1874384 25.04
#> 6     edad  60 y más 1814701 24.24
```
