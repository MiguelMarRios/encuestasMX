# encuestasMX 0.8.3

* Cambia la licencia de MIT a AGPL-3. Para productos cerrados hay licencia comercial con el autor, y los nombres y logos no van incluidos: ver COMERCIAL.md.

# encuestasMX 0.8.2

* `disenar()` se detiene si el factor de expansión trae comas de miles o coma decimal. Antes esos registros se quitaban como si no tuvieran factor. Un factor guardado como `factor` de R ya se lee por su valor: antes se usaba el número de nivel.
* `disenar()` se detiene si hay UPM o estratos vacíos. Antes se juntaban en una UPM llamada "NA".
* `estimar()` y `comparar_ediciones()` dicen cuántos casos quedan fuera por falta de dato y qué parte de la población son, y avisan si un código de "no sabe" entra como número o si un total suma varias ediciones.
* Cuando un grupo tiene una sola UPM, o todos contestaron igual, el error queda vacío y la precisión es "sin dato". Antes salía error cero y precisión "alta".
* El intervalo de una proporción ya no sale de 0 a 100.
* `armonizar()` deja `NA` donde falta el estado o el municipio (antes, el texto "NA"), y lee bien `ubica_geo` numérica o de nueve dígitos.
* `apilar_ediciones()` no separa "01" y 1 en dos categorías cuando un año se leyó como texto y otro como número.
* `calibrar()` revisa que los porcentajes sumen 100; `comparar_composicion()` ya no cuenta en el total a quien no tiene categoría; `estimar_areas()` no acepta áreas repetidas.
* Las cifras oficiales de referencia son las mismas que en 0.8.1.

# encuestasMX 0.8.1

* El nombre lleva MX en mayúsculas: ahora es `library(encuestasMX)`, antes `library(encuestasmx)`. Las funciones son las mismas.
* El teclado ya escribe `library(hwiseMX)`, el nuevo nombre de aguamx.
* Las sugerencias con Tab ya no fallan en R anterior a 4.4.
* Logo nuevo.

# encuestasMX 0.8.0

* `estimar_local()` lleva una variable de la encuesta a las AGEB urbanas y a las manzanas, con el Censo 2020 de `contextoMX::censo_local()`. Con la ENSANUT 2021 a 2024 usa la AGEB de cada entrevista; con las demás, las preguntas que comparten con el Censo. Da el error, la confiabilidad y si conviene publicar cada cifra.

# encuestasMX 0.7.1

* `revisar_datos()` ya no marca como clave sin cero una columna `cvegeo` que en realidad trae el estado (ENDUTIH).

# encuestasMX 0.7.0

* 16 encuestas más, leídas de los datos abiertos del INEGI: ENSU, ENDUTIH, ENDIREH, ENADID, ENADIS, ENAPE, ENASIC, ENBIARE, ENCIG, ENCUCI, ENIF, ENSAFI, ENTI, ENUT, MOLEC y MOPRADEF. La ENVIPE ahora va de 2015 a 2026. Cada tabla trae su diccionario, sus llaves (comprobadas: no se repiten) y su diseño muestral.
* `resumen_encuestas()` dice qué encuestas hay, de qué tratan y de qué años.
* `teclado()` sugiere el código mientras escribes: función, encuesta, año, tabla, variable. En RStudio sigue a tu script desde el panel Viewer y escribe en él, con un atajo si quieres. También busca por tema. `copiar_teclado()` lo guarda como un archivo que funciona sin R.
* `activar_sugerencias()` pone las encuestas, años, tablas y variables en el menú de Tab de JupyterLab y de la consola de R.
* `estimar()` acepta variables de `codificar()` y da el porcentaje de cada respuesta.
* Indicadores nuevos: inseguridad en la ciudad (ENSU), uso de internet y computadora y hogares con internet (ENDUTIH), satisfacción con el agua y percepción de corrupción (ENCIG), satisfacción con la vida (ENBIARE), actividad física (MOPRADEF) y población (ENADID).
* `unir_tablas()` reconoce la misma persona cuando su llave se llama distinto en cada tabla.
* La lectura detecta si el archivo está en UTF-8 o en Latin-1, y comprueba que la descarga del INEGI sea de verdad un zip.

# encuestasMX 0.6.0

* `ajustar_sem()`: modelos factoriales y de ecuaciones estructurales de lavaan con ponderadores, UPM y estratos, también con preguntas ordinales. Corrige errores estándar, ji cuadrada, CFI, TLI y RMSEA. Cubre lo que hacía lavaan.survey, retirado de CRAN en 2023, y lo extiende a correlaciones policóricas.
* `correlacion_policorica()`: correlaciones entre preguntas ordinales con su error e intervalo según el diseño.

# encuestasMX 0.5.0

* `codificar()` cambia los códigos por sus respuestas con el diccionario oficial del INEGI y deja vacíos los "no sabe" y "no aplica". `leer_encuesta(..., codificar = TRUE)` lo hace al leer. Los datos crudos siguen siendo la opción por omisión.
* `revisar_datos()` busca problemas: códigos especiales que entrarían a un promedio, respuestas que no están en el diccionario, ceros perdidos en las claves, comas decimales, registros repetidos y acentos rotos. `corregir_datos()` deja elegir cuáles arreglar y `ver_correcciones()` dice qué cambió.
* `consultar_diccionario()` busca variables por palabra. `poner_diccionario()` agrega el tuyo.
* Diccionarios incluidos: ENIGH 2016 a 2024, ENOE desde 2016 (ediciones con archivo de diccionario) y ENVIPE 2024 a 2026.
* Lee la ENSANUT Continua por medio del paquete ensanutMX, y avisa si estimas por estado con un solo año.

# encuestasMX 0.4.3

* `estimar_areas()` calcula la varianza de área con más precisión y coincide con `sae` en seis cifras. Antes difería hasta 0.1 % en esa varianza.
* Pruebas nuevas contra `sae`, `WeightIt` y `survey`.
* Guía nueva: `vignette("encuestasMX")`.
* `citation("encuestasMX")` ya funciona.

# encuestasMX 0.4.2

* Los estratos se pasan como números a survey: las versiones anteriores a 4.4-3 calculaban mal los estratos de texto con una sola UPM y llenaban la consola de advertencias.

# encuestasMX 0.4.1

* `disenar()`, `estimar()` y `calcular_indicador()` usan mucha menos memoria con encuestas grandes como la Intercensal. Los resultados no cambian.

# encuestasMX 0.4.0

* Ponderar muestras no probabilísticas, como los paneles en línea: `calibrar()` (raking con límites a los pesos), `ponderar_propension()`, `comparar_composicion()`, `tamano_efectivo()` y `disenar_calibrado()`.
* `margenes_mx()` y `margenes_poblacion`: población de 18 años o más por sexo, edad, escolaridad y tamaño de localidad, nacional y por estado, con la Encuesta Intercensal 2025. `grupos_edad()` arma los grupos.
* Corrección: `pct_afiliacion_salud` contaba como no afiliadas a las personas de otras instituciones, y como afiliadas a quienes no estaban y a las no especificadas. Ahora reproduce las cifras del INEGI por estado.

# encuestasMX 0.3.0

* Ediciones antiguas: ENOE desde 2005 (incluida la ENOEN, de 2020-III a 2022-IV; el segundo trimestre de 2020 no existe porque se levantó la ETOE) y ENIGH tradicional y Nueva construcción de 2008 a 2014 (`"enigh_tradicional"` y `"enigh_nc"`).
* `apilar_ediciones()` renombra solo las variables del diseño que cambiaron de nombre (`fac` y `fac_tri`, `est_d` y `est_d_tri`, `factor_hog` y `factor`) y detecta las rupturas reales de la ENIGH: tradicional, Nueva construcción y Nueva serie no se juntan sin `cruzar_rupturas = TRUE`.
* En la ENOE, sólo las olas que están a cinco trimestres o menos comparten conglomerados; las demás se tratan como muestras independientes.
* Nuevas pruebas con cifras oficiales: desocupación de la ENOE 2019-IV (3.4 %) y de la ENOEN 2021-IV (3.66 %), e ingreso corriente de la ENIGH tradicional 2014 (39,719 pesos).

# encuestasMX 0.2.0

* `unir_tablas()`: une tablas de una misma encuesta con las llaves del INEGI (ENIGH, ENOE, ENVIPE e Intercensal), se detiene si la unión duplicaría registros y avisa de los que no encuentran pareja. El resultado hereda el diseño muestral.
* `revisar_variables()`: dice qué variables faltan en alguna ola y cuáles cambiaron de categorías.
* `apilar_ediciones()`: junta ediciones o trimestres, avisa de ítems ausentes o recodificados, se detiene ante rupturas de serie y ajusta el diseño (estratos separados por edición; en la ENOE, las viviendas que vuelven se tratan como el mismo conglomerado).
* `comparar_ediciones()`: diferencia y cambio porcentual entre dos olas, con intervalo, significancia y deflactor opcional. Reproduce el aumento de 10.6 % del ingreso corriente de la ENIGH 2022 a 2024 y las marcas de significancia del INEGI por estado.
* El registro incluye ahora las tablas sin diseño muestral (ENIGH `poblacion`, `hogares` e `ingresos`; ENOE `coe1` y `coe2`; ENVIPE `tvivienda`) y las llaves de cada una.

# encuestasMX 0.1.0

* Primera versión: `leer_encuesta()`, `marcar_encuesta()`, `disenar()`, `estimar()`, `calcular_indicador()`, `armonizar()` y `estimar_areas()`.
* ENIGH (2016 a 2024), ENOE (2023 a 2026), ENVIPE (2024 a 2026) y Encuesta Intercensal 2025.
* Las pruebas reproducen cifras oficiales del INEGI: ingreso corriente de la ENIGH 2024 (nacional, Ciudad de México y Colima), desocupación, participación, informalidad y PEA de la ENOE 2025-IV (nacional, Ciudad de México y Tabasco), percepción de inseguridad de la ENVIPE 2026 y población de Colima en la Intercensal 2025.
