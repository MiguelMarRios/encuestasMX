# Ficha metodológica de un diseño

Resume, en una tabla lista para un anexo, la fuente y el diseño muestral
de un análisis: encuesta, edición, tabla, registros, UPM, estratos,
factor, criterio de precisión, fecha y versiones de los paquetes.

## Usage

``` r
ficha_metodologica(diseno, confianza = 0.9)
```

## Arguments

- diseno:

  Un diseño de
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md).

- confianza:

  Nivel de confianza que usaste.

## Value

Un data frame de dos columnas, `concepto` y `valor`.

## Examples

``` r
x <- data.frame(upm = rep(1:10, each = 3), est_dis = rep(1:2, each = 15),
                factor = 10, ing_cor = 1:30)
d <- disenar(marcar_encuesta(x, "enigh", 2024, "concentrado"), mensajes = FALSE)
ficha_metodologica(d)
#>                          concepto
#> 1                          Fuente
#> 2                           Tabla
#> 3              Unidad de análisis
#> 4        Registros en el análisis
#> 5          Población representada
#> 6  Unidades primarias de muestreo
#> 7                        Estratos
#> 8             Factor de expansión
#> 9    Niveles de representatividad
#> 10                 Comparabilidad
#> 11                       Varianza
#> 12             Nivel de confianza
#> 13          Criterio de precisión
#> 14                          Fecha
#> 15                      Versiones
#>                                                                                                    valor
#> 1                                                                                      INEGI, ENIGH 2024
#> 2                                                                                            concentrado
#> 3                                                                                                hogares
#> 4                                                                                                     30
#> 5                                                                                                    300
#> 6                                                                                                     10
#> 7                                                                                                      2
#> 8                                                                                                 factor
#> 9                                                                 nacional, entidad, tamaño de localidad
#> 10                                                                        ENIGH Nueva serie (desde 2016)
#> 11 Linealización de Taylor con conglomerados y estratos; estratos con una sola UPM centrados en la media
#> 12                                                                                                  90 %
#> 13                                                       CV < 15 % alta; 15 a 30 % moderada; > 30 % baja
#> 14                                                                                            2026-12-30
#> 15                                             R 4.6.2, encuestasMX 0.8.1, survey 4.5, importinegi 2.0.0
```
