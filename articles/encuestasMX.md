# Por dónde empezar

El paquete tiene muchas funciones, pero casi todo el trabajo pasa por
cuatro, en este orden:

1.  [`leer_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/leer_encuesta.md)
    baja la tabla y reconoce de qué encuesta es.
2.  [`disenar()`](https://miguelmarrios.github.io/encuestasMX/reference/disenar.md)
    arma el diseño muestral.
3.  [`estimar()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar.md)
    da la cifra con su error, o
    [`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md)
    si es un indicador oficial.
4.  [`ficha_metodologica()`](https://miguelmarrios.github.io/encuestasMX/reference/ficha_metodologica.md)
    deja por escrito cómo se hizo.

Lo demás es para casos particulares, y está al final.

``` r

library(encuestasMX)
```

## El camino principal

Con datos reales se ve así (descarga los microdatos del INEGI):

``` r

hogares <- leer_encuesta("enigh", 2024, "concentrado")
d <- disenar(hogares)
estimar(d, "ing_cor", tipo = "media", por = "cve_ent")
```

Para que la guía corra sin internet, aquí uso una tabla simulada con la
forma de la ENIGH.
[`marcar_encuesta()`](https://miguelmarrios.github.io/encuestasMX/reference/marcar_encuesta.md)
le dice al paquete qué encuesta es; también sirve si tú leíste los
microdatos por tu cuenta.

``` r

set.seed(1)
upm <- rep(1:200, each = 10)
h <- data.frame(upm = upm, est_dis = (upm - 1) %/% 20 + 1, factor = runif(2000, 100, 900),
                cve_ent = sprintf("%02d", (upm - 1) %/% 50 + 1),
                ing_cor = exp(rnorm(2000, 10.6, .6) + rnorm(200, 0, .2)[upm]))
h <- marcar_encuesta(h, "enigh", 2024, "concentrado")
d <- disenar(h)
#> ✔ ENIGH 2024: 200 UPM en 10 estratos, factor factor.
estimar(d, "ing_cor", tipo = "media", por = "cve_ent")
#> ✔ Media de ing_cor en 4 grupos, con intervalos al 90 %.
#>   cve_ent estimacion error_estandar       cv       li       ls n_muestra
#> 1      01   48495.32       2189.040 4.513920 44894.67 52095.97       500
#> 2      02   52512.02       2165.334 4.123501 48950.37 56073.68       500
#> 3      03   50826.13       2434.700 4.790253 46821.41 54830.86       500
#> 4      04   51272.83       2151.734 4.196637 47733.54 54812.11       500
#>   precision
#> 1      alta
#> 2      alta
#> 3      alta
#> 4      alta
```

Tres cosas para leer la salida:

- `li` y `ls` son el intervalo al 90 %, el que usa el INEGI.
- `cv` es el coeficiente de variación, y `precision` lo traduce: arriba
  de 30 % es baja.
- Para quedarte con un subgrupo usa `disenar(filtro = ...)`. Si borras
  filas antes, el error estándar sale más chico de lo que es.

## Cuándo usar lo demás

| Si quieres | Usa |
|----|----|
| La tasa de desocupación u otro indicador oficial | [`calcular_indicador()`](https://miguelmarrios.github.io/encuestasMX/reference/calcular_indicador.md) |
| Pegar personas con hogares | [`unir_tablas()`](https://miguelmarrios.github.io/encuestasMX/reference/unir_tablas.md) |
| Comparar 2022 con 2024 | [`apilar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/apilar_ediciones.md) y [`comparar_ediciones()`](https://miguelmarrios.github.io/encuestasMX/reference/comparar_ediciones.md) |
| Cifras municipales con poca muestra | [`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md) |
| Ponderar un panel en línea | [`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md); con una encuesta de referencia, [`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md) |

## Qué tan comprobado está

Los indicadores se prueban contra cifras publicadas por el INEGI. Los
métodos se prueban contra los paquetes de referencia, con los mismos
datos:
[`estimar_areas()`](https://miguelmarrios.github.io/encuestasMX/reference/estimar_areas.md)
contra `sae`,
[`ponderar_propension()`](https://miguelmarrios.github.io/encuestasMX/reference/ponderar_propension.md)
contra `WeightIt` y
[`calibrar()`](https://miguelmarrios.github.io/encuestasMX/reference/calibrar.md)
contra `survey`. Las pruebas están en `tests/testthat/`.

Eso comprueba el cálculo, no tus supuestos. Un modelo de áreas pequeñas
con malas covariables da un número preciso y equivocado, y ponderar un
panel no corrige lo que las variables de ajuste no explican.
