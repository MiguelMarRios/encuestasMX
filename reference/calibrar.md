# Calibrar una muestra a la población (raking)

Calcula pesos para que la muestra reproduzca, a la vez, la composición
de la población en varias variables: sexo, edad, escolaridad, región o
las que indiques. Es el procedimiento estándar para encuestas en línea o
por teléfono, cuyos participantes no se eligieron al azar, y también
para ajustar encuestas probabilísticas con no respuesta.

## Usage

``` r
calibrar(
  datos,
  margenes,
  peso = NULL,
  limites = NULL,
  nombre = "peso",
  mensajes = TRUE
)
```

## Arguments

- datos:

  Un data frame con una fila por persona entrevistada.

- margenes:

  Objetivos: un data frame con `variable`, `categoria` y `total` (o
  `pct`), como el de
  [`margenes_mx()`](https://miguelmarrios.github.io/encuestasMX/reference/margenes_mx.md).
  Los nombres de `variable` deben ser columnas de `datos`, y sus
  valores, las categorías.

- peso:

  Opcional: columna con pesos iniciales (por ejemplo, de
  [`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md)
  o el factor de una encuesta). Por omisión, 1.

- limites:

  Opcional: pesos mínimo y máximo relativos al peso promedio, por
  ejemplo `c(0.2, 5)`.

- nombre:

  Nombre de la columna de pesos que se agrega.

- mensajes:

  Si es `TRUE`, resume el resultado.

## Value

`datos` con la columna de pesos, que suma el total de la población. El
atributo `"calibracion"` trae la comparación entre la muestra, la
muestra ponderada y el objetivo, y el atributo `"diseno"` un diseño del
paquete survey con errores estándar que toman en cuenta la calibración.

## Details

El método es el raking (ajuste proporcional iterativo): ajusta los pesos
hasta que cuadre la primera variable, luego la segunda, y repite hasta
que todas cuadran a la vez. Con `limites` alterna el raking con el
recorte de los pesos extremos, que cuestan precisión, hasta cumplir las
dos cosas. Si los límites son tan estrechos que no se puede, respeta los
límites y avisa cuánto faltó para llegar al objetivo.

## Examples

``` r
set.seed(1)
panel <- data.frame(sexo = sample(c("Mujer", "Hombre"), 500, TRUE, c(.4, .6)),
                    edad = grupos_edad(sample(18:80, 500, TRUE, prob = exp(-(18:80) / 25))))
x <- calibrar(panel, margenes_mx(variables = c("sexo", "edad")))
#> ✔ Calibré 500 casos a 2 variables (sexo y edad); los pesos suman 95,677,290.
#> ℹ Tamaño de muestra efectivo: 404 de 500 (efecto de diseño 1.24). Peso máximo:
#>   2.2 veces el promedio.
#> ℹ La mayor corrección fue en edad = 18 a 29: 40.8 % en la muestra contra 25.5 %
#>   en la población.
attr(x, "calibracion")
#>   variable categoria pct_muestra pct_ponderado pct_objetivo
#> 1     sexo     Mujer        37.6      52.83948     52.83948
#> 2     sexo    Hombre        62.4      47.16052     47.16052
#> 3     edad   18 a 29        40.8      25.53659     25.53659
#> 4     edad   30 a 44        29.8      29.91567     29.91567
#> 5     edad   45 a 59        17.0      24.49483     24.49483
#> 6     edad  60 y más        12.4      20.05291     20.05291
```
