# Usar tu propio diccionario

Para encuestas que el paquete no trae. Con él funcionan
[`consultar_diccionario()`](https://miguelmarrios.github.io/encuestasMX/reference/consultar_diccionario.md),
[`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md),
[`corregir_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/corregir_datos.md)
y
[`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md).

## Usage

``` r
poner_diccionario(datos, variables, codigos)
```

## Arguments

- datos:

  Un data frame.

- variables:

  Data frame con `variable` y `descripcion`.

- codigos:

  Data frame con `variable`, `valor` y `etiqueta`.

## Value

`datos` con el diccionario guardado.

## Examples

``` r
x <- data.frame(p1 = c(1, 2, 9))
x <- poner_diccionario(x, data.frame(variable = "p1", descripcion = "¿Tiene agua diario?"),
                       data.frame(variable = "p1", valor = c(1, 2, 9),
                                  etiqueta = c("Sí", "No", "No sabe")))
codificar(x)
#> ✔ Codifiqué 1 variable con sus respuestas.
#> ℹ 1 respuestas “no sabe” o “no especificado” quedaron vacías; las que más: p1
#>   (1).
#>     p1
#> 1   Sí
#> 2   No
#> 3 <NA>
```
