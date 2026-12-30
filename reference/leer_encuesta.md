# Leer una encuesta del INEGI

Descarga (o toma de tu disco) una tabla de microdatos y la deja lista
para
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md):
nombres de columna en minúsculas y la identificación de la encuesta
guardada en la tabla, para que las demás funciones sepan qué diseño
muestral usar. La ENIGH, la ENOE y la Intercensal se descargan con el
paquete importinegi; las demás, directamente del sitio del INEGI.

## Usage

``` r
leer_encuesta(
  encuesta,
  edicion,
  tabla,
  trimestre = NULL,
  estado = NULL,
  archivo = NULL,
  codificar = FALSE,
  mensajes = TRUE
)
```

## Arguments

- encuesta:

  Clave de la encuesta: `"enigh"`, `"enoe"`, `"ensu"`, `"endutih"`,
  `"endireh"`, `"envipe"`...
  [`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
  da la lista, con su tema y sus ediciones. `"ensanut"` usa el paquete
  ensanutMX.

- edicion:

  Año de la edición. En la ENVIPE es el año del levantamiento (la ENVIPE
  2026 mide los delitos de 2025).

- tabla:

  Tabla de microdatos; ver
  [`encuestas_disponibles()`](https://miguelmarrios.github.io/encuestasMX/reference/encuestas_disponibles.md).

- trimestre:

  Para la ENOE y la ENSU: 1, 2, 3 o 4.

- estado:

  Para la Intercensal: estados a descargar (por omisión, todo el país,
  unos 730 MB).

- archivo:

  Opcional: ruta a un zip o csv del INEGI que ya tengas. Así no se
  descarga nada.

- codificar:

  Si es `TRUE`, entrega la tabla ya codificada con
  [`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md);
  por omisión entrega los datos crudos, que son los que usan
  [`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
  y
  [`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md).

- mensajes:

  Si es `TRUE`, narra lo que hizo.

## Value

Un data frame con la tabla y el atributo `"encuestasMX"`.

## Examples

``` r
if (FALSE) { # interactive()
hogares <- leer_encuesta("enigh", 2024, "concentrado")
personas <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
}
```
