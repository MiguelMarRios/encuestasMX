# Armar el diseño muestral

Convierte una tabla de
[`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
o
[`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)
en un diseño del paquete survey con las unidades primarias de muestreo,
los estratos y el factor de expansión que corresponden a esa encuesta.
Con eso, los errores estándar respetan el muestreo por conglomerados,
que es lo que casi siempre se omite.

## Usage

``` r
disenar(datos, filtro = NULL, mensajes = TRUE)
```

## Arguments

- datos:

  Tabla con el atributo `"encuestasMX"`.

- filtro:

  Opcional: expresión lógica para quedarse con una subpoblación, por
  ejemplo `edad >= 18`. Se aplica después de armar el diseño, como debe
  ser, para no subestimar los errores.

- mensajes:

  Si es `TRUE`, dice qué diseño armó.

## Value

Un objeto `survey.design`.

## Examples

``` r
x <- data.frame(upm = rep(1:20, each = 5), est_dis = rep(1:4, each = 25),
                factor = 100, ing_cor = 1:100)
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
d <- disenar(x)
#> ✔ ENIGH 2024: 20 UPM en 4 estratos, factor factor.
```
