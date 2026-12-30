# Resumen de las encuestas que trae el paquete

Una fila por encuesta, con su tema, las ediciones que se pueden leer y
sus tablas. Para el detalle de cada tabla usa
[`encuestas_disponibles()`](https://miguelmarrios.github.io/encuestasMX/reference/encuestas_disponibles.md).

## Usage

``` r
resumen_encuestas()
```

## Value

Un data frame con `encuesta`, `nombre`, `tema`, `ediciones`, `tablas` y
`diccionario` (si el paquete trae el suyo).

## Examples

``` r
resumen_encuestas()
#>             encuesta                     nombre
#> 1              enigh                      ENIGH
#> 2           enigh_nc ENIGH (Nueva construcción)
#> 3  enigh_tradicional        ENIGH (tradicional)
#> 4               enoe                       ENOE
#> 5             envipe                     ENVIPE
#> 6            ensanut           ENSANUT Continua
#> 7        intercensal       Encuesta Intercensal
#> 8             enadid                     ENADID
#> 9             enadis                     ENADIS
#> 10             enape                      ENAPE
#> 11            enasic                     ENASIC
#> 12           enbiare                    ENBIARE
#> 13             encig                      ENCIG
#> 14            encuci                     ENCUCI
#> 15           endireh                    ENDIREH
#> 16           endutih                    ENDUTIH
#> 17              enif                       ENIF
#> 18            ensafi                     ENSAFI
#> 19              ensu                       ENSU
#> 20              enti                       ENTI
#> 21              enut                       ENUT
#> 22             molec                      MOLEC
#> 23          mopradef                   MOPRADEF
#>                                                        tema
#> 1                          Ingresos y gastos de los hogares
#> 2                          Ingresos y gastos de los hogares
#> 3                          Ingresos y gastos de los hogares
#> 4                                        Ocupación y empleo
#> 5                   Victimización y percepción de seguridad
#> 6                                         Salud y nutrición
#> 7                                      Población y vivienda
#> 8     Dinámica demográfica: fecundidad, migración, vivienda
#> 9                                            Discriminación
#> 10                     Acceso y permanencia en la educación
#> 11                                                 Cuidados
#> 12                                 Bienestar autorreportado
#> 13     Calidad de servicios públicos, trámites y corrupción
#> 14                                           Cultura cívica
#> 15 Violencia contra las mujeres y relaciones en los hogares
#> 16           Internet, celular y computadora en los hogares
#> 17                                     Inclusión financiera
#> 18                                         Salud financiera
#> 19                                 Seguridad pública urbana
#> 20                                         Trabajo infantil
#> 21                                           Uso del tiempo
#> 22                                                  Lectura
#> 23                               Deporte y ejercicio físico
#>                              ediciones tablas diccionario
#> 1        2016, 2018, 2020, 2022 y 2024      5        TRUE
#> 2              2008, 2010, 2012 y 2014      3       FALSE
#> 3              2008, 2010, 2012 y 2014      3       FALSE
#> 4                          2005 a 2026      5        TRUE
#> 5                          2015 a 2026      6        TRUE
#> 6  2020, 2021, 2022, 2023, 2024 y 2025      2        TRUE
#> 7                                 2025      2       FALSE
#> 8                    2014, 2018 y 2023      7        TRUE
#> 9                          2017 y 2022     18        TRUE
#> 10                                2021      2        TRUE
#> 11                                2022      6        TRUE
#> 12                         2021 y 2025      4        TRUE
#> 13 2015, 2017, 2019, 2021, 2023 y 2025      7        TRUE
#> 14                                2020      5        TRUE
#> 15                         2016 y 2021     32        TRUE
#> 16                         2018 a 2025      5        TRUE
#> 17                   2018, 2021 y 2024      5        TRUE
#> 18                                2023      4        TRUE
#> 19                         2018 a 2026      5        TRUE
#> 20                         2019 y 2022      8        TRUE
#> 21                         2019 y 2024      5        TRUE
#> 22                   2023, 2024 y 2025      4        TRUE
#> 23                   2023, 2024 y 2025      4        TRUE
```
