# Changelog

## encuestasMX 0.8.3

- Cambia la licencia de MIT a AGPL-3. Para productos cerrados hay
  licencia comercial con el autor, y los nombres y logos no van
  incluidos: ver COMERCIAL.md.

## encuestasMX 0.8.2

- [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
  se detiene si el factor de expansión trae comas de miles o coma
  decimal. Antes esos registros se quitaban como si no tuvieran factor.
  Un factor guardado como `factor` de R ya se lee por su valor: antes se
  usaba el número de nivel.
- [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
  se detiene si hay UPM o estratos vacíos. Antes se juntaban en una UPM
  llamada “NA”.
- [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
  y
  [`comparar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_ediciones.md)
  dicen cuántos casos quedan fuera por falta de dato y qué parte de la
  población son, y avisan si un código de “no sabe” entra como número o
  si un total suma varias ediciones.
- Cuando un grupo tiene una sola UPM, o todos contestaron igual, el
  error queda vacío y la precisión es “sin dato”. Antes salía error cero
  y precisión “alta”.
- El intervalo de una proporción ya no sale de 0 a 100.
- [`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)
  deja `NA` donde falta el estado o el municipio (antes, el texto “NA”),
  y lee bien `ubica_geo` numérica o de nueve dígitos.
- [`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md)
  no separa “01” y 1 en dos categorías cuando un año se leyó como texto
  y otro como número.
- [`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
  revisa que los porcentajes sumen 100;
  [`comparar_composicion()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_composicion.md)
  ya no cuenta en el total a quien no tiene categoría;
  [`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)
  no acepta áreas repetidas.
- Las cifras oficiales de referencia son las mismas que en 0.8.1.

## encuestasMX 0.8.1

- El nombre lleva MX en mayúsculas: ahora es
  [`library(encuestasMX)`](https://github.com/MiguelMarRios/encuestasMX),
  antes [`library(encuestasmx)`](https://rdrr.io/r/base/library.html).
  Las funciones son las mismas.
- El teclado ya escribe
  [`library(hwiseMX)`](https://github.com/MiguelMarRios/hwiseMX), el
  nuevo nombre de aguamx.
- Las sugerencias con Tab ya no fallan en R anterior a 4.4.
- Logo nuevo.

## encuestasMX 0.8.0

- [`estimar_local()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_local.md)
  lleva una variable de la encuesta a las AGEB urbanas y a las manzanas,
  con el Censo 2020 de
  [`contextoMX::censo_local()`](https://rdrr.io/pkg/contextoMX/man/censo_local.html).
  Con la ENSANUT 2021 a 2024 usa la AGEB de cada entrevista; con las
  demás, las preguntas que comparten con el Censo. Da el error, la
  confiabilidad y si conviene publicar cada cifra.

## encuestasMX 0.7.1

- [`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md)
  ya no marca como clave sin cero una columna `cvegeo` que en realidad
  trae el estado (ENDUTIH).

## encuestasMX 0.7.0

- 16 encuestas más, leídas de los datos abiertos del INEGI: ENSU,
  ENDUTIH, ENDIREH, ENADID, ENADIS, ENAPE, ENASIC, ENBIARE, ENCIG,
  ENCUCI, ENIF, ENSAFI, ENTI, ENUT, MOLEC y MOPRADEF. La ENVIPE ahora va
  de 2015 a 2026. Cada tabla trae su diccionario, sus llaves
  (comprobadas: no se repiten) y su diseño muestral.
- [`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
  dice qué encuestas hay, de qué tratan y de qué años.
- [`teclado()`](https://miguelmarrios.github.io/encuestasMX/reference/teclado.md)
  sugiere el código mientras escribes: función, encuesta, año, tabla,
  variable. En RStudio sigue a tu script desde el panel Viewer y escribe
  en él, con un atajo si quieres. También busca por tema.
  [`copiar_teclado()`](https://miguelmarrios.github.io/encuestasMX/reference/teclado.md)
  lo guarda como un archivo que funciona sin R.
- [`activar_sugerencias()`](https://miguelmarrios.github.io/encuestasMX/reference/activar_sugerencias.md)
  pone las encuestas, años, tablas y variables en el menú de Tab de
  JupyterLab y de la consola de R.
- [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
  acepta variables de
  [`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md)
  y da el porcentaje de cada respuesta.
- Indicadores nuevos: inseguridad en la ciudad (ENSU), uso de internet y
  computadora y hogares con internet (ENDUTIH), satisfacción con el agua
  y percepción de corrupción (ENCIG), satisfacción con la vida
  (ENBIARE), actividad física (MOPRADEF) y población (ENADID).
- [`unir_tablas()`](https://miguelmarrios.github.io/encuestasMX/reference/unir_tablas.md)
  reconoce la misma persona cuando su llave se llama distinto en cada
  tabla.
- La lectura detecta si el archivo está en UTF-8 o en Latin-1, y
  comprueba que la descarga del INEGI sea de verdad un zip.

## encuestasMX 0.6.0

- [`ajustar_sem()`](https://miguelmarrios.github.io/encuestasMX/reference/ajustar_sem.md):
  modelos factoriales y de ecuaciones estructurales de lavaan con
  ponderadores, UPM y estratos, también con preguntas ordinales. Corrige
  errores estándar, ji cuadrada, CFI, TLI y RMSEA. Cubre lo que hacía
  lavaan.survey, retirado de CRAN en 2023, y lo extiende a correlaciones
  policóricas.
- [`correlacion_policorica()`](https://miguelmarrios.github.io/encuestasMX/reference/correlacion_policorica.md):
  correlaciones entre preguntas ordinales con su error e intervalo según
  el diseño.

## encuestasMX 0.5.0

- [`codificar()`](https://miguelmarrios.github.io/encuestasMX/reference/codificar.md)
  cambia los códigos por sus respuestas con el diccionario oficial del
  INEGI y deja vacíos los “no sabe” y “no aplica”.
  `leer_encuesta(..., codificar = TRUE)` lo hace al leer. Los datos
  crudos siguen siendo la opción por omisión.
- [`revisar_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_datos.md)
  busca problemas: códigos especiales que entrarían a un promedio,
  respuestas que no están en el diccionario, ceros perdidos en las
  claves, comas decimales, registros repetidos y acentos rotos.
  [`corregir_datos()`](https://miguelmarrios.github.io/encuestasMX/reference/corregir_datos.md)
  deja elegir cuáles arreglar y
  [`ver_correcciones()`](https://miguelmarrios.github.io/encuestasMX/reference/ver_correcciones.md)
  dice qué cambió.
- [`consultar_diccionario()`](https://miguelmarrios.github.io/encuestasMX/reference/consultar_diccionario.md)
  busca variables por palabra.
  [`poner_diccionario()`](https://miguelmarrios.github.io/encuestasMX/reference/poner_diccionario.md)
  agrega el tuyo.
- Diccionarios incluidos: ENIGH 2016 a 2024, ENOE desde 2016 (ediciones
  con archivo de diccionario) y ENVIPE 2024 a 2026.
- Lee la ENSANUT Continua por medio del paquete ensanutMX, y avisa si
  estimas por estado con un solo año.

## encuestasMX 0.4.3

- [`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)
  calcula la varianza de área con más precisión y coincide con `sae` en
  seis cifras. Antes difería hasta 0.1 % en esa varianza.
- Pruebas nuevas contra `sae`, `WeightIt` y `survey`.
- Guía nueva:
  [`vignette("encuestasMX")`](https://miguelmarrios.github.io/encuestasMX/articles/encuestasMX.md).
- `citation("encuestasMX")` ya funciona.

## encuestasMX 0.4.2

- Los estratos se pasan como números a survey: las versiones anteriores
  a 4.4-3 calculaban mal los estratos de texto con una sola UPM y
  llenaban la consola de advertencias.

## encuestasMX 0.4.1

- [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md),
  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
  y
  [`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
  usan mucha menos memoria con encuestas grandes como la Intercensal.
  Los resultados no cambian.

## encuestasMX 0.4.0

- Ponderar muestras no probabilísticas, como los paneles en línea:
  [`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
  (raking con límites a los pesos),
  [`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md),
  [`comparar_composicion()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_composicion.md),
  [`tamano_efectivo()`](https://miguelmarrios.github.io/encuestasMX/reference/tamano_efectivo.md)
  y
  [`disenar_calibrado()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar_calibrado.md).
- [`margenes_mx()`](https://miguelmarrios.github.io/encuestasMX/reference/margenes_mx.md)
  y `margenes_poblacion`: población de 18 años o más por sexo, edad,
  escolaridad y tamaño de localidad, nacional y por estado, con la
  Encuesta Intercensal 2025.
  [`grupos_edad()`](https://miguelmarrios.github.io/encuestasMX/reference/grupos_edad.md)
  arma los grupos.
- Corrección: `pct_afiliacion_salud` contaba como no afiliadas a las
  personas de otras instituciones, y como afiliadas a quienes no estaban
  y a las no especificadas. Ahora reproduce las cifras del INEGI por
  estado.

## encuestasMX 0.3.0

- Ediciones antiguas: ENOE desde 2005 (incluida la ENOEN, de 2020-III a
  2022-IV; el segundo trimestre de 2020 no existe porque se levantó la
  ETOE) y ENIGH tradicional y Nueva construcción de 2008 a 2014
  (`"enigh_tradicional"` y `"enigh_nc"`).
- [`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md)
  renombra solo las variables del diseño que cambiaron de nombre (`fac`
  y `fac_tri`, `est_d` y `est_d_tri`, `factor_hog` y `factor`) y detecta
  las rupturas reales de la ENIGH: tradicional, Nueva construcción y
  Nueva serie no se juntan sin `cruzar_rupturas = TRUE`.
- En la ENOE, sólo las olas que están a cinco trimestres o menos
  comparten conglomerados; las demás se tratan como muestras
  independientes.
- Nuevas pruebas con cifras oficiales: desocupación de la ENOE 2019-IV
  (3.4 %) y de la ENOEN 2021-IV (3.66 %), e ingreso corriente de la
  ENIGH tradicional 2014 (39,719 pesos).

## encuestasMX 0.2.0

- [`unir_tablas()`](https://miguelmarrios.github.io/encuestasMX/reference/unir_tablas.md):
  une tablas de una misma encuesta con las llaves del INEGI (ENIGH,
  ENOE, ENVIPE e Intercensal), se detiene si la unión duplicaría
  registros y avisa de los que no encuentran pareja. El resultado hereda
  el diseño muestral.
- [`revisar_variables()`](https://miguelmarrios.github.io/encuestasMX/reference/revisar_variables.md):
  dice qué variables faltan en alguna ola y cuáles cambiaron de
  categorías.
- [`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md):
  junta ediciones o trimestres, avisa de ítems ausentes o recodificados,
  se detiene ante rupturas de serie y ajusta el diseño (estratos
  separados por edición; en la ENOE, las viviendas que vuelven se tratan
  como el mismo conglomerado).
- [`comparar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_ediciones.md):
  diferencia y cambio porcentual entre dos olas, con intervalo,
  significancia y deflactor opcional. Reproduce el aumento de 10.6 % del
  ingreso corriente de la ENIGH 2022 a 2024 y las marcas de
  significancia del INEGI por estado.
- El registro incluye ahora las tablas sin diseño muestral (ENIGH
  `poblacion`, `hogares` e `ingresos`; ENOE `coe1` y `coe2`; ENVIPE
  `tvivienda`) y las llaves de cada una.

## encuestasMX 0.1.0

- Primera versión:
  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md),
  [`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md),
  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md),
  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md),
  [`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md),
  [`armonizar()`](https://miguelmarrios.github.io/encuestasMX/reference/armonizar.md)
  y
  [`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md).
- ENIGH (2016 a 2024), ENOE (2023 a 2026), ENVIPE (2024 a 2026) y
  Encuesta Intercensal 2025.
- Las pruebas reproducen cifras oficiales del INEGI: ingreso corriente
  de la ENIGH 2024 (nacional, Ciudad de México y Colima), desocupación,
  participación, informalidad y PEA de la ENOE 2025-IV (nacional, Ciudad
  de México y Tabasco), percepción de inseguridad de la ENVIPE 2026 y
  población de Colima en la Intercensal 2025.
