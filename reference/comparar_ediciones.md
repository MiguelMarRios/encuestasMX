# Comparar dos ediciones

Estima la diferencia entre dos olas de una tabla de
[`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md),
con su error estándar, su intervalo y si es estadísticamente
significativa, igual que la marca que el INEGI pone en sus tablas.
También da el cambio porcentual con su intervalo. La covarianza entre
olas se toma en cuenta, lo que importa en encuestas de panel como la
ENOE.

## Usage

``` r
comparar_ediciones(
  datos,
  variable,
  ediciones = NULL,
  por = NULL,
  tipo = c("media", "total", "razon"),
  denominador = NULL,
  escala = NULL,
  deflactor = NULL,
  confianza = 0.9,
  mensajes = TRUE
)
```

## Arguments

- datos:

  Tabla de
  [`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md).

- variable, denominador, tipo, escala:

  Como en
  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md).

- ediciones:

  Las dos olas a comparar, en orden (inicial, final). Por omisión, la
  primera y la última.

- por:

  Opcional: variables para comparar por grupos.

- deflactor:

  Opcional: número que multiplica los montos de la ola inicial para
  llevarlos a precios de la final. Por ejemplo, el INEGI compara la
  ENIGH 2022 con la 2024 en pesos de 2024.

- confianza:

  Nivel de confianza. El INEGI usa 90 %.

- mensajes:

  Si es `TRUE`, resume los resultados.

## Value

Un data frame con `inicial`, `final`, `diferencia`, `ee_diferencia`,
`li`, `ls`, `cambio_pct`, `li_pct`, `ls_pct` y `significativa`.

## Examples

``` r
set.seed(1)
f <- function(ed, media) {
  d <- data.frame(upm = rep(1:40, each = 5), est_dis = rep(1:4, each = 50),
                  factor = 10, ing_cor = rnorm(200, media, 20))
  marcar_encuesta(d, "enigh", ed, "concentrado")
}
x <- apilar_ediciones(f(2022, 100), f(2024, 110), mensajes = FALSE)
comparar_ediciones(x, "ing_cor")
#> ✔ Cambio de ing_cor entre 2022 y 2024, con intervalos al 90 %.
#>   est_2022 est_2024 diferencia ee_diferencia       li       ls cambio_pct
#> 1 100.7108 110.8128   10.10196      1.919883 6.944035 13.25989   10.03066
#>     li_pct   ls_pct significativa
#> 1 6.749814 13.31151          TRUE
```
