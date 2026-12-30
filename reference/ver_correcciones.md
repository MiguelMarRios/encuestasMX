# Ver las correcciones hechas

Lista lo que cambió
[`corregir_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/corregir_datos.md),
para reportarlo en tu método.

## Usage

``` r
ver_correcciones(datos)
```

## Arguments

- datos:

  Data frame devuelto por
  [`corregir_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/corregir_datos.md).

## Value

Un data frame con `variable`, `problema`, `casos`, `ejemplo` y
`propuesta`, vacío si no se corrigió nada.

## Examples

``` r
x <- data.frame(cvegeo = c("1001", "09015"))
ver_correcciones(corregir_datos(x, "todo", mensajes = FALSE))
#>   variable                                           problema casos ejemplo
#> 1   cvegeo Claves sin el cero inicial (deben tener 5 dígitos)     1    1001
#>        propuesta
#> 1 Escribir 01001
```
