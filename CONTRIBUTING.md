# Cómo contribuir

Si una estimación no coincide con la que publica el INEGI, abre un
[issue](https://github.com/MiguelMarRios/encuestasMX/issues) con la
encuesta, la edición, el código que corriste y la liga a la cifra
oficial.

Para proponer cambios en el código:

1.  Haz un fork y una rama nueva.
2.  Agrega una prueba en `tests/testthat/` que falle sin tu cambio. Si
    es un cálculo, compáralo con una cifra oficial o con un paquete de
    referencia (`survey`, `sae`, `WeightIt`).
3.  Corre `devtools::check()`. Con
    `Sys.setenv(ENCUESTASMX_VALIDAR = "true")` corren también las
    pruebas contra cifras oficiales, que descargan unos 300 MB.
4.  Abre un pull request explicando qué cambia.

El código y los mensajes del paquete están en español.
