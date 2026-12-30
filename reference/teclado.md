# Escribir código con sugerencias, como en el teclado del teléfono

Va sugiriendo lo que sigue mientras escribes: la función, la encuesta,
el año, la tabla y la variable. También busca por tema: si escribes
"internet" o "violencia" te dice en qué encuesta, tabla y columna está y
te arma el código. Marca lo que no existe (un año sin encuesta, una
variable de otra tabla) antes de que lo corras y aprende de lo que
eliges.

## Usage

``` r
teclado(navegador = NULL, script = TRUE, mensajes = TRUE)

cerrar_teclado()

copiar_teclado(archivo, reemplazar = FALSE)
```

## Arguments

- navegador:

  Función que abre la dirección, o `FALSE` para no abrirla. Por omisión,
  el panel de RStudio si lo hay; si no, tu navegador.

- script:

  Si es `TRUE` y usas el editor propio en RStudio, *Mandar a R* abre el
  código en un script nuevo.

- mensajes:

  Si es `TRUE`, dice en qué dirección quedó abierto.

- archivo:

  Dónde guardar una copia que se abre con doble clic, sin R.

- reemplazar:

  Si es `TRUE`, escribe encima del que ya exista.

## Value

La dirección local del editor, de forma invisible. `cerrar_teclado()`
devuelve `TRUE` si había uno abierto y `copiar_teclado()`, la ruta del
archivo.

## Details

En RStudio se abre en el panel *Viewer* y sigue a tu script: lee la
línea donde está el cursor y, al tocar una sugerencia, la escribe ahí.
Para no soltar el teclado, asigna un atajo a *Aceptar la sugerencia* en
*Tools \> Modify Keyboard Shortcuts*. Mientras R está ocupado, las
sugerencias esperan.

Fuera de RStudio se abre en el navegador con su propio editor. Con *Tab*
aceptas la primera sugerencia, con Alt+2 y Alt+3 las otras dos y con la
flecha hacia abajo entras a la lista. *Mandar a R* escribe el código en
la consola. Nunca lo ejecuta: eso lo decides tú.

En JupyterLab usa
[`activar_sugerencias()`](https://miguelmarrios.github.io/encuestasMX/reference/activar_sugerencias.md),
que las pone en el menú de Tab.

Todo ocurre en tu computadora y funciona sin internet.

## Examples

``` r
if (FALSE) { # interactive()
teclado()
}
```
