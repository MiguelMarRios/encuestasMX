# Tamaño de muestra efectivo

El número de casos independientes que "valen" tus datos después de
ponderar, según la fórmula de Kish: (suma de pesos)² / suma de pesos².
Pesos muy desiguales reducen la precisión aunque corrijan el sesgo.

## Usage

``` r
tamano_efectivo(pesos)
```

## Arguments

- pesos:

  Vector de pesos.

## Value

Un número. Su atributo `"efecto_diseno"` es n / n efectivo.

## Examples

``` r
tamano_efectivo(c(1, 1, 1, 1))
#> [1] 4
#> attr(,"efecto_diseno")
#> [1] 1
tamano_efectivo(c(0.5, 0.5, 2, 4))
#> [1] 2.390244
#> attr(,"efecto_diseno")
#> [1] 1.673469
```
