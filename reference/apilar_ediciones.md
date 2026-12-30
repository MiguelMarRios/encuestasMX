# Juntar varias ediciones u olas de una encuesta

Apila la misma tabla de varias ediciones (o trimestres) en una sola, con
una columna `.edicion`, lista para
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
y
[`comparar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_ediciones.md).
Antes de juntar revisa tres cosas y las dice:

## Usage

``` r
apilar_ediciones(
  ...,
  variables = NULL,
  solo_comunes = FALSE,
  cruzar_rupturas = FALSE,
  mensajes = TRUE
)
```

## Arguments

- ...:

  Tablas de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
  de la misma encuesta y tabla, en distintas ediciones u olas. También
  acepta una lista.

- variables:

  Opcional: variables a revisar. Por omisión, todas.

- solo_comunes:

  Si es `TRUE`, conserva sólo las variables presentes en todas las olas.

- cruzar_rupturas:

  Si es `TRUE`, permite juntar ediciones de series distintas (bajo tu
  responsabilidad).

- mensajes:

  Si es `TRUE`, informa lo que encontró.

## Value

Un data frame con todas las olas, la columna `.edicion` y el atributo
`"revision"` con la salida de
[`revisar_variables()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_variables.md).

## Details

- **Ítems que no están en todas las olas.** Se conservan, con `NA` en
  las olas donde no existen, o se descartan con `solo_comunes = TRUE`.

- **Ítems que cambiaron de codificación** (una categoría con al menos
  0.5 % de los registros en una ola que no aparece en otra). Se
  conservan, pero se avisa: unir categorías distintas como si fueran la
  misma es el error más común.

- **Rupturas de serie.** Si las ediciones pertenecen a series que el
  INEGI no considera comparables, se detiene, salvo que pidas
  `cruzar_rupturas = TRUE`.

El diseño muestral se ajusta solo: en encuestas transversales, cada
edición es una muestra distinta y sus estratos se separan; en las de
panel (la ENOE), las viviendas que vuelven en varias olas (hasta cinco
trimestres) se tratan como el mismo conglomerado, para no subestimar los
errores.

## Examples

``` r
a <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 2, 1, 2), p1 = 1),
                     "enigh", 2022, "concentrado")
b <- marcar_encuesta(data.frame(upm = 1:4, est_dis = 1, factor = 1, sexo = c(1, 3, 1, 3), p2 = 1),
                     "enigh", 2024, "concentrado")
x <- apilar_ediciones(a, b)
#> ✔ Junté 2 olas (2022 y 2024): 8 registros.
#> ! 2 variables no están en todas las olas y quedaron con NA donde faltan: p1 y
#>   p2.
#> ! 1 variable cambia de categorías entre olas: sexo.
#> ℹ Revisa el cuestionario de cada edición antes de compararlas. Detalle en
#>   `attr(x, "revision")`.
table(x$.edicion)
#> 
#> 2022 2024 
#>    4    4 
```
