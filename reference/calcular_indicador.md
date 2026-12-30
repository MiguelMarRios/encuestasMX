# Calcular un indicador oficial

Reproduce un indicador con la definición, el universo y el diseño
muestral que usa el INEGI, en total o por grupos, con su precisión.

## Usage

``` r
calcular_indicador(
  datos,
  indicador,
  por = NULL,
  confianza = 0.9,
  mensajes = TRUE
)
```

## Arguments

- datos:

  Tabla de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md).

- indicador:

  Nombre de
  [`indicadores_disponibles()`](https://miguelmarrios.github.io/encuestasMX/reference/indicadores_disponibles.md).

- por:

  Opcional: variables para desagregar. `"cve_ent"` siempre está
  disponible y agrega el nombre del estado.

- confianza:

  Nivel de confianza. El INEGI publica al 90 %.

- mensajes:

  Si es `TRUE`, avisa cuántas estimaciones son poco precisas.

## Value

Un data frame como el de
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md),
con una columna `indicador`.

## Examples

``` r
if (FALSE) { # interactive()
enoe <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
calcular_indicador(enoe, "tasa_desocupacion")
calcular_indicador(enoe, "tasa_desocupacion", por = "cve_ent")
}
```
