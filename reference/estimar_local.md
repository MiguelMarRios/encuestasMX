# Estimar por AGEB o por manzana

Lleva una variable de la encuesta a las AGEB urbanas, y a las manzanas
cuando se necesita, apoyándose en el Censo. Dice qué tan confiable es
cada cifra y marca las que no conviene publicar.

## Usage

``` r
estimar_local(
  diseno,
  variable,
  censo,
  respuesta = NULL,
  ageb = NULL,
  puente = NULL,
  covariables = NULL,
  ajustar_a = NULL,
  confianza = 0.9,
  mensajes = TRUE
)
```

## Arguments

- diseno:

  Un diseño de
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md).
  Para el modelo conviene usar todo el país, aunque sólo necesites las
  AGEB de un lugar.

- variable:

  Nombre de la variable. Si es 0/1, lógica o de Sí y No, el resultado es
  un porcentaje.

- censo:

  Tabla de
  [`contextoMX::censo_local()`](https://rdrr.io/pkg/contextoMX/man/censo_local.html)
  con las AGEB o manzanas que quieres estimar.

- respuesta:

  Para una variable de varias respuestas, la que se estima.

- ageb:

  Columna del diseño con la clave de AGEB de 13 caracteres. Con la
  ENSANUT se reconoce sola. `FALSE` obliga a usar el segundo camino.

- puente:

  Lista con nombre: la variable del Censo y cómo se calcula en la
  encuesta, por ejemplo `list(pct_viv_internet = ~ p4_4 == "Sí")`. Con
  la ENSANUT se arma sola.

- covariables:

  Variables de `censo` para el primer camino. Por omisión, todas las que
  la muestra permite.

- ajustar_a:

  Opcional: tabla de
  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
  por estado o municipio (`cve_ent` o `cvegeo`). Las AGEB se corren para
  que su promedio coincida.

- confianza:

  Nivel de los intervalos.

- mensajes:

  Si es `TRUE`, explica el modelo y su acierto.

## Value

Un data frame por AGEB o manzana con `estimacion`, `error_estandar`,
`cv`, `li`, `ls`, `n_muestra`, `origen`, `confiabilidad` (de 0 a 1),
`precision` y `uso` (`"publicable"`, `"con reserva"` o `"no publicar"`).
Los atributos `"acierto"` y `"modelo"` traen el detalle.

## Details

Hay dos caminos y la función escoge el que permite tu encuesta:

- **Con la AGEB de cada entrevista.** En la ENSANUT 2021 a 2024 la clave
  de la UPM urbana es la de la AGEB. Se ajusta un modelo por AGEB con
  las 33 variables de
  [`contextoMX::censo_local()`](https://rdrr.io/pkg/contextoMX/man/censo_local.html)
  y efectos de estado, municipio y AGEB (Fay y Herriot con efectos
  anidados, por REML ajustado). Las AGEB visitadas combinan sus
  entrevistas con el modelo.

- **Sin la AGEB**, como en las encuestas del INEGI. Se usan preguntas
  que están en la encuesta y en el Censo: `puente` dice cuáles. La
  regresión entre hogares se aplica a la composición de cada AGEB.

Para bajar a la manzana siempre hace falta `puente`: las diferencias
entre manzanas de una misma AGEB se calculan con las diferencias entre
hogares de una misma UPM.

El `acierto` es la correlación esperada con el valor verdadero en las
AGEB sin entrevistas. Con AGEB identificada sale de una validación
cruzada; sin ella, de cuánto explica el modelo las diferencias entre
UPM. En ambos casos se descuenta el ruido de entrevistar a pocos
hogares, y se mide dentro de cada estado, que es donde se comparan las
AGEB. Con menos de 0.6 el modelo no distingue bien una AGEB de otra y no
conviene publicarlo.

Las estimaciones de un modelo se parecen entre sí más que los valores
reales: sirven para ubicar dónde es más alto o más bajo, y subestiman la
distancia entre los extremos.

## References

Fay, R. E. y Herriot, R. A. (1979). Estimates of income for small
places. *Journal of the American Statistical Association*, 74, 269-277.
Li, H. y Lahiri, P. (2010). An adjusted maximum likelihood method for
solving small area estimation problems. *Journal of Multivariate
Analysis*, 101, 882-892. Rao, J. N. K. y Molina, I. (2015). *Small Area
Estimation*. Wiley.

## See also

[`contextoMX::mapa_local()`](https://rdrr.io/pkg/contextoMX/man/mapa_local.html)
para dibujarlo y
[`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)
para municipios.

## Examples

``` r
if (FALSE) { # interactive()
h <- ensanutMX::apilar_ensanut(2021:2024)
d <- disenar(h)
iztapalapa <- contextoMX::censo_local("CDMX", "Iztapalapa")
e <- estimar_local(d, "internet", iztapalapa)
contextoMX::mapa_local(e, titulo = "Hogares con internet")
}
```
