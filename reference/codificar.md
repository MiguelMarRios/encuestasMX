# Codificar una encuesta: de números a respuestas

Cambia los códigos por las respuestas del cuestionario (`2` pasa a
"Mujer"), pone como vacío lo que no es una respuesta ("no sabe", "no
aplica") y le pega a cada columna su descripción, que RStudio muestra al
abrir la tabla. Avisa cuántas respuestas quedaron vacías y conserva,
señalados, los códigos que no están en el diccionario.

## Usage

``` r
codificar(
  datos,
  variables = NULL,
  no_respuesta = c("vacio", "conservar"),
  mensajes = TRUE
)
```

## Arguments

- datos:

  Tabla con diccionario; ver
  [`consultar_diccionario()`](https://miguelmarrios.github.io/encuestasMX/reference/consultar_diccionario.md).

- variables:

  Opcional: columnas a codificar. Por omisión, todas.

- no_respuesta:

  `"vacio"` (por omisión) deja como `NA` "no sabe" y "no aplica";
  `"conservar"` los deja como una respuesta más.

- mensajes:

  Si es `TRUE`, resume lo que hizo.

## Value

`datos`, con factores donde había códigos y números donde hay
cantidades. El atributo `"codificacion"` guarda el detalle por variable:
cuántos "no sabe", "no aplica" y códigos desconocidos había.

## Details

En las cantidades conserva el 0 aunque el diccionario lo llame "No
aplica": en `anios_esc` de la ENOE ahí está también quien no tiene
escolaridad.

Algunas encuestas (MOLEC, MOPRADEF, ENTI) marcan con un 0 que no está en
su diccionario a quien no le tocó la pregunta: se toma como "no aplica"
y se avisa en cuáles variables.

No toca las llaves, el diseño muestral ni las claves geográficas, así
que la tabla sigue sirviendo para
[`unir_tablas()`](https://miguelmarrios.github.io/encuestasMX/reference/unir_tablas.md),
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
y
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md).
[`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)
y
[`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
necesitan los códigos originales: úsalos antes de codificar.

## Examples

``` r
x <- data.frame(folioviv = c("1", "2", "3"), foliohog = "1", sexo_jefe = c(1, 2, 2),
                educa_jefe = c("06", "10", "04"), edad_jefe = c(40, 35, 71),
                upm = 1:3, est_dis = 1, factor = 100)
x <- marcar_encuesta(x, "enigh", 2024, "concentrado")
codificar(x)[, c("sexo_jefe", "educa_jefe", "edad_jefe")]
#> ✔ Codifiqué 2 variables con sus respuestas.
#>   sexo_jefe           educa_jefe edad_jefe
#> 1    Hombre  Secundaria completa        40
#> 2     Mujer Profesional completa        35
#> 3     Mujer    Primaria completa        71
```
