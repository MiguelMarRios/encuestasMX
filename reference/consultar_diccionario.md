# Consultar el diccionario de una encuesta

Dice qué significa cada columna y cada código, sin abrir los PDF del
INEGI. Puedes buscar por palabra: encuentra igual con o sin acentos.

## Usage

``` r
consultar_diccionario(datos, buscar = NULL)
```

## Arguments

- datos:

  Tabla de
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md),
  de
  [`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)
  o de
  [`ensanutMX::leer_ensanut()`](https://rdrr.io/pkg/ensanutMX/man/leer_ensanut.html).

- buscar:

  Opcional: palabra o palabras que deben aparecer en el nombre, la
  descripción o las respuestas.

## Value

Un data frame con `variable`, `descripcion` y `respuestas`.

## Details

Hay diccionarios de casi todas las encuestas;
[`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
dice de cuáles. Salen de los datos abiertos del INEGI. En la ENOE se usa
el del trimestre más cercano con el mismo cuestionario (ampliado o
básico). La Intercensal 2025 no tiene uno en un formato que se pueda
leer; para esa usa
[`poner_diccionario()`](https://miguelmarrios.github.io/encuestasMX/reference/poner_diccionario.md).

## Examples

``` r
x <- data.frame(folioviv = "1", foliohog = "1", ubica_geo = "09007", sexo_jefe = 2,
                upm = 1, est_dis = 1, factor = 1)
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
consultar_diccionario(x, "sexo")
#>    variable             descripcion            respuestas
#> 1 sexo_jefe Sexo del jefe del hogar 1 = Hombre; 2 = Mujer
```
