# Indicadores oficiales disponibles

Los indicadores que
[`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
reproduce con la definición del INEGI, y la cifra oficial con la que se
verificó cada uno.

## Usage

``` r
indicadores_disponibles(encuesta = NULL)
```

## Arguments

- encuesta:

  Opcional: una o varias claves, como `"enigh"`, `"enoe"` o `"endutih"`.
  [`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
  da la lista completa.

## Value

Un data frame con una fila por indicador.

## Examples

``` r
indicadores_disponibles("enoe")
#>   encuesta tabla                       indicador
#> 1     enoe  sdem              tasa_participacion
#> 2     enoe  sdem               tasa_desocupacion
#> 3     enoe  sdem               tasa_informalidad
#> 4     enoe  sdem poblacion_economicamente_activa
#>                           descripcion                             unidad
#> 1     Tasa de participación económica % de la población de 15 años o más
#> 2                Tasa de desocupación                        % de la PEA
#> 3 Tasa de informalidad laboral (TIL1)          % de la población ocupada
#> 4     Población económicamente activa                           personas
#>                                                                          calculo
#> 1 Población económicamente activa (clase1 = 1) entre población de 15 años o más.
#> 2                                   Población desocupada (clase2 = 2) entre PEA.
#> 3                     Ocupados en empleo informal (emp_ppal = 1) entre ocupados.
#> 4                                                 Total ponderado de clase1 = 1.
#>                       oficial
#> 1        ENOE 2025-IV: 59.3 %
#> 2         ENOE 2025-IV: 2.5 %
#> 3        ENOE 2025-IV: 55.0 %
#> 4 ENOE 2025-IV: 61.3 millones
```
