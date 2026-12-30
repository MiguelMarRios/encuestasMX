# encuestasMX

[English](https://miguelmarrios.github.io/encuestasMX/README.md) \|
Español

[![R-CMD-check](https://github.com/MiguelMarRios/encuestasMX/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MiguelMarRios/encuestasMX/actions/workflows/R-CMD-check.yaml)

El paso que sigue a descargar una encuesta del INEGI.

Lee 21 encuestas, de la ENIGH y la ENOE a la ENDIREH, la ENSU y la
ENDUTIH, con el diccionario de casi todas. Lo difícil viene después de
bajarlas: armar el diseño muestral, saber si la muestra aguanta el cruce
que quieres, reproducir la cifra que publicó el INEGI y comparar una
encuesta con otra. `encuestasMX` se ocupa de eso.

## Instalación

``` r

# install.packages("pak")
pak::pak("MiguelMarRios/encuestasMX")
```

## Qué encuestas trae

``` r

resumen <- encuestasMX::resumen_encuestas()
knitr::kable(resumen[, c("encuesta", "tema", "ediciones", "tablas")])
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

La ENIGH, la ENOE y la Intercensal se bajan con
[importinegi](https://cran.r-project.org/package=importinegi); las
demás, de los datos abiertos del INEGI.

## Un teclado que sugiere el código

``` r

teclado()
```

En RStudio se abre en el panel *Viewer* y sigue a tu script: mientras
escribes, sugiere la encuesta, sus años, sus tablas y sus variables, y
al tocar una sugerencia la escribe donde está el cursor. Escribe
“internet”, “violencia” o “agua” y te dice en qué encuesta, tabla y
columna está, con el código armado.

Para no soltar el teclado, asigna un atajo a *Aceptar la sugerencia* en
*Tools \> Modify Keyboard Shortcuts*. Fuera de RStudio se abre en el
navegador, y `copiar_teclado("teclado.html")` lo guarda como un archivo
que funciona sin R.

En JupyterLab,
[`activar_sugerencias()`](https://miguelmarrios.github.io/encuestasMX/reference/activar_sugerencias.md)
pone lo mismo en el menú de Tab.

## Así funciona

Lee la encuesta; el paquete sabe qué diseño muestral le corresponde.

``` r

library(encuestasMX)

enoe <- leer_encuesta("enoe", 2025, "sdem", trimestre = 4)
#> Descargando enoe_2025_trim4_dbf.zip (39.5 MB) ...
#> ✔ Leí ENOE 2025, trimestre 4, tabla sdem: 419,038 registros de personas.
#> ℹ Son los códigos originales. `revisar_datos()` busca errores y `codificar()` pone las
#>   respuestas.
```

Calcula el indicador oficial con la definición del INEGI, con su
intervalo y su precisión:

``` r

calcular_indicador(enoe, "tasa_desocupacion")[, c("estimacion", "li", "ls", "cv", "precision")]
#> ✔ Tasa de desocupación (% de la PEA), ENOE 2025, trimestre 4.
#> ℹ Cifra oficial de referencia: ENOE 2025-IV: 2.5 %.
#>   estimacion      li       ls       cv precision
#> 1   2.547717 2.44782 2.647613 2.383807      alta
```

El INEGI publicó 2.5 %. Por estado, el paquete te dice cuáles cifras no
deberías publicar sin advertencia:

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

Para cualquier otra variable,
[`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
y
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

## Códigos, respuestas y errores

Por omisión recibes los datos como los publica el INEGI. Si quieres las
respuestas en lugar de los números,
[`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md)
usa el diccionario oficial y deja vacíos los “no sabe”:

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
señala los problemas sin tocar nada, y tú eliges qué corregir:

``` r

revisar_datos(delitos)
delitos <- corregir_datos(delitos)          # pregunta cuáles
delitos <- corregir_datos(delitos, "todo")  # todos los que tienen arreglo seguro
ver_correcciones(delitos)
```

Con la tabla codificada,
[`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
da el porcentaje de cada respuesta:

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
y
[`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)
necesitan los códigos originales: úsalos antes de codificar.

## Análisis factorial y SEM con preguntas ordinales

[`ajustar_sem()`](https://miguelmarrios.github.io/encuestasMX/reference/ajustar_sem.md)
ajusta modelos de lavaan con ponderadores, UPM y estratos, también con
escalas Likert o de sí y no (correlaciones policóricas, WLSMV). Corrige
los errores estándar y los índices de ajuste:

``` r

d <- disenar(ensanutMX::apilar_ensanut(2021:2024))
items <- grep("^hwise_", names(d$variables), value = TRUE)
m <- ajustar_sem(d, paste("inseguridad =~", paste(items, collapse = " + ")), ordinales = TRUE)

summary(m, standardized = TRUE)
lavaan::fitMeasures(m, c("cfi.scaled", "tli.scaled", "rmsea.scaled", "srmr"))
correlacion_policorica(d, items[1:4])
```

Probado con 600 encuestas simuladas, de 1,200 casos en 20 estratos:

|  | El intervalo del 95 % acierta | La ji cuadrada rechaza un modelo correcto (debe ser 5 %) |
|----|----|----|
| Sin diseño | 83.4 % | 24.2 % |
| Sólo ponderador | 83.9 % | 26.7 % |
| [`ajustar_sem()`](https://miguelmarrios.github.io/encuestasMX/reference/ajustar_sem.md) | 94.5 % | 4.7 % |

## Unir tablas y juntar ediciones

Une personas con hogares con las llaves correctas, sin duplicar a nadie:

``` r

personas <- leer_encuesta("enigh", 2024, "poblacion")
hogares  <- leer_encuesta("enigh", 2024, "concentrado")
x <- unir_tablas(personas, hogares)   # hereda el diseño de concentrado
```

Junta ediciones. Antes de hacerlo, el paquete revisa cada variable y
avisa si falta en alguna ola, si cambió de categorías o si cruzas una
ruptura de serie (por ejemplo, la ENIGH tradicional de 2014 con la Nueva
serie de 2016). Las variables del diseño que cambiaron de nombre, como
`fac` y `fac_tri` en la ENOE, se unen solas:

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

Y compara, con la prueba de significancia que el INEGI marca en sus
tablas:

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

Aguascalientes (3.8 %) no es significativo; Chiapas (−6.7 %) y la Ciudad
de México (12.1 %) sí, igual que en las tablas del INEGI.

## Ponderar un panel en línea

Quien contesta una encuesta en línea no salió de un sorteo: suele ser
más joven, más urbano y con más estudios. Este panel simulado de 1,200
personas viene así de sesgado:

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
ajusta los pesos hasta que las tres variables cuadran con la población,
y avisa cuánta precisión costó. Los objetivos salen de la Encuesta
Intercensal 2025, para el país o para los estados que pidas.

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

Si tienes una encuesta probabilística con las mismas preguntas,
[`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md)
la usa como referencia y corrige también combinaciones de variables.

Ponderar corrige sólo lo que se explica por las variables que usas. Si
quienes entran al panel opinan distinto por otra razón, el sesgo sigue
ahí; y los márgenes de error suponen que no es así.

## Lo que lo hace confiable

Las pruebas del paquete reproducen cifras publicadas por el INEGI con
los microdatos reales. Si el paquete no da el número oficial, la prueba
falla.

| Encuesta | Cifra oficial | El paquete |
|----|----|----|
| ENIGH 2024 | Ingreso corriente trimestral por hogar: 77,864 pesos (CDMX 110,685; Colima 86,241) | igual |
| ENOE 2025-IV | Desocupación 2.5 %, participación 59.3 %, informalidad 55.0 %, PEA 61.3 millones | igual |
| ENVIPE 2026 | Se siente insegura en su entidad: 74.0 % | igual |
| Intercensal 2025 | Colima, población en viviendas particulares: 758,987 | igual |
| Intercensal 2025 | Afiliación a servicios de salud: Ciudad de México 80.1 %, Nuevo León 89.1 %, Oaxaca 54.9 % | igual |
| ENOE 2019-IV y ENOEN 2021-IV | Desocupación 3.4 % y 3.66 % | igual |
| ENIGH tradicional 2014 | Ingreso corriente trimestral por hogar: 39,719 pesos | igual |
| ENIGH 2022 a 2024 | Ingreso corriente +10.6 % real; CDMX +12.1 %; no significativo en Aguascalientes y Chihuahua; Chiapas −6.7 % | igual |
| ENVIPE 2015 a 2019 y 2021 a 2023 | Se siente insegura en su entidad: 73.2, 72.4, 74.3, 79.4, 78.9, 75.6, 75.9 y 74.6 % | igual |
| ENSU, 2025-II y IV, 2026-II y III | Inseguro vivir en su ciudad: 63.2, 63.8, 59.8 y 58.1 % | igual |
| ENDUTIH 2024 y 2025 | Usó internet: 83.1 y 86.1 %; computadora en 2025: 38.1 % | igual |
| ENCIG 2025 | Satisfecha con el agua potable: 51.4 % | igual |
| ENBIARE 2021 | Satisfacción con la vida: 8.45 | igual |
| MOPRADEF 2023 y 2024 | Hace ejercicio en su tiempo libre: 39.8 y 41.1 % | igual |
| ENADID 2023 | Población: 129.5 millones | igual |

En las demás encuestas y ediciones,
[`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
avisa que su cifra oficial todavía no está verificada.

Corren con `Sys.setenv(ENCUESTASMX_VALIDAR = "true")` porque descargan
cerca de 1 GB.

## Qué más hace

- **[`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)**
  agrega `cve_ent`, `cvegeo`, `mujer`, `edad` y `tamano_localidad` con
  los mismos nombres y categorías en todas las encuestas.
- **[`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)**
  mejora estimaciones municipales con un modelo de Fay-Herriot. Si las
  covariables son de
  [contextoMX](https://github.com/MiguelMarRios/contextoMX), las une
  solo.
- **[`estimar_local()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_local.md)**
  baja a la AGEB urbana y a la manzana con el Censo 2020. Da el error y
  la confiabilidad de cada cifra y marca las que no conviene publicar.
- **[`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)**
  sirve si leíste los microdatos por tu cuenta.

## Cuidados

- **La precisión sigue al INEGI**: alta con coeficiente de variación
  menor a 15 %, moderada entre 15 y 30 %, baja arriba de 30 %.
  Intervalos al 90 %.
- **Filtra con `disenar(filtro = ...)`**, no borrando filas antes:
  borrar subestima los errores.
- **La ENVIPE 2020 no coincide**: da 77.1 % y el INEGI publicó 78.6 %, y
  aclara que ese año su dato se refiere sólo a marzo.
- **La ENBIARE 2025 y el MOPRADEF 2025 tampoco**: la satisfacción con la
  vida da 8.60 y el INEGI publicó 8.62; el MOPRADEF cambió de
  definición.
- **La ENAPE 2021 y el MOLEC 2023 y 2024 no traen diseño muestral**: el
  INEGI no lo publicó.
- **La prevalencia delictiva de la ENVIPE todavía no está**: su cálculo
  oficial combina el módulo de victimización con reglas que aún no
  reproduzco con exactitud. La percepción de inseguridad sí.

## Fuentes

INEGI: microdatos, diccionarios y catálogos de las encuestas de la tabla
de arriba. Descarga con importinegi (César Rentería). Claves con
[territorioMX](https://github.com/MiguelMarRios/territorioMX).

Paquete escrito con ayuda de Claude, un modelo de IA de Anthropic; el
autor revisó el código y los resultados.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado,
  con la licencia
  [AGPL-3](https://miguelmarrios.github.io/encuestasMX/LICENSE.md):
  conserva el crédito del autor y, si distribuyes una herramienta hecha
  con este código o la ofreces por internet, publica su código con la
  misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a
  <p42538@correo.uia.mx> para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los
  uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales
  crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *encuestasMX: Descarga, codifica y estima
> con las encuestas del INEGI y su diseño muestral* (versión 0.8.3).
> <https://github.com/MiguelMarRios/encuestasMX>

Cita también a la institución que produjo los datos.
