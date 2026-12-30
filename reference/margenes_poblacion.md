# Población de 18 años o más por estado

Márgenes que usa
[`margenes_mx()`](https://miguelmarrios.github.io/encuestasMX/reference/margenes_mx.md):
la población de 18 años o más de cada estado por sexo, grupo de edad,
escolaridad y tamaño de localidad.

## Usage

``` r
margenes_poblacion
```

## Format

Un data frame con `cve_ent`, `nombre_estado`, `variable`, `categoria` y
`total` (personas). Escolaridad: básica o menos (hasta secundaria o
estudios técnicos con primaria), media superior (bachillerato, técnicos
con secundaria o preparatoria, normal básica) y superior (normal de
licenciatura, licenciatura y posgrado). Los casos sin dato se reparten
en proporción.

## Source

INEGI, Encuesta Intercensal 2025, microdatos de personas, ponderados con
su factor de expansión. Se genera con `data-raw/margenes.R`.
