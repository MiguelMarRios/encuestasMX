# Ponderar por propensión con una muestra de referencia

Estima, con una regresión logística, la probabilidad de que una persona
con ciertas características esté en tu panel y no en una muestra
probabilística de referencia (como la ENIGH, la ENOE o la Intercensal),
y da a cada panelista un peso inverso a esa propensión. Corrige
diferencias en combinaciones de variables que el raking por márgenes no
ve. Es común calibrar después
([`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
con `peso = "peso_propension"`).

## Usage

``` r
ponderar_propension(
  panel,
  referencia,
  variables,
  peso_referencia,
  nombre = "peso_propension",
  mensajes = TRUE
)
```

## Arguments

- panel:

  Data frame del panel (muestra no probabilística).

- referencia:

  Data frame de la muestra de referencia, con las mismas variables.

- variables:

  Variables explicativas, presentes en ambas tablas.

- peso_referencia:

  Columna de `referencia` con su factor de expansión.

- nombre:

  Nombre de la columna de pesos que se agrega al panel.

- mensajes:

  Si es `TRUE`, resume el resultado.

## Value

`panel` con la columna de pesos, que suma el total de la referencia. El
atributo `"modelo"` trae la regresión.

## Examples

``` r
set.seed(2)
pob <- data.frame(edad = sample(18:80, 4000, TRUE), urbano = rbinom(4000, 1, .7))
ref <- pob[sample(4000, 800), ]; ref$factor <- 4000 / 800
p <- plogis(-3 + 0.04 * (60 - pob$edad) + 1.2 * pob$urbano)
panel <- pob[rbinom(4000, 1, p) == 1, ]
x <- ponderar_propension(panel, ref, c("edad", "urbano"), "factor")
#> ✔ Pesos por propensión para 752 panelistas con edad y urbano; suman 4,000.
#> ℹ Tamaño de muestra efectivo: 491 (efecto de diseño 1.53). Peso máximo: 5.9
#>   veces el promedio.
```
