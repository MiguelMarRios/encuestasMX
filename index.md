# encuestasMX

English \|
[Español](https://miguelmarrios.github.io/encuestasMX/README.es.md)

The step after downloading a survey from INEGI, Mexico’s statistics
office.

It reads 21 surveys, from ENIGH and ENOE to ENDIREH, ENSU and ENDUTIH,
with the codebook for almost all of them. The hard part comes after the
download: setting up the sampling design, knowing whether the sample
supports the breakdown you want, reproducing the figure INEGI published
and comparing one survey with another. That is what `encuestasMX` does.

Function names, messages and documentation are in Spanish.

## Installation

``` r

# install.packages("pak")
pak::pak("MiguelMarRios/encuestasMX")
```

## Which surveys it covers

``` r

surveys <- encuestasMX::resumen_encuestas()
knitr::kable(surveys[, c("encuesta", "tema", "ediciones", "tablas")])
```

| encuesta | tema | ediciones | tablas |
|:---|:---|:---|---:|
| enigh | Ingresos y gastos de los hogares | 2016, 2018, 2020, 2022 y 2024 | 5 |
| enigh_nc | Ingresos y gastos de los hogares | 2008, 2010, 2012 y 2014 | 3 |
| enigh_tradicional | Ingresos y gastos de los hogares | 2008, 2010, 2012 y 2014 | 3 |
| enoe | Ocupación y empleo | 2005 a 2026 | 5 |
| envipe | Victimización y percepción de seguridad | 2015 a 2026 | 6 |
| ensanut | Salud y nutrición | 2020, 2021, 2022, 2023, 2024 y 2025 | 2 |
| intercensal | Población y vivienda | 2025 | 2 |
| enadid | Dinámica demográfica: fecundidad, migración, vivienda | 2014, 2018 y 2023 | 7 |
| enadis | Discriminación | 2017 y 2022 | 18 |
| enape | Acceso y permanencia en la educación | 2021 | 2 |
| enasic | Cuidados | 2022 | 6 |
| enbiare | Bienestar autorreportado | 2021 y 2025 | 4 |
| encig | Calidad de servicios públicos, trámites y corrupción | 2015, 2017, 2019, 2021, 2023 y 2025 | 7 |
| encuci | Cultura cívica | 2020 | 5 |
| endireh | Violencia contra las mujeres y relaciones en los hogares | 2016 y 2021 | 32 |
| endutih | Internet, celular y computadora en los hogares | 2018 a 2025 | 5 |
| enif | Inclusión financiera | 2018, 2021 y 2024 | 5 |
| ensafi | Salud financiera | 2023 | 4 |
| ensu | Seguridad pública urbana | 2018 a 2026 | 5 |
| enti | Trabajo infantil | 2019 y 2022 | 8 |
| enut | Uso del tiempo | 2019 y 2024 | 5 |
| molec | Lectura | 2023, 2024 y 2025 | 4 |
| mopradef | Deporte y ejercicio físico | 2023, 2024 y 2025 | 4 |

ENIGH, ENOE and the Intercensal Survey are downloaded with
[importinegi](https://cran.r-project.org/package=importinegi); the rest,
from INEGI’s open data.

## A keyboard that suggests the code

``` r

teclado()
```

In RStudio it opens in the *Viewer* pane and follows your script: as you
type, it suggests the survey, its years, its tables and its variables,
and clicking a suggestion writes it at the cursor. Type “internet”,
“violencia” or “agua” and it tells you which survey, table and column
hold it, with the code ready.

To keep your hands on the keyboard, assign a shortcut to *Aceptar la
sugerencia* in *Tools \> Modify Keyboard Shortcuts*. Outside RStudio it
opens in the browser, and `copiar_teclado("teclado.html")` saves it as a
file that works without R.

In JupyterLab,
[`activar_sugerencias()`](https://miguelmarrios.github.io/encuestasMX/reference/activar_sugerencias.md)
adds the same to the Tab menu.

## How it works

Read the survey; the package knows its sampling design.

``` r

library(encuestasMX)

enoe <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
#> Descargando enoe_2025_trim4_dbf.zip (39.5 MB) ...
#> ✔ Leí ENOE 2025, trimestre 4, tabla sdem: 419,038 registros de personas.
#> ℹ Son los códigos originales. `revisar_datos()` busca errores y `codificar()` pone las
#>   respuestas.
```

Compute the official indicator with INEGI’s definition, its interval and
its precision:

``` r

calcular_indicador(enoe, "tasa_desocupacion")[, c("estimacion", "li", "ls", "cv", "precision")]
#> ✔ Tasa de desocupación (% de la PEA), ENOE 2025, trimestre 4.
#> ℹ Cifra oficial de referencia: ENOE 2025-IV: 2.5 %.
#>   estimacion      li       ls       cv precision
#> 1   2.547717 2.44782 2.647613 2.383807      alta
```

INEGI published 2.5%. By state, the package tells you which figures you
should not publish without a warning:

``` r

td <- calcular_indicador(enoe, "tasa_desocupacion", por = "cve_ent", mensajes = FALSE)
head(td[order(-td$cv), c("nombre_estado", "estimacion", "cv", "precision")], 5)
#>          nombre_estado estimacion       cv precision
#> 17             Morelos   2.151327 19.78098  moderada
#> 12            Guerrero   1.363304 17.51204  moderada
#> 16           Michoacán   1.414096 17.11947  moderada
#> 3  Baja California Sur   2.320560 16.61048  moderada
#> 30            Veracruz   1.946049 15.12688  moderada
```

For any other variable, use
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
and
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md):

``` r

hogares <- leer_encuesta("enigh", 2024, "concentrado", mensajes = FALSE)
#> Descargando enigh2024_ns_concentradohogar_dbf.zip (15.5 MB) ...
d <- disenar(hogares)
#> ✔ ENIGH 2024: 10,569 UPM en 681 estratos, factor factor.
estimar(d, "ing_cor", tipo = "media")
#> ✔ Media de ing_cor, con intervalos al 90 %.
#>   estimacion error_estandar        cv       li       ls n_muestra precision
#> 1   77863.84       605.6238 0.7777986 76867.68 78860.01     91414      alta
```

## Codes, answers and errors

By default you get the data as INEGI publishes it. If you want answers
instead of numbers,
[`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md)
uses the official dictionary and turns “don’t know” into missing values:

``` r

delitos <- leer_encuesta("envipe", 2026, "tper_vic1", mensajes = FALSE)
consultar_diccionario(delitos, "insegur entidad")[, c("variable", "descripcion")]
#> ℹ Nada en el diccionario menciona "insegur entidad".
#> [1] variable    descripcion
#> <0 rows> (or 0-length row.names)
x <- codificar(delitos)
#> ✔ Codifiqué 235 variables con sus respuestas y dejé 5 como cantidades.
#> ℹ 626,143 respuestas “no sabe” o “no especificado” quedaron vacías; las que más: ap5_1_14
#>   (79,003), ap5_1_05 (38,967), ap5_1_11 (37,971) y ap5_1_12 (36,503).
```

[`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md)
flags problems without touching anything, and you choose what to fix:

``` r

revisar_datos(delitos)
delitos <- corregir_datos(delitos)          # asks which ones
delitos <- corregir_datos(delitos, "todo")  # everything with a safe fix
ver_correcciones(delitos)
```

On a coded table,
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
gives the percentage of each answer:

``` r

encig <- leer_encuesta("encig", 2025, "principal", codificar = TRUE, mensajes = FALSE)
estimar(disenar(encig, mensajes = FALSE), "p4_1a", mensajes = FALSE)[, c("respuesta", "estimacion", "li", "ls", "precision")]
#>              respuesta estimacion        li        ls precision
#> 1    Muy satisfecho(a)  11.566955 11.165216 11.968695      alta
#> 2        Satisfecho(a)  40.165503 39.462715 40.868291      alta
#> 3   Algo satisfecho(a)  20.085270 19.563504 20.607035      alta
#> 4 Algo insatisfecho(a)  11.376335 10.957810 11.794860      alta
#> 5      Insatisfecho(a)   9.603593  9.199241 10.007945      alta
#> 6  Muy insatisfecho(a)   7.202344  6.807163  7.597526      alta
```

[`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
and
[`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)
need the original codes: use them before
[`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md).

## Factor analysis and SEM with ordinal items

[`ajustar_sem()`](https://miguelmarrios.github.io/encuestasMX/reference/ajustar_sem.md)
fits lavaan models with weights, PSUs and strata, including Likert and
yes/no items (polychoric correlations, WLSMV). It corrects standard
errors and fit indices:

``` r

d <- disenar(ensanutMX::apilar_ensanut(2021:2024))
items <- grep("^hwise_", names(d$variables), value = TRUE)
m <- ajustar_sem(d, paste("inseguridad =~", paste(items, collapse = " + ")), ordinales = TRUE)

summary(m, standardized = TRUE)
lavaan::fitMeasures(m, c("cfi.scaled", "tli.scaled", "rmsea.scaled", "srmr"))
correlacion_policorica(d, items[1:4])
```

Tested on 600 simulated surveys of 1,200 cases in 20 strata:

|  | 95% interval covers the true value | Chi-square rejects a correct model (should be 5%) |
|----|----|----|
| No design | 83.4% | 24.2% |
| Weights only | 83.9% | 26.7% |
| [`ajustar_sem()`](https://miguelmarrios.github.io/encuestasMX/reference/ajustar_sem.md) | 94.5% | 4.7% |

## Joining tables and pooling editions

Join people to households with the right keys, without duplicating
anyone:

``` r

personas <- leer_encuesta("enigh", 2024, "poblacion")
hogares  <- leer_encuesta("enigh", 2024, "concentrado")
x <- unir_tablas(personas, hogares)   # hereda el diseño de concentrado
```

Pool editions. Before doing so, the package checks every variable and
warns you if it is missing in a wave, if its categories changed or if
you are crossing a break in the series (for example, the traditional
2014 ENIGH and the New Series of 2016). Design variables that changed
names, such as `fac` and `fac_tri` in ENOE, are matched automatically:

``` r

h22 <- leer_encuesta("enigh", 2022, "concentrado", mensajes = FALSE)
#> Descargando enigh2022_ns_concentradohogar_dbf.zip (14.5 MB) ...
h24 <- leer_encuesta("enigh", 2024, "concentrado", mensajes = FALSE)
#> Descargando enigh2024_ns_concentradohogar_dbf.zip (15.5 MB) ...
x <- apilar_ediciones(h22, h24)
#> ✔ Junté 2 olas (2022 y 2024): 181,516 registros.
#> ! 6 variables no están en todas las olas y quedaron con NA donde faltan: atenc_ambu,
#>   hospital, medicinas, ambul_serv, aten_hosp y medic_prod.
#> ! 1 variable cambia de categorías entre olas: smg.
#> ℹ Revisa el cuestionario de cada edición antes de compararlas. Detalle en `attr(x,
#>   "revision")`.
```

And compare them, with the significance test INEGI marks in its tables:

``` r

x$cve_ent <- substr(sprintf("%05s", x$ubica_geo), 1, 2)
deflactor <- 70391 / 63695.46   # pesos de 2022 a pesos de 2024, implícito en las cifras del INEGI
cambio <- comparar_ediciones(x, "ing_cor", por = "cve_ent", deflactor = deflactor, mensajes = FALSE)
cambio[cambio$cve_ent %in% c("01", "07", "09"), c("cve_ent", "est_2022", "est_2024", "cambio_pct", "significativa")]
#>   cve_ent est_2022  est_2024 cambio_pct significativa
#> 1      01 86517.35  89819.46   3.816697         FALSE
#> 7      07 44033.24  41083.77  -6.698275          TRUE
#> 9      09 98698.39 110684.85  12.144537          TRUE
```

Aguascalientes (3.8%) is not significant; Chiapas (−6.7%) and Mexico
City (12.1%) are, just as in INEGI’s tables.

## Weighting an online panel

People who answer an online survey were not drawn at random: they tend
to be younger, more urban and more educated. This simulated panel of
1,200 people is biased that way:

``` r

set.seed(2025)
panel <- data.frame(
  sexo = sample(c("Mujer", "Hombre"), 1200, TRUE, c(.58, .42)),
  edad = grupos_edad(sample(c(24, 37, 52, 68), 1200, TRUE, c(.42, .34, .17, .07))),
  escolaridad = sample(c("Básica o menos", "Media superior", "Superior"), 1200, TRUE, c(.12, .33, .55))
)
objetivo <- margenes_mx(variables = c("sexo", "edad", "escolaridad"))
x <- calibrar(panel, objetivo, limites = c(0.2, 5))
#> ✔ Calibré 1,200 casos a 3 variables (sexo, edad y escolaridad); los pesos suman
#>   95,677,290.
#> ℹ Tamaño de muestra efectivo: 428 de 1,200 (efecto de diseño 2.80). Peso máximo: 5 veces
#>   el promedio.
#> ℹ Recorté 37 pesos extremos a los límites indicados.
#> ℹ La mayor corrección fue en escolaridad = Básica o menos: 11.7 % en la muestra contra
#>   49.4 % en la población.
```

[`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
adjusts the weights until all three variables match the population, and
reports how much precision that cost. The targets come from the 2025
Intercensal Survey, for the country or for the states you choose.

``` r

comparar_composicion(x, objetivo, peso = "peso")
#>      variable      categoria pct_muestra pct_ponderado pct_objetivo diferencia
#> 1        sexo          Mujer       58.08         52.84        52.84          0
#> 2        sexo         Hombre       41.92         47.16        47.16          0
#> 3        edad        18 a 29       41.17         25.54        25.54          0
#> 4        edad        30 a 44       35.83         29.92        29.92          0
#> 5        edad        45 a 59       15.83         24.49        24.49          0
#> 6        edad       60 y más        7.17         20.05        20.05          0
#> 7 escolaridad Básica o menos       11.67         49.40        49.40          0
#> 8 escolaridad Media superior       30.83         25.67        25.67          0
#> 9 escolaridad       Superior       57.50         24.93        24.93          0
```

If you have a probability survey with the same questions,
[`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md)
uses it as a reference and also corrects combinations of variables.

Weighting only corrects what the variables you use can explain. If panel
members think differently for some other reason, the bias remains, and
the margins of error assume it does not.

## Why you can trust it

The package tests reproduce figures published by INEGI from the real
microdata. If the package does not return the official number, the test
fails.

| Survey | Official figure | The package |
|----|----|----|
| ENIGH 2024 | Quarterly current income per household: 77,864 pesos (Mexico City 110,685; Colima 86,241) | same |
| ENOE 2025-IV | Unemployment 2.5%, participation 59.3%, informality 55.0%, labor force 61.3 million | same |
| ENVIPE 2026 | Feel unsafe in their state: 74.0% | same |
| 2025 Intercensal | Colima, population in private dwellings: 758,987 | same |
| 2025 Intercensal | Health coverage: Mexico City 80.1%, Nuevo León 89.1%, Oaxaca 54.9% | same |
| ENOE 2019-IV and ENOEN 2021-IV | Unemployment 3.4% and 3.66% | same |
| Traditional ENIGH 2014 | Quarterly current income per household: 39,719 pesos | same |
| ENIGH 2022 to 2024 | Current income +10.6% in real terms; Mexico City +12.1%; not significant in Aguascalientes and Chihuahua; Chiapas −6.7% | same |
| ENVIPE 2015 to 2019 and 2021 to 2023 | Feels unsafe in their state: 73.2, 72.4, 74.3, 79.4, 78.9, 75.6, 75.9 and 74.6% | same |
| ENSU, 2025-Q2 and Q4, 2026-Q2 and Q3 | Unsafe to live in their city: 63.2, 63.8, 59.8 and 58.1% | same |
| ENDUTIH 2024 and 2025 | Used the internet: 83.1 and 86.1%; computer in 2025: 38.1% | same |
| ENCIG 2025 | Satisfied with drinking water: 51.4% | same |
| ENBIARE 2021 | Life satisfaction: 8.45 | same |
| MOPRADEF 2023 and 2024 | Exercises in their free time: 39.8 and 41.1% | same |
| ENADID 2023 | Population: 129.5 million | same |

For other surveys and editions,
[`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
tells you that their official figure has not been verified yet.

They run with `Sys.setenv(ENCUESTASMX_VALIDAR = "true")` because they
download about 1 GB.

## What else it does

- **[`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)**
  adds `cve_ent`, `cvegeo`, `mujer`, `edad` and `tamano_localidad` with
  the same names and categories in every survey.
- **[`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)**
  improves municipal estimates with a Fay-Herriot model. If the
  covariates come from
  [contextoMX](https://github.com/MiguelMarRios/contextoMX), it joins
  them for you.
- **[`estimar_local()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_local.md)**
  goes down to urban census tracts (AGEB) and blocks with 2020 Census
  data. It reports the error and the reliability of each figure and
  flags the ones not worth publishing.
- **[`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)**
  is for microdata you read yourself.

## Limitations

- **Precision follows INEGI**: high with a coefficient of variation
  under 15%, moderate between 15 and 30%, low above 30%. Intervals at
  90%.
- **Filter with `disenar(filtro = ...)`**, not by deleting rows first:
  deleting them underestimates the errors.
- **ENVIPE 2020 does not match**: it gives 77.1% and INEGI published
  78.6%, noting that its figure for that year refers only to March.
- **Neither do ENBIARE 2025 and MOPRADEF 2025**: life satisfaction gives
  8.60 and INEGI published 8.62; MOPRADEF changed its definition.
- **ENAPE 2021 and MOLEC 2023 and 2024 have no sampling design**: INEGI
  did not publish it.
- **ENVIPE crime prevalence is not included yet**: its official
  calculation combines the victimization module with rules I still
  cannot reproduce exactly. Perceived insecurity is included.

## Sources

INEGI: microdata, codebooks and catalogues of the surveys in the table
above. Downloads through importinegi (César Rentería). Codes from
[territorioMX](https://github.com/MiguelMarRios/territorioMX).

Package written with help from Claude, an AI model by Anthropic; the
author reviewed the code and the results.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the
  [AGPL-3](https://miguelmarrios.github.io/encuestasMX/LICENSE.md): keep
  the author’s credit, and if you distribute a tool built on this code,
  or offer it online, publish its source code under the same licence.
- **Closed products:** if you do not want to publish your code, write to
  <p42538@correo.uia.mx> for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them
  for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them
  too.

If you use it in an article, report, map, class or news story, cite it
as:

> Martínez Ríos, M. Á. (2026). *encuestasMX: Descarga, codifica y estima
> con las encuestas del INEGI y su diseño muestral* (version 0.8.3).
> <https://github.com/MiguelMarRios/encuestasMX>

Cite the institution that produced the data too.
