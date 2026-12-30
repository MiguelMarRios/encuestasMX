# Estimar con precisión

Calcula medias, proporciones, totales o razones con su error estándar,
intervalo de confianza y coeficiente de variación, en total o por
grupos. Califica la precisión como lo hace el INEGI: alta con un
coeficiente de variación menor a 15 %, moderada entre 15 y 30 %, y baja
arriba de 30 %.

## Usage

``` r
estimar(
  diseno,
  variable,
  por = NULL,
  tipo = c("media", "total", "razon"),
  denominador = NULL,
  escala = NULL,
  confianza = 0.9,
  mensajes = TRUE
)
```

## Arguments

- diseno:

  Un diseño de
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md).

- variable:

  Nombre de la variable a estimar. Si es lógica o toma solo valores 0 y
  1, se estima una proporción (en %). Si viene de
  [`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md),
  el porcentaje de cada respuesta.

- por:

  Opcional: variables para estimar por grupos (por ejemplo `"cve_ent"`).

- tipo:

  `"media"`, `"total"` o, con `denominador`, `"razon"`. Por omisión,
  media (o proporción).

- denominador:

  Para razones: variable del denominador. La razón es la suma ponderada
  de `variable` entre la de `denominador`.

- escala:

  Multiplicador del resultado. Las proporciones y las razones se dan en
  % (100); usa `1e5` para tasas por 100 mil.

- confianza:

  Nivel de confianza. El INEGI publica al 90 %.

- mensajes:

  Si es `TRUE`, avisa cuántas estimaciones son poco precisas.

## Value

Un data frame con los grupos, `estimacion`, `error_estandar`, `cv` (en
%), `li`, `ls`, `n_muestra` y `precision`. Donde hay una sola UPM, o
todos los casos son iguales, el error queda vacío y la precisión es "sin
dato": ahí no se puede medir. El intervalo de una proporción no sale de
0 a 100.

## Details

Los casos sin dato no entran al cálculo, y la función dice cuántos son y
qué parte de la población representan. También avisa si un código de "no
sabe", como 99, está entrando como si fuera una cantidad.

## Examples

``` r
set.seed(1)
x <- data.frame(upm = rep(1:40, each = 10), est_dis = rep(1:4, each = 100),
                factor = 50, ing_cor = rlnorm(400, 10), urbano = rbinom(400, 1, .7),
                region = rep(c("norte", "sur"), 200))
d <- disenar(marcar_encuesta(x, "enigh", 2024, "concentrado"), mensajes = FALSE)
estimar(d, "ing_cor")
#> ✔ Media de ing_cor, con intervalos al 90 %.
#>   estimacion error_estandar       cv       li       ls n_muestra precision
#> 1   36067.15        2065.78 5.727593 32669.25 39465.06       400      alta
estimar(d, "urbano", por = "region")
#> ✔ Proporción de urbano en 2 grupos, con intervalos al 90 %.
#>   region estimacion error_estandar       cv       li       ls n_muestra
#> 1  norte         71       2.614065 3.681781 66.70025 75.29975       200
#> 2    sur         69       3.763863 5.454874 62.80900 75.19100       200
#>   precision
#> 1      alta
#> 2      alta
```
