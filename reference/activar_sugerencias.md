# Sugerencias al presionar Tab, en JupyterLab y en la consola

Hace que la tecla Tab conozca las encuestas. Dentro de
[`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
ofrece las claves, los años, las tablas y los trimestres que existen; en
[`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md),
los indicadores de esa tabla; en
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md),
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
y
[`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md),
sus variables. También encuentra por tema: con `leer_encuesta("viol` y
Tab sale la ENDIREH, y con `estimar("internet` las preguntas que hablan
de internet.

## Usage

``` r
activar_sugerencias(encender = TRUE, mensajes = TRUE)
```

## Arguments

- encender:

  `FALSE` para volver a como estaba.

- mensajes:

  Si es `TRUE`, dice qué hizo.

## Value

Lo que había antes, de forma invisible.

## Details

Funciona donde R resuelve las sugerencias: JupyterLab, Jupyter Notebook
y la consola de R en una terminal. RStudio tiene las suyas y no deja
cambiarlas: ahí usa
[`teclado()`](https://miguelmarrios.github.io/encuestasMX/reference/teclado.md).
En JupyterLab puedes hacer que salgan solas mientras escribes en
*Settings \> Settings Editor \> Code Completion*, con *Enable
autocompletion*.

Lo demás se sigue completando igual que siempre. El cambio dura lo que
dure la sesión.

## Examples

``` r
antes <- activar_sugerencias()
#> ✔ Listo. Presiona Tab dentro de `leer_encuesta()`, `estimar()` y las demás.
activar_sugerencias(FALSE)
#> ✔ Tab vuelve a ser el de R.
```
