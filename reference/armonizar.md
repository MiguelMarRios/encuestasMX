# Armonizar variables comunes

Agrega a cualquier tabla de
[`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
las mismas variables con el mismo nombre y las mismas categorías, para
comparar encuestas sin recodificar cada vez: `cve_ent`, `cvegeo` (cuando
la encuesta identifica el municipio), `mujer` (lógica), `edad` y
`tamano_localidad`.

## Usage

``` r
armonizar(datos, mensajes = TRUE)
```

## Arguments

- datos:

  Tabla de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md).

- mensajes:

  Si es `TRUE`, dice qué agregó.

## Value

`datos` con las columnas armonizadas al final.

## Details

En la ENIGH `concentrado`, sexo y edad son los de la persona que
encabeza el hogar. La ENVIPE no publica tamaño de localidad, sino
dominio urbano o rural, así que ahí `tamano_localidad` queda vacío.

## Examples

``` r
x <- data.frame(UPM = 1, EST_DIS = 1, FACTOR = 1, UBICA_GEO = "09007", SEXO_JEFE = 2,
                EDAD_JEFE = 40, TAM_LOC = 1)
armonizar(marcar_encuesta(x, "enigh", 2024, "concentrado"))
#> ✔ Agregué cve_ent, cvegeo, mujer, edad y tamano_localidad.
#>   upm est_dis factor ubica_geo sexo_jefe edad_jefe tam_loc cve_ent cvegeo mujer
#> 1   1       1      1     09007         2        40       1      09  09007  TRUE
#>   edad tamano_localidad
#> 1   40    100,000 y más
```
