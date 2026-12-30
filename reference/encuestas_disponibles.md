# Encuestas disponibles

Qué encuestas, ediciones y tablas sabe leer, unir y analizar el paquete:
su unidad de análisis, sus llaves para unir tablas, su diseño muestral,
los niveles para los que la muestra es representativa, la serie a la que
pertenece cada edición y si las cifras oficiales ya se reprodujeron.

## Usage

``` r
encuestas_disponibles(encuesta = NULL)
```

## Arguments

- encuesta:

  Opcional: una o varias claves, como `"enigh"`, `"enoe"` o `"endutih"`.
  [`resumen_encuestas()`](https://miguelmarrios.github.io/encuestasMX/reference/resumen_encuestas.md)
  da la lista completa.

## Value

Un data frame con una fila por encuesta, edición y tabla. La columna
`diseno` dice si la tabla trae las variables del diseño muestral; las
que no, se unen con
[`unir_tablas()`](https://miguelmarrios.github.io/encuestasMX/reference/unir_tablas.md)
a una que sí. `panel` marca las encuestas que entrevistan a las mismas
viviendas en varias olas.

## Examples

``` r
encuestas_disponibles()
#>              encuesta     familia edicion trimestres               tabla
#> 1               enigh       enigh    2016       <NA>           viviendas
#> 2               enigh       enigh    2018       <NA>           viviendas
#> 3               enigh       enigh    2020       <NA>           viviendas
#> 4               enigh       enigh    2022       <NA>           viviendas
#> 5               enigh       enigh    2024       <NA>           viviendas
#> 6               enigh       enigh    2016       <NA>             hogares
#> 7               enigh       enigh    2018       <NA>             hogares
#> 8               enigh       enigh    2020       <NA>             hogares
#> 9               enigh       enigh    2022       <NA>             hogares
#> 10              enigh       enigh    2024       <NA>             hogares
#> 11              enigh       enigh    2016       <NA>         concentrado
#> 12              enigh       enigh    2018       <NA>         concentrado
#> 13              enigh       enigh    2020       <NA>         concentrado
#> 14              enigh       enigh    2022       <NA>         concentrado
#> 15              enigh       enigh    2024       <NA>         concentrado
#> 16              enigh       enigh    2016       <NA>           poblacion
#> 17              enigh       enigh    2018       <NA>           poblacion
#> 18              enigh       enigh    2020       <NA>           poblacion
#> 19              enigh       enigh    2022       <NA>           poblacion
#> 20              enigh       enigh    2024       <NA>           poblacion
#> 21              enigh       enigh    2016       <NA>            ingresos
#> 22              enigh       enigh    2018       <NA>            ingresos
#> 23              enigh       enigh    2020       <NA>            ingresos
#> 24              enigh       enigh    2022       <NA>            ingresos
#> 25              enigh       enigh    2024       <NA>            ingresos
#> 26           enigh_nc       enigh    2008       <NA>         concentrado
#> 27           enigh_nc       enigh    2010       <NA>         concentrado
#> 28           enigh_nc       enigh    2012       <NA>         concentrado
#> 29           enigh_nc       enigh    2014       <NA>         concentrado
#> 30           enigh_nc       enigh    2008       <NA>             hogares
#> 31           enigh_nc       enigh    2010       <NA>             hogares
#> 32           enigh_nc       enigh    2012       <NA>             hogares
#> 33           enigh_nc       enigh    2014       <NA>             hogares
#> 34           enigh_nc       enigh    2008       <NA>           poblacion
#> 35           enigh_nc       enigh    2010       <NA>           poblacion
#> 36           enigh_nc       enigh    2012       <NA>           poblacion
#> 37           enigh_nc       enigh    2014       <NA>           poblacion
#> 38  enigh_tradicional       enigh    2008       <NA>         concentrado
#> 39  enigh_tradicional       enigh    2010       <NA>         concentrado
#> 40  enigh_tradicional       enigh    2012       <NA>         concentrado
#> 41  enigh_tradicional       enigh    2014       <NA>         concentrado
#> 42  enigh_tradicional       enigh    2008       <NA>             hogares
#> 43  enigh_tradicional       enigh    2010       <NA>             hogares
#> 44  enigh_tradicional       enigh    2012       <NA>             hogares
#> 45  enigh_tradicional       enigh    2014       <NA>             hogares
#> 46  enigh_tradicional       enigh    2008       <NA>           poblacion
#> 47  enigh_tradicional       enigh    2010       <NA>           poblacion
#> 48  enigh_tradicional       enigh    2012       <NA>           poblacion
#> 49  enigh_tradicional       enigh    2014       <NA>           poblacion
#> 50               enoe        enoe    2005    1,2,3,4                 viv
#> 51               enoe        enoe    2006    1,2,3,4                 viv
#> 52               enoe        enoe    2007    1,2,3,4                 viv
#> 53               enoe        enoe    2008    1,2,3,4                 viv
#> 54               enoe        enoe    2009    1,2,3,4                 viv
#> 55               enoe        enoe    2010    1,2,3,4                 viv
#> 56               enoe        enoe    2011    1,2,3,4                 viv
#> 57               enoe        enoe    2012    1,2,3,4                 viv
#> 58               enoe        enoe    2013    1,2,3,4                 viv
#> 59               enoe        enoe    2014    1,2,3,4                 viv
#> 60               enoe        enoe    2015    1,2,3,4                 viv
#> 61               enoe        enoe    2016    1,2,3,4                 viv
#> 62               enoe        enoe    2017    1,2,3,4                 viv
#> 63               enoe        enoe    2018    1,2,3,4                 viv
#> 64               enoe        enoe    2019    1,2,3,4                 viv
#> 65               enoe        enoe    2005    1,2,3,4                 hog
#> 66               enoe        enoe    2006    1,2,3,4                 hog
#> 67               enoe        enoe    2007    1,2,3,4                 hog
#> 68               enoe        enoe    2008    1,2,3,4                 hog
#> 69               enoe        enoe    2009    1,2,3,4                 hog
#> 70               enoe        enoe    2010    1,2,3,4                 hog
#> 71               enoe        enoe    2011    1,2,3,4                 hog
#> 72               enoe        enoe    2012    1,2,3,4                 hog
#> 73               enoe        enoe    2013    1,2,3,4                 hog
#> 74               enoe        enoe    2014    1,2,3,4                 hog
#> 75               enoe        enoe    2015    1,2,3,4                 hog
#> 76               enoe        enoe    2016    1,2,3,4                 hog
#> 77               enoe        enoe    2017    1,2,3,4                 hog
#> 78               enoe        enoe    2018    1,2,3,4                 hog
#> 79               enoe        enoe    2019    1,2,3,4                 hog
#> 80               enoe        enoe    2005    1,2,3,4                sdem
#> 81               enoe        enoe    2006    1,2,3,4                sdem
#> 82               enoe        enoe    2007    1,2,3,4                sdem
#> 83               enoe        enoe    2008    1,2,3,4                sdem
#> 84               enoe        enoe    2009    1,2,3,4                sdem
#> 85               enoe        enoe    2010    1,2,3,4                sdem
#> 86               enoe        enoe    2011    1,2,3,4                sdem
#> 87               enoe        enoe    2012    1,2,3,4                sdem
#> 88               enoe        enoe    2013    1,2,3,4                sdem
#> 89               enoe        enoe    2014    1,2,3,4                sdem
#> 90               enoe        enoe    2015    1,2,3,4                sdem
#> 91               enoe        enoe    2016    1,2,3,4                sdem
#> 92               enoe        enoe    2017    1,2,3,4                sdem
#> 93               enoe        enoe    2018    1,2,3,4                sdem
#> 94               enoe        enoe    2019    1,2,3,4                sdem
#> 95               enoe        enoe    2005    1,2,3,4                coe1
#> 96               enoe        enoe    2006    1,2,3,4                coe1
#> 97               enoe        enoe    2007    1,2,3,4                coe1
#> 98               enoe        enoe    2008    1,2,3,4                coe1
#> 99               enoe        enoe    2009    1,2,3,4                coe1
#> 100              enoe        enoe    2010    1,2,3,4                coe1
#> 101              enoe        enoe    2011    1,2,3,4                coe1
#> 102              enoe        enoe    2012    1,2,3,4                coe1
#> 103              enoe        enoe    2013    1,2,3,4                coe1
#> 104              enoe        enoe    2014    1,2,3,4                coe1
#> 105              enoe        enoe    2015    1,2,3,4                coe1
#> 106              enoe        enoe    2016    1,2,3,4                coe1
#> 107              enoe        enoe    2017    1,2,3,4                coe1
#> 108              enoe        enoe    2018    1,2,3,4                coe1
#> 109              enoe        enoe    2019    1,2,3,4                coe1
#> 110              enoe        enoe    2005    1,2,3,4                coe2
#> 111              enoe        enoe    2006    1,2,3,4                coe2
#> 112              enoe        enoe    2007    1,2,3,4                coe2
#> 113              enoe        enoe    2008    1,2,3,4                coe2
#> 114              enoe        enoe    2009    1,2,3,4                coe2
#> 115              enoe        enoe    2010    1,2,3,4                coe2
#> 116              enoe        enoe    2011    1,2,3,4                coe2
#> 117              enoe        enoe    2012    1,2,3,4                coe2
#> 118              enoe        enoe    2013    1,2,3,4                coe2
#> 119              enoe        enoe    2014    1,2,3,4                coe2
#> 120              enoe        enoe    2015    1,2,3,4                coe2
#> 121              enoe        enoe    2016    1,2,3,4                coe2
#> 122              enoe        enoe    2017    1,2,3,4                coe2
#> 123              enoe        enoe    2018    1,2,3,4                coe2
#> 124              enoe        enoe    2019    1,2,3,4                coe2
#> 125              enoe        enoe    2020          1                 viv
#> 126              enoe        enoe    2020          1                 hog
#> 127              enoe        enoe    2020          1                sdem
#> 128              enoe        enoe    2020          1                coe1
#> 129              enoe        enoe    2020          1                coe2
#> 130              enoe        enoe    2020        3,4                 viv
#> 131              enoe        enoe    2020        3,4                 hog
#> 132              enoe        enoe    2020        3,4                sdem
#> 133              enoe        enoe    2020        3,4                coe1
#> 134              enoe        enoe    2020        3,4                coe2
#> 135              enoe        enoe    2021    1,2,3,4                 viv
#> 136              enoe        enoe    2022    1,2,3,4                 viv
#> 137              enoe        enoe    2021    1,2,3,4                 hog
#> 138              enoe        enoe    2022    1,2,3,4                 hog
#> 139              enoe        enoe    2021    1,2,3,4                sdem
#> 140              enoe        enoe    2022    1,2,3,4                sdem
#> 141              enoe        enoe    2021    1,2,3,4                coe1
#> 142              enoe        enoe    2022    1,2,3,4                coe1
#> 143              enoe        enoe    2021    1,2,3,4                coe2
#> 144              enoe        enoe    2022    1,2,3,4                coe2
#> 145              enoe        enoe    2023    1,2,3,4                 viv
#> 146              enoe        enoe    2024    1,2,3,4                 viv
#> 147              enoe        enoe    2025    1,2,3,4                 viv
#> 148              enoe        enoe    2026    1,2,3,4                 viv
#> 149              enoe        enoe    2023    1,2,3,4                 hog
#> 150              enoe        enoe    2024    1,2,3,4                 hog
#> 151              enoe        enoe    2025    1,2,3,4                 hog
#> 152              enoe        enoe    2026    1,2,3,4                 hog
#> 153              enoe        enoe    2023    1,2,3,4                sdem
#> 154              enoe        enoe    2024    1,2,3,4                sdem
#> 155              enoe        enoe    2025    1,2,3,4                sdem
#> 156              enoe        enoe    2026    1,2,3,4                sdem
#> 157              enoe        enoe    2023    1,2,3,4                coe1
#> 158              enoe        enoe    2024    1,2,3,4                coe1
#> 159              enoe        enoe    2025    1,2,3,4                coe1
#> 160              enoe        enoe    2026    1,2,3,4                coe1
#> 161              enoe        enoe    2023    1,2,3,4                coe2
#> 162              enoe        enoe    2024    1,2,3,4                coe2
#> 163              enoe        enoe    2025    1,2,3,4                coe2
#> 164              enoe        enoe    2026    1,2,3,4                coe2
#> 165            envipe      envipe    2024       <NA>           tvivienda
#> 166            envipe      envipe    2025       <NA>           tvivienda
#> 167            envipe      envipe    2026       <NA>           tvivienda
#> 168            envipe      envipe    2024       <NA>              thogar
#> 169            envipe      envipe    2025       <NA>              thogar
#> 170            envipe      envipe    2026       <NA>              thogar
#> 171            envipe      envipe    2024       <NA>               tsdem
#> 172            envipe      envipe    2025       <NA>               tsdem
#> 173            envipe      envipe    2026       <NA>               tsdem
#> 174            envipe      envipe    2024       <NA>           tper_vic1
#> 175            envipe      envipe    2025       <NA>           tper_vic1
#> 176            envipe      envipe    2026       <NA>           tper_vic1
#> 177            envipe      envipe    2024       <NA>           tper_vic2
#> 178            envipe      envipe    2025       <NA>           tper_vic2
#> 179            envipe      envipe    2026       <NA>           tper_vic2
#> 180            envipe      envipe    2024       <NA>            tmod_vic
#> 181            envipe      envipe    2025       <NA>            tmod_vic
#> 182            envipe      envipe    2026       <NA>            tmod_vic
#> 183           ensanut     ensanut    2020       <NA>               hogar
#> 184           ensanut     ensanut    2021       <NA>               hogar
#> 185           ensanut     ensanut    2022       <NA>               hogar
#> 186           ensanut     ensanut    2023       <NA>               hogar
#> 187           ensanut     ensanut    2024       <NA>               hogar
#> 188           ensanut     ensanut    2025       <NA>               hogar
#> 189           ensanut     ensanut    2020       <NA>         integrantes
#> 190           ensanut     ensanut    2021       <NA>         integrantes
#> 191           ensanut     ensanut    2022       <NA>         integrantes
#> 192           ensanut     ensanut    2023       <NA>         integrantes
#> 193           ensanut     ensanut    2024       <NA>         integrantes
#> 194           ensanut     ensanut    2025       <NA>         integrantes
#> 195       intercensal intercensal    2025       <NA>           viviendas
#> 196       intercensal intercensal    2025       <NA>            personas
#> 197            enadid      enadid    2014       <NA>          tfechisemb
#> 198            enadid      enadid    2014       <NA>              thogar
#> 199            enadid      enadid    2014       <NA>           tmigrante
#> 200            enadid      enadid    2014       <NA>             tmujer1
#> 201            enadid      enadid    2014       <NA>             tmujer2
#> 202            enadid      enadid    2014       <NA>               tsdem
#> 203            enadid      enadid    2014       <NA>           tvivienda
#> 204            enadid      enadid    2018       <NA>          tfechisemb
#> 205            enadid      enadid    2018       <NA>              thogar
#> 206            enadid      enadid    2018       <NA>           tmigrante
#> 207            enadid      enadid    2018       <NA>             tmujer1
#> 208            enadid      enadid    2018       <NA>             tmujer2
#> 209            enadid      enadid    2018       <NA>               tsdem
#> 210            enadid      enadid    2018       <NA>           tvivienda
#> 211            enadid      enadid    2023       <NA>          tfechisemb
#> 212            enadid      enadid    2023       <NA>              thogar
#> 213            enadid      enadid    2023       <NA>           tmigrante
#> 214            enadid      enadid    2023       <NA>             tmujer1
#> 215            enadid      enadid    2023       <NA>             tmujer2
#> 216            enadid      enadid    2023       <NA>               tsdem
#> 217            enadid      enadid    2023       <NA>           tvivienda
#> 218            enadis      enadis    2017       <NA>        tadolescente
#> 219            enadis      enadis    2017       <NA>             tadulto
#> 220            enadis      enadis    2017       <NA>                tcoe
#> 221            enadis      enadis    2017       <NA>       tdiscapacidad
#> 222            enadis      enadis    2017       <NA>     tdiscapacidad_v
#> 223            enadis      enadis    2017       <NA>              thogar
#> 224            enadis      enadis    2017       <NA>           tindigena
#> 225            enadis      enadis    2017       <NA>         tindigena_v
#> 226            enadis      enadis    2017       <NA>              tmujer
#> 227            enadis      enadis    2017       <NA>               tnino
#> 228            enadis      enadis    2017       <NA>           treligion
#> 229            enadis      enadis    2017       <NA>         treligion_v
#> 230            enadis      enadis    2017       <NA>               tsdem
#> 231            enadis      enadis    2017       <NA>           tvivienda
#> 232            enadis      enadis    2022       <NA>        tadolescente
#> 233            enadis      enadis    2022       <NA>   tafrodescendiente
#> 234            enadis      enadis    2022       <NA> tafrodescendiente_v
#> 235            enadis      enadis    2022       <NA>                tcoe
#> 236            enadis      enadis    2022       <NA>       tdiscapacidad
#> 237            enadis      enadis    2022       <NA>     tdiscapacidad_v
#> 238            enadis      enadis    2022       <NA>           tindigena
#> 239            enadis      enadis    2022       <NA>         tindigena_v
#> 240            enadis      enadis    2022       <NA>              tmayor
#> 241            enadis      enadis    2022       <NA>           tmigrante
#> 242            enadis      enadis    2022       <NA>              tmujer
#> 243            enadis      enadis    2022       <NA>               tnino
#> 244            enadis      enadis    2022       <NA>           treligion
#> 245            enadis      enadis    2022       <NA>         treligion_v
#> 246            enadis      enadis    2022       <NA>               tsdem
#> 247            enadis      enadis    2022       <NA>           tvivienda
#> 248             enape       enape    2021       <NA>             tmodulo
#> 249             enape       enape    2021       <NA>           tvivienda
#> 250            enasic      enasic    2022       <NA>            tcsdempo
#> 251            enasic      enasic    2022       <NA>           thog_unip
#> 252            enasic      enasic    2022       <NA>              thogar
#> 253            enasic      enasic    2022       <NA>            tper_ele
#> 254            enasic      enasic    2022       <NA>            tpob_cui
#> 255            enasic      enasic    2022       <NA>           tvivienda
#> 256           enbiare     enbiare    2021       <NA>            tenbiare
#> 257           enbiare     enbiare    2021       <NA>              thogar
#> 258           enbiare     enbiare    2021       <NA>               tsdem
#> 259           enbiare     enbiare    2021       <NA>           tvivienda
#> 260           enbiare     enbiare    2025       <NA>            tenbiare
#> 261           enbiare     enbiare    2025       <NA>              thogar
#> 262           enbiare     enbiare    2025       <NA>               tsdem
#> 263           enbiare     enbiare    2025       <NA>           tvivienda
#> 264             encig       encig    2015       <NA>           principal
#> 265             encig       encig    2015       <NA>          residentes
#> 266             encig       encig    2015       <NA>             sec_6_8
#> 267             encig       encig    2015       <NA>               sec_7
#> 268             encig       encig    2017       <NA>           principal
#> 269             encig       encig    2017       <NA>          residentes
#> 270             encig       encig    2017       <NA>              sec_11
#> 271             encig       encig    2017       <NA>               sec_6
#> 272             encig       encig    2017       <NA>               sec_7
#> 273             encig       encig    2017       <NA>               sec_8
#> 274             encig       encig    2019       <NA>           principal
#> 275             encig       encig    2019       <NA>          residentes
#> 276             encig       encig    2019       <NA>              sec_11
#> 277             encig       encig    2019       <NA>               sec_6
#> 278             encig       encig    2019       <NA>               sec_7
#> 279             encig       encig    2019       <NA>               sec_8
#> 280             encig       encig    2021       <NA>           principal
#> 281             encig       encig    2021       <NA>          residentes
#> 282             encig       encig    2021       <NA>              sec_11
#> 283             encig       encig    2021       <NA>               sec_6
#> 284             encig       encig    2021       <NA>               sec_7
#> 285             encig       encig    2021       <NA>               sec_8
#> 286             encig       encig    2023       <NA>           principal
#> 287             encig       encig    2023       <NA>          residentes
#> 288             encig       encig    2023       <NA>              sec_11
#> 289             encig       encig    2023       <NA>               sec_6
#> 290             encig       encig    2023       <NA>               sec_7
#> 291             encig       encig    2023       <NA>               sec_8
#> 292             encig       encig    2025       <NA>           principal
#> 293             encig       encig    2025       <NA>          residentes
#> 294             encig       encig    2025       <NA>              sec_11
#> 295             encig       encig    2025       <NA>               sec_6
#> 296             encig       encig    2025       <NA>               sec_7
#> 297             encig       encig    2025       <NA>               sec_8
#> 298            encuci      encuci    2020       <NA>                  sd
#> 299            encuci      encuci    2020       <NA>             sec_4_5
#> 300            encuci      encuci    2020       <NA>           sec_6_7_8
#> 301            encuci      encuci    2020       <NA>            sec_9_10
#> 302            encuci      encuci    2020       <NA>                 viv
#> 303           endireh     endireh    2016       <NA>   tb_sec_fin_entrev
#> 304           endireh     endireh    2016       <NA>          tb_sec_iii
#> 305           endireh     endireh    2016       <NA>           tb_sec_iv
#> 306           endireh     endireh    2016       <NA>           tb_sec_ix
#> 307           endireh     endireh    2016       <NA>            tb_sec_v
#> 308           endireh     endireh    2016       <NA>           tb_sec_vi
#> 309           endireh     endireh    2016       <NA>         tb_sec_vi_2
#> 310           endireh     endireh    2016       <NA>          tb_sec_vii
#> 311           endireh     endireh    2016       <NA>        tb_sec_vii_2
#> 312           endireh     endireh    2016       <NA>         tb_sec_viii
#> 313           endireh     endireh    2016       <NA>       tb_sec_viii_2
#> 314           endireh     endireh    2016       <NA>            tb_sec_x
#> 315           endireh     endireh    2016       <NA>          tb_sec_x_2
#> 316           endireh     endireh    2016       <NA>           tb_sec_xi
#> 317           endireh     endireh    2016       <NA>          tb_sec_xii
#> 318           endireh     endireh    2016       <NA>        tb_sec_xii_i
#> 319           endireh     endireh    2016       <NA>         tb_sec_xiii
#> 320           endireh     endireh    2016       <NA>       tb_sec_xiii_2
#> 321           endireh     endireh    2016       <NA>          tb_sec_xiv
#> 322           endireh     endireh    2016       <NA>          tb_sec_xix
#> 323           endireh     endireh    2016       <NA>           tb_sec_xv
#> 324           endireh     endireh    2016       <NA>          tb_sec_xvi
#> 325           endireh     endireh    2016       <NA>         tb_sec_xvii
#> 326           endireh     endireh    2016       <NA>        tb_sec_xviii
#> 327           endireh     endireh    2016       <NA>               tsdem
#> 328           endireh     endireh    2016       <NA>                tviv
#> 329           endireh     endireh    2021       <NA>   tb_sec_fin_entrev
#> 330           endireh     endireh    2021       <NA>          tb_sec_iii
#> 331           endireh     endireh    2021       <NA>           tb_sec_iv
#> 332           endireh     endireh    2021       <NA>           tb_sec_ix
#> 333           endireh     endireh    2021       <NA>         tb_sec_ix_2
#> 334           endireh     endireh    2021       <NA>            tb_sec_v
#> 335           endireh     endireh    2021       <NA>           tb_sec_vi
#> 336           endireh     endireh    2021       <NA>          tb_sec_vii
#> 337           endireh     endireh    2021       <NA>        tb_sec_vii_2
#> 338           endireh     endireh    2021       <NA>         tb_sec_viii
#> 339           endireh     endireh    2021       <NA>       tb_sec_viii_2
#> 340           endireh     endireh    2021       <NA>            tb_sec_x
#> 341           endireh     endireh    2021       <NA>           tb_sec_xi
#> 342           endireh     endireh    2021       <NA>         tb_sec_xi_2
#> 343           endireh     endireh    2021       <NA>          tb_sec_xii
#> 344           endireh     endireh    2021       <NA>         tb_sec_xiii
#> 345           endireh     endireh    2021       <NA>       tb_sec_xiii_i
#> 346           endireh     endireh    2021       <NA>          tb_sec_xiv
#> 347           endireh     endireh    2021       <NA>        tb_sec_xiv_2
#> 348           endireh     endireh    2021       <NA>          tb_sec_xix
#> 349           endireh     endireh    2021       <NA>           tb_sec_xv
#> 350           endireh     endireh    2021       <NA>          tb_sec_xvi
#> 351           endireh     endireh    2021       <NA>         tb_sec_xvii
#> 352           endireh     endireh    2021       <NA>        tb_sec_xviii
#> 353           endireh     endireh    2021       <NA>           tb_sec_xx
#> 354           endireh     endireh    2021       <NA>               tb_vd
#> 355           endireh     endireh    2021       <NA>               tsdem
#> 356           endireh     endireh    2021       <NA>                tviv
#> 357           endutih     endutih    2018       <NA>             hogares
#> 358           endutih     endutih    2018       <NA>          residentes
#> 359           endutih     endutih    2018       <NA>            usuarios
#> 360           endutih     endutih    2018       <NA>           viviendas
#> 361           endutih     endutih    2019       <NA>             hogares
#> 362           endutih     endutih    2019       <NA>          residentes
#> 363           endutih     endutih    2019       <NA>            usuarios
#> 364           endutih     endutih    2019       <NA>           viviendas
#> 365           endutih     endutih    2020       <NA>             hogares
#> 366           endutih     endutih    2020       <NA>          residentes
#> 367           endutih     endutih    2020       <NA>            usuarios
#> 368           endutih     endutih    2020       <NA>           usuarios2
#> 369           endutih     endutih    2020       <NA>           viviendas
#> 370           endutih     endutih    2021       <NA>             hogares
#> 371           endutih     endutih    2021       <NA>          residentes
#> 372           endutih     endutih    2021       <NA>            usuarios
#> 373           endutih     endutih    2021       <NA>           usuarios2
#> 374           endutih     endutih    2021       <NA>           viviendas
#> 375           endutih     endutih    2022       <NA>             hogares
#> 376           endutih     endutih    2022       <NA>          residentes
#> 377           endutih     endutih    2022       <NA>            usuarios
#> 378           endutih     endutih    2022       <NA>           usuarios2
#> 379           endutih     endutih    2022       <NA>           viviendas
#> 380           endutih     endutih    2023       <NA>             hogares
#> 381           endutih     endutih    2023       <NA>          residentes
#> 382           endutih     endutih    2023       <NA>            usuarios
#> 383           endutih     endutih    2023       <NA>           usuarios2
#> 384           endutih     endutih    2023       <NA>           viviendas
#> 385           endutih     endutih    2024       <NA>             hogares
#> 386           endutih     endutih    2024       <NA>          residentes
#> 387           endutih     endutih    2024       <NA>            usuarios
#> 388           endutih     endutih    2024       <NA>           usuarios2
#> 389           endutih     endutih    2024       <NA>           viviendas
#> 390           endutih     endutih    2025       <NA>             hogares
#> 391           endutih     endutih    2025       <NA>          residentes
#> 392           endutih     endutih    2025       <NA>            usuarios
#> 393           endutih     endutih    2025       <NA>           usuarios2
#> 394           endutih     endutih    2025       <NA>           viviendas
#> 395              enif        enif    2018       <NA>             tmodulo
#> 396              enif        enif    2018       <NA>            tmodulo2
#> 397              enif        enif    2018       <NA>               tsdem
#> 398              enif        enif    2018       <NA>           tvivienda
#> 399              enif        enif    2021       <NA>              thogar
#> 400              enif        enif    2021       <NA>             tmodulo
#> 401              enif        enif    2021       <NA>               tsdem
#> 402              enif        enif    2021       <NA>           tvivienda
#> 403              enif        enif    2024       <NA>              thogar
#> 404              enif        enif    2024       <NA>             tmodulo
#> 405              enif        enif    2024       <NA>               tsdem
#> 406              enif        enif    2024       <NA>           tvivienda
#> 407            ensafi      ensafi    2023       <NA>              thogar
#> 408            ensafi      ensafi    2023       <NA>             tmodulo
#> 409            ensafi      ensafi    2023       <NA>               tsdem
#> 410            ensafi      ensafi    2023       <NA>           tvivienda
#> 411              ensu        ensu    2018          1                  cb
#> 412              ensu        ensu    2018          1                  cs
#> 413              ensu        ensu    2018          1                 viv
#> 414              ensu        ensu    2018          2                  cb
#> 415              ensu        ensu    2018          2                  cs
#> 416              ensu        ensu    2018          2                 viv
#> 417              ensu        ensu    2018          3                  cb
#> 418              ensu        ensu    2018          3                  cs
#> 419              ensu        ensu    2018          3                 viv
#> 420              ensu        ensu    2018          4                  cb
#> 421              ensu        ensu    2018          4                  cs
#> 422              ensu        ensu    2018          4                 viv
#> 423              ensu        ensu    2019          1                  cb
#> 424              ensu        ensu    2019          1                  cs
#> 425              ensu        ensu    2019          1                 viv
#> 426              ensu        ensu    2019          2                  cb
#> 427              ensu        ensu    2019          2                  cs
#> 428              ensu        ensu    2019          2                 viv
#> 429              ensu        ensu    2019          3                  cb
#> 430              ensu        ensu    2019          3                  cs
#> 431              ensu        ensu    2019          3                 viv
#> 432              ensu        ensu    2019          4                  cb
#> 433              ensu        ensu    2019          4                  cs
#> 434              ensu        ensu    2019          4                 viv
#> 435              ensu        ensu    2020          1                  cb
#> 436              ensu        ensu    2020          1                  cs
#> 437              ensu        ensu    2020          1                 viv
#> 438              ensu        ensu    2020          3         cb_sec1_2_3
#> 439              ensu        ensu    2020          3             cb_sec4
#> 440              ensu        ensu    2020          3                  cs
#> 441              ensu        ensu    2020          3                 viv
#> 442              ensu        ensu    2020          4                  cb
#> 443              ensu        ensu    2020          4                  cs
#> 444              ensu        ensu    2020          4                 viv
#> 445              ensu        ensu    2021          1                  cb
#> 446              ensu        ensu    2021          1                  cs
#> 447              ensu        ensu    2021          1                 viv
#> 448              ensu        ensu    2021          2                  cb
#> 449              ensu        ensu    2021          2                  cs
#> 450              ensu        ensu    2021          2                 viv
#> 451              ensu        ensu    2021          3                  cb
#> 452              ensu        ensu    2021          3                  cs
#> 453              ensu        ensu    2021          3                 viv
#> 454              ensu        ensu    2021          4                  cb
#> 455              ensu        ensu    2021          4                  cs
#> 456              ensu        ensu    2021          4                 viv
#> 457              ensu        ensu    2022          1                  cb
#> 458              ensu        ensu    2022          1                  cs
#> 459              ensu        ensu    2022          1                 viv
#> 460              ensu        ensu    2022          2                  cb
#> 461              ensu        ensu    2022          2                  cs
#> 462              ensu        ensu    2022          2                 viv
#> 463              ensu        ensu    2022          3                  cb
#> 464              ensu        ensu    2022          3                  cs
#> 465              ensu        ensu    2022          3                 viv
#> 466              ensu        ensu    2022          4                  cb
#> 467              ensu        ensu    2022          4                  cs
#> 468              ensu        ensu    2022          4                 viv
#> 469              ensu        ensu    2023          1                  cb
#> 470              ensu        ensu    2023          1                  cs
#> 471              ensu        ensu    2023          1                 viv
#> 472              ensu        ensu    2023          2                  cb
#> 473              ensu        ensu    2023          2                  cs
#> 474              ensu        ensu    2023          2                 viv
#> 475              ensu        ensu    2023          3                  cb
#> 476              ensu        ensu    2023          3                  cs
#> 477              ensu        ensu    2023          3                 viv
#> 478              ensu        ensu    2023          4                  cb
#> 479              ensu        ensu    2023          4                  cs
#> 480              ensu        ensu    2023          4                 viv
#> 481              ensu        ensu    2024          1                  cb
#> 482              ensu        ensu    2024          1                  cs
#> 483              ensu        ensu    2024          1                 viv
#> 484              ensu        ensu    2024          2                  cb
#> 485              ensu        ensu    2024          2                  cs
#> 486              ensu        ensu    2024          2                 viv
#> 487              ensu        ensu    2024          3                  cb
#> 488              ensu        ensu    2024          3                  cs
#> 489              ensu        ensu    2024          3                 viv
#> 490              ensu        ensu    2024          4                  cb
#> 491              ensu        ensu    2024          4                  cs
#> 492              ensu        ensu    2024          4                 viv
#> 493              ensu        ensu    2025          1                  cb
#> 494              ensu        ensu    2025          1                  cs
#> 495              ensu        ensu    2025          1                 viv
#> 496              ensu        ensu    2025          2                  cb
#> 497              ensu        ensu    2025          2                  cs
#> 498              ensu        ensu    2025          2                 viv
#> 499              ensu        ensu    2025          3                  cb
#> 500              ensu        ensu    2025          3                  cs
#> 501              ensu        ensu    2025          3                 viv
#> 502              ensu        ensu    2025          4                  cb
#> 503              ensu        ensu    2025          4                  cs
#> 504              ensu        ensu    2025          4                 viv
#> 505              ensu        ensu    2026          1                  cb
#> 506              ensu        ensu    2026          1                  cs
#> 507              ensu        ensu    2026          1                 viv
#> 508              ensu        ensu    2026          2                  cb
#> 509              ensu        ensu    2026          2                  cs
#> 510              ensu        ensu    2026          2                 viv
#> 511              ensu        ensu    2026          3                  cb
#> 512              ensu        ensu    2026          3                  cs
#> 513              ensu        ensu    2026          3                 viv
#> 514              enti        enti    2019       <NA>                  cb
#> 515              enti        enti    2019       <NA>                 hog
#> 516              enti        enti    2019       <NA>                sdem
#> 517              enti        enti    2019       <NA>                 viv
#> 518              enti        enti    2022       <NA>               05a11
#> 519              enti        enti    2022       <NA>               12a17
#> 520              enti        enti    2022       <NA>                coe1
#> 521              enti        enti    2022       <NA>                coe2
#> 522              enti        enti    2022       <NA>                 hog
#> 523              enti        enti    2022       <NA>                sdem
#> 524              enti        enti    2022       <NA>                 viv
#> 525              enut        enut    2019       <NA>              thogar
#> 526              enut        enut    2019       <NA>             tmodulo
#> 527              enut        enut    2019       <NA>               tsdem
#> 528              enut        enut    2019       <NA>           tvivienda
#> 529              enut        enut    2024       <NA>              thogar
#> 530              enut        enut    2024       <NA>             tmodulo
#> 531              enut        enut    2024       <NA>               tsdem
#> 532              enut        enut    2024       <NA>           tvar_crea
#> 533              enut        enut    2024       <NA>           tvivienda
#> 534            envipe      envipe    2015       <NA>              thogar
#> 535            envipe      envipe    2015       <NA>            tmod_vic
#> 536            envipe      envipe    2015       <NA>           tper_vic1
#> 537            envipe      envipe    2015       <NA>           tper_vic2
#> 538            envipe      envipe    2015       <NA>               tsdem
#> 539            envipe      envipe    2015       <NA>           tvivienda
#> 540            envipe      envipe    2016       <NA>              thogar
#> 541            envipe      envipe    2016       <NA>            tmod_vic
#> 542            envipe      envipe    2016       <NA>           tper_vic1
#> 543            envipe      envipe    2016       <NA>           tper_vic2
#> 544            envipe      envipe    2016       <NA>               tsdem
#> 545            envipe      envipe    2016       <NA>           tvivienda
#> 546            envipe      envipe    2017       <NA>              thogar
#> 547            envipe      envipe    2017       <NA>            tmod_vic
#> 548            envipe      envipe    2017       <NA>           tper_vic1
#> 549            envipe      envipe    2017       <NA>           tper_vic2
#> 550            envipe      envipe    2017       <NA>               tsdem
#> 551            envipe      envipe    2017       <NA>           tvivienda
#> 552            envipe      envipe    2018       <NA>              thogar
#> 553            envipe      envipe    2018       <NA>            tmod_vic
#> 554            envipe      envipe    2018       <NA>           tper_vic1
#> 555            envipe      envipe    2018       <NA>           tper_vic2
#> 556            envipe      envipe    2018       <NA>               tsdem
#> 557            envipe      envipe    2018       <NA>           tvivienda
#> 558            envipe      envipe    2019       <NA>              thogar
#> 559            envipe      envipe    2019       <NA>            tmod_vic
#> 560            envipe      envipe    2019       <NA>           tper_vic1
#> 561            envipe      envipe    2019       <NA>           tper_vic2
#> 562            envipe      envipe    2019       <NA>               tsdem
#> 563            envipe      envipe    2019       <NA>           tvivienda
#> 564            envipe      envipe    2020       <NA>              thogar
#> 565            envipe      envipe    2020       <NA>            tmod_vic
#> 566            envipe      envipe    2020       <NA>           tper_vic1
#> 567            envipe      envipe    2020       <NA>           tper_vic2
#> 568            envipe      envipe    2020       <NA>               tsdem
#> 569            envipe      envipe    2020       <NA>           tvivienda
#> 570            envipe      envipe    2021       <NA>              thogar
#> 571            envipe      envipe    2021       <NA>            tmod_vic
#> 572            envipe      envipe    2021       <NA>           tper_vic1
#> 573            envipe      envipe    2021       <NA>           tper_vic2
#> 574            envipe      envipe    2021       <NA>               tsdem
#> 575            envipe      envipe    2021       <NA>           tvivienda
#> 576            envipe      envipe    2022       <NA>              thogar
#> 577            envipe      envipe    2022       <NA>            tmod_vic
#> 578            envipe      envipe    2022       <NA>           tper_vic1
#> 579            envipe      envipe    2022       <NA>           tper_vic2
#> 580            envipe      envipe    2022       <NA>               tsdem
#> 581            envipe      envipe    2022       <NA>           tvivienda
#> 582            envipe      envipe    2023       <NA>              thogar
#> 583            envipe      envipe    2023       <NA>            tmod_vic
#> 584            envipe      envipe    2023       <NA>           tper_vic1
#> 585            envipe      envipe    2023       <NA>           tper_vic2
#> 586            envipe      envipe    2023       <NA>               tsdem
#> 587            envipe      envipe    2023       <NA>           tvivienda
#> 588             molec       molec    2023       <NA>              tmolec
#> 589             molec       molec    2024       <NA>              tmolec
#> 590             molec       molec    2025       <NA>              tmolec
#> 591             molec       molec    2025       <NA>            tper_ele
#> 592             molec       molec    2025       <NA>               tsdem
#> 593             molec       molec    2025       <NA>           tvivienda
#> 594          mopradef    mopradef    2023       <NA>           tmopradef
#> 595          mopradef    mopradef    2024       <NA>           tmopradef
#> 596          mopradef    mopradef    2025       <NA>           tmopradef
#> 597          mopradef    mopradef    2025       <NA>            tper_ele
#> 598          mopradef    mopradef    2025       <NA>               tsdem
#> 599          mopradef    mopradef    2025       <NA>           tvivienda
#>                            unidad
#> 1                       viviendas
#> 2                       viviendas
#> 3                       viviendas
#> 4                       viviendas
#> 5                       viviendas
#> 6                         hogares
#> 7                         hogares
#> 8                         hogares
#> 9                         hogares
#> 10                        hogares
#> 11                        hogares
#> 12                        hogares
#> 13                        hogares
#> 14                        hogares
#> 15                        hogares
#> 16                       personas
#> 17                       personas
#> 18                       personas
#> 19                       personas
#> 20                       personas
#> 21       ingresos de cada persona
#> 22       ingresos de cada persona
#> 23       ingresos de cada persona
#> 24       ingresos de cada persona
#> 25       ingresos de cada persona
#> 26                        hogares
#> 27                        hogares
#> 28                        hogares
#> 29                        hogares
#> 30                        hogares
#> 31                        hogares
#> 32                        hogares
#> 33                        hogares
#> 34                       personas
#> 35                       personas
#> 36                       personas
#> 37                       personas
#> 38                        hogares
#> 39                        hogares
#> 40                        hogares
#> 41                        hogares
#> 42                        hogares
#> 43                        hogares
#> 44                        hogares
#> 45                        hogares
#> 46                       personas
#> 47                       personas
#> 48                       personas
#> 49                       personas
#> 50                      viviendas
#> 51                      viviendas
#> 52                      viviendas
#> 53                      viviendas
#> 54                      viviendas
#> 55                      viviendas
#> 56                      viviendas
#> 57                      viviendas
#> 58                      viviendas
#> 59                      viviendas
#> 60                      viviendas
#> 61                      viviendas
#> 62                      viviendas
#> 63                      viviendas
#> 64                      viviendas
#> 65                        hogares
#> 66                        hogares
#> 67                        hogares
#> 68                        hogares
#> 69                        hogares
#> 70                        hogares
#> 71                        hogares
#> 72                        hogares
#> 73                        hogares
#> 74                        hogares
#> 75                        hogares
#> 76                        hogares
#> 77                        hogares
#> 78                        hogares
#> 79                        hogares
#> 80                       personas
#> 81                       personas
#> 82                       personas
#> 83                       personas
#> 84                       personas
#> 85                       personas
#> 86                       personas
#> 87                       personas
#> 88                       personas
#> 89                       personas
#> 90                       personas
#> 91                       personas
#> 92                       personas
#> 93                       personas
#> 94                       personas
#> 95      personas de 12 años o más
#> 96      personas de 12 años o más
#> 97      personas de 12 años o más
#> 98      personas de 12 años o más
#> 99      personas de 12 años o más
#> 100     personas de 12 años o más
#> 101     personas de 12 años o más
#> 102     personas de 12 años o más
#> 103     personas de 12 años o más
#> 104     personas de 12 años o más
#> 105     personas de 12 años o más
#> 106     personas de 12 años o más
#> 107     personas de 12 años o más
#> 108     personas de 12 años o más
#> 109     personas de 12 años o más
#> 110     personas de 12 años o más
#> 111     personas de 12 años o más
#> 112     personas de 12 años o más
#> 113     personas de 12 años o más
#> 114     personas de 12 años o más
#> 115     personas de 12 años o más
#> 116     personas de 12 años o más
#> 117     personas de 12 años o más
#> 118     personas de 12 años o más
#> 119     personas de 12 años o más
#> 120     personas de 12 años o más
#> 121     personas de 12 años o más
#> 122     personas de 12 años o más
#> 123     personas de 12 años o más
#> 124     personas de 12 años o más
#> 125                     viviendas
#> 126                       hogares
#> 127                      personas
#> 128     personas de 12 años o más
#> 129     personas de 12 años o más
#> 130                     viviendas
#> 131                       hogares
#> 132                      personas
#> 133     personas de 12 años o más
#> 134     personas de 12 años o más
#> 135                     viviendas
#> 136                     viviendas
#> 137                       hogares
#> 138                       hogares
#> 139                      personas
#> 140                      personas
#> 141     personas de 12 años o más
#> 142     personas de 12 años o más
#> 143     personas de 12 años o más
#> 144     personas de 12 años o más
#> 145                     viviendas
#> 146                     viviendas
#> 147                     viviendas
#> 148                     viviendas
#> 149                       hogares
#> 150                       hogares
#> 151                       hogares
#> 152                       hogares
#> 153                      personas
#> 154                      personas
#> 155                      personas
#> 156                      personas
#> 157     personas de 12 años o más
#> 158     personas de 12 años o más
#> 159     personas de 12 años o más
#> 160     personas de 12 años o más
#> 161     personas de 12 años o más
#> 162     personas de 12 años o más
#> 163     personas de 12 años o más
#> 164     personas de 12 años o más
#> 165                     viviendas
#> 166                     viviendas
#> 167                     viviendas
#> 168                       hogares
#> 169                       hogares
#> 170                       hogares
#> 171                      personas
#> 172                      personas
#> 173                      personas
#> 174     personas de 18 años o más
#> 175     personas de 18 años o más
#> 176     personas de 18 años o más
#> 177     personas de 18 años o más
#> 178     personas de 18 años o más
#> 179     personas de 18 años o más
#> 180                       delitos
#> 181                       delitos
#> 182                       delitos
#> 183                       hogares
#> 184                       hogares
#> 185                       hogares
#> 186                       hogares
#> 187                       hogares
#> 188                       hogares
#> 189                      personas
#> 190                      personas
#> 191                      personas
#> 192                      personas
#> 193                      personas
#> 194                      personas
#> 195                     viviendas
#> 196                      personas
#> 197                     embarazos
#> 198                       hogares
#> 199     migrantes internacionales
#> 200       mujeres de 15 a 54 años
#> 201       mujeres de 15 a 54 años
#> 202                      personas
#> 203                     viviendas
#> 204                     embarazos
#> 205                       hogares
#> 206     migrantes internacionales
#> 207       mujeres de 15 a 54 años
#> 208       mujeres de 15 a 54 años
#> 209                      personas
#> 210                     viviendas
#> 211                     embarazos
#> 212                       hogares
#> 213     migrantes internacionales
#> 214       mujeres de 15 a 54 años
#> 215       mujeres de 15 a 54 años
#> 216                      personas
#> 217                     viviendas
#> 218 personas del grupo de estudio
#> 219 personas del grupo de estudio
#> 220 personas del grupo de estudio
#> 221 personas del grupo de estudio
#> 222 personas del grupo de estudio
#> 223                       hogares
#> 224 personas del grupo de estudio
#> 225 personas del grupo de estudio
#> 226 personas del grupo de estudio
#> 227 personas del grupo de estudio
#> 228 personas del grupo de estudio
#> 229 personas del grupo de estudio
#> 230                      personas
#> 231                     viviendas
#> 232 personas del grupo de estudio
#> 233 personas del grupo de estudio
#> 234 personas del grupo de estudio
#> 235 personas del grupo de estudio
#> 236 personas del grupo de estudio
#> 237 personas del grupo de estudio
#> 238 personas del grupo de estudio
#> 239 personas del grupo de estudio
#> 240 personas del grupo de estudio
#> 241 personas del grupo de estudio
#> 242 personas del grupo de estudio
#> 243 personas del grupo de estudio
#> 244 personas del grupo de estudio
#> 245 personas del grupo de estudio
#> 246                      personas
#> 247                     viviendas
#> 248             personas elegidas
#> 249                     viviendas
#> 250                      personas
#> 251         hogares unipersonales
#> 252                       hogares
#> 253             personas elegidas
#> 254             personas elegidas
#> 255                     viviendas
#> 256             personas elegidas
#> 257                       hogares
#> 258                      personas
#> 259                     viviendas
#> 260             personas elegidas
#> 261                       hogares
#> 262                      personas
#> 263                     viviendas
#> 264     personas de 18 años o más
#> 265                      personas
#> 266          trámites o servicios
#> 267          trámites o servicios
#> 268     personas de 18 años o más
#> 269                      personas
#> 270     personas de 18 años o más
#> 271          trámites o servicios
#> 272          trámites o servicios
#> 273          trámites o servicios
#> 274     personas de 18 años o más
#> 275                      personas
#> 276     personas de 18 años o más
#> 277          trámites o servicios
#> 278          trámites o servicios
#> 279          trámites o servicios
#> 280     personas de 18 años o más
#> 281                      personas
#> 282     personas de 18 años o más
#> 283          trámites o servicios
#> 284          trámites o servicios
#> 285          trámites o servicios
#> 286     personas de 18 años o más
#> 287                      personas
#> 288     personas de 18 años o más
#> 289          trámites o servicios
#> 290          trámites o servicios
#> 291          trámites o servicios
#> 292     personas de 18 años o más
#> 293                      personas
#> 294     personas de 18 años o más
#> 295          trámites o servicios
#> 296          trámites o servicios
#> 297          trámites o servicios
#> 298                      personas
#> 299             personas elegidas
#> 300             personas elegidas
#> 301             personas elegidas
#> 302                     viviendas
#> 303      mujeres de 15 años o más
#> 304      mujeres de 15 años o más
#> 305      mujeres de 15 años o más
#> 306      mujeres de 15 años o más
#> 307      mujeres de 15 años o más
#> 308      mujeres de 15 años o más
#> 309      mujeres de 15 años o más
#> 310      mujeres de 15 años o más
#> 311      mujeres de 15 años o más
#> 312      mujeres de 15 años o más
#> 313      mujeres de 15 años o más
#> 314      mujeres de 15 años o más
#> 315      mujeres de 15 años o más
#> 316      mujeres de 15 años o más
#> 317      mujeres de 15 años o más
#> 318      mujeres de 15 años o más
#> 319      mujeres de 15 años o más
#> 320      mujeres de 15 años o más
#> 321      mujeres de 15 años o más
#> 322      mujeres de 15 años o más
#> 323      mujeres de 15 años o más
#> 324      mujeres de 15 años o más
#> 325      mujeres de 15 años o más
#> 326      mujeres de 15 años o más
#> 327                      personas
#> 328                     viviendas
#> 329      mujeres de 15 años o más
#> 330      mujeres de 15 años o más
#> 331      mujeres de 15 años o más
#> 332      mujeres de 15 años o más
#> 333      mujeres de 15 años o más
#> 334      mujeres de 15 años o más
#> 335      mujeres de 15 años o más
#> 336      mujeres de 15 años o más
#> 337      mujeres de 15 años o más
#> 338      mujeres de 15 años o más
#> 339      mujeres de 15 años o más
#> 340      mujeres de 15 años o más
#> 341      mujeres de 15 años o más
#> 342      mujeres de 15 años o más
#> 343      mujeres de 15 años o más
#> 344      mujeres de 15 años o más
#> 345      mujeres de 15 años o más
#> 346      mujeres de 15 años o más
#> 347      mujeres de 15 años o más
#> 348      mujeres de 15 años o más
#> 349      mujeres de 15 años o más
#> 350      mujeres de 15 años o más
#> 351      mujeres de 15 años o más
#> 352      mujeres de 15 años o más
#> 353      mujeres de 15 años o más
#> 354      mujeres de 15 años o más
#> 355                      personas
#> 356                     viviendas
#> 357                       hogares
#> 358                      personas
#> 359      personas de 6 años o más
#> 360                     viviendas
#> 361                       hogares
#> 362                      personas
#> 363      personas de 6 años o más
#> 364                     viviendas
#> 365                       hogares
#> 366                      personas
#> 367      personas de 6 años o más
#> 368      personas de 6 años o más
#> 369                     viviendas
#> 370                       hogares
#> 371                      personas
#> 372      personas de 6 años o más
#> 373      personas de 6 años o más
#> 374                     viviendas
#> 375                       hogares
#> 376                      personas
#> 377      personas de 6 años o más
#> 378      personas de 6 años o más
#> 379                     viviendas
#> 380                       hogares
#> 381                      personas
#> 382      personas de 6 años o más
#> 383      personas de 6 años o más
#> 384                     viviendas
#> 385                       hogares
#> 386                      personas
#> 387      personas de 6 años o más
#> 388      personas de 6 años o más
#> 389                     viviendas
#> 390                       hogares
#> 391                      personas
#> 392      personas de 6 años o más
#> 393      personas de 6 años o más
#> 394                     viviendas
#> 395             personas elegidas
#> 396             personas elegidas
#> 397                      personas
#> 398                     viviendas
#> 399                       hogares
#> 400             personas elegidas
#> 401                      personas
#> 402                     viviendas
#> 403                       hogares
#> 404             personas elegidas
#> 405                      personas
#> 406                     viviendas
#> 407                       hogares
#> 408             personas elegidas
#> 409                      personas
#> 410                     viviendas
#> 411     personas de 18 años o más
#> 412                      personas
#> 413                     viviendas
#> 414     personas de 18 años o más
#> 415                      personas
#> 416                     viviendas
#> 417     personas de 18 años o más
#> 418                      personas
#> 419                     viviendas
#> 420     personas de 18 años o más
#> 421                      personas
#> 422                     viviendas
#> 423     personas de 18 años o más
#> 424                      personas
#> 425                     viviendas
#> 426     personas de 18 años o más
#> 427                      personas
#> 428                     viviendas
#> 429     personas de 18 años o más
#> 430                      personas
#> 431                     viviendas
#> 432     personas de 18 años o más
#> 433                      personas
#> 434                     viviendas
#> 435     personas de 18 años o más
#> 436                      personas
#> 437                     viviendas
#> 438     personas de 18 años o más
#> 439     personas de 18 años o más
#> 440                      personas
#> 441                     viviendas
#> 442     personas de 18 años o más
#> 443                      personas
#> 444                     viviendas
#> 445     personas de 18 años o más
#> 446                      personas
#> 447                     viviendas
#> 448     personas de 18 años o más
#> 449                      personas
#> 450                     viviendas
#> 451     personas de 18 años o más
#> 452                      personas
#> 453                     viviendas
#> 454     personas de 18 años o más
#> 455                      personas
#> 456                     viviendas
#> 457     personas de 18 años o más
#> 458                      personas
#> 459                     viviendas
#> 460     personas de 18 años o más
#> 461                      personas
#> 462                     viviendas
#> 463     personas de 18 años o más
#> 464                      personas
#> 465                     viviendas
#> 466     personas de 18 años o más
#> 467                      personas
#> 468                     viviendas
#> 469     personas de 18 años o más
#> 470                      personas
#> 471                     viviendas
#> 472     personas de 18 años o más
#> 473                      personas
#> 474                     viviendas
#> 475     personas de 18 años o más
#> 476                      personas
#> 477                     viviendas
#> 478     personas de 18 años o más
#> 479                      personas
#> 480                     viviendas
#> 481     personas de 18 años o más
#> 482                      personas
#> 483                     viviendas
#> 484     personas de 18 años o más
#> 485                      personas
#> 486                     viviendas
#> 487     personas de 18 años o más
#> 488                      personas
#> 489                     viviendas
#> 490     personas de 18 años o más
#> 491                      personas
#> 492                     viviendas
#> 493     personas de 18 años o más
#> 494                      personas
#> 495                     viviendas
#> 496     personas de 18 años o más
#> 497                      personas
#> 498                     viviendas
#> 499     personas de 18 años o más
#> 500                      personas
#> 501                     viviendas
#> 502     personas de 18 años o más
#> 503                      personas
#> 504                     viviendas
#> 505     personas de 18 años o más
#> 506                      personas
#> 507                     viviendas
#> 508     personas de 18 años o más
#> 509                      personas
#> 510                     viviendas
#> 511     personas de 18 años o más
#> 512                      personas
#> 513                     viviendas
#> 514             personas elegidas
#> 515                       hogares
#> 516                      personas
#> 517                     viviendas
#> 518             personas elegidas
#> 519             personas elegidas
#> 520             personas elegidas
#> 521             personas elegidas
#> 522                       hogares
#> 523                      personas
#> 524                     viviendas
#> 525                       hogares
#> 526             personas elegidas
#> 527                      personas
#> 528                     viviendas
#> 529                       hogares
#> 530             personas elegidas
#> 531                      personas
#> 532             personas elegidas
#> 533                     viviendas
#> 534                       hogares
#> 535                       delitos
#> 536     personas de 18 años o más
#> 537     personas de 18 años o más
#> 538                      personas
#> 539                     viviendas
#> 540                       hogares
#> 541                       delitos
#> 542     personas de 18 años o más
#> 543     personas de 18 años o más
#> 544                      personas
#> 545                     viviendas
#> 546                       hogares
#> 547                       delitos
#> 548     personas de 18 años o más
#> 549     personas de 18 años o más
#> 550                      personas
#> 551                     viviendas
#> 552                       hogares
#> 553                       delitos
#> 554     personas de 18 años o más
#> 555     personas de 18 años o más
#> 556                      personas
#> 557                     viviendas
#> 558                       hogares
#> 559                       delitos
#> 560     personas de 18 años o más
#> 561     personas de 18 años o más
#> 562                      personas
#> 563                     viviendas
#> 564                       hogares
#> 565                       delitos
#> 566     personas de 18 años o más
#> 567     personas de 18 años o más
#> 568                      personas
#> 569                     viviendas
#> 570                       hogares
#> 571                       delitos
#> 572     personas de 18 años o más
#> 573     personas de 18 años o más
#> 574                      personas
#> 575                     viviendas
#> 576                       hogares
#> 577                       delitos
#> 578     personas de 18 años o más
#> 579     personas de 18 años o más
#> 580                      personas
#> 581                     viviendas
#> 582                       hogares
#> 583                       delitos
#> 584     personas de 18 años o más
#> 585     personas de 18 años o más
#> 586                      personas
#> 587                     viviendas
#> 588             personas elegidas
#> 589             personas elegidas
#> 590             personas elegidas
#> 591             personas elegidas
#> 592                      personas
#> 593                     viviendas
#> 594             personas elegidas
#> 595             personas elegidas
#> 596             personas elegidas
#> 597             personas elegidas
#> 598                      personas
#> 599                     viviendas
#>                                             llaves diseno     upm   estrato
#> 1                                         folioviv   TRUE     upm   est_dis
#> 2                                         folioviv   TRUE     upm   est_dis
#> 3                                         folioviv   TRUE     upm   est_dis
#> 4                                         folioviv   TRUE     upm   est_dis
#> 5                                         folioviv   TRUE     upm   est_dis
#> 6                               folioviv, foliohog  FALSE    <NA>      <NA>
#> 7                               folioviv, foliohog  FALSE    <NA>      <NA>
#> 8                               folioviv, foliohog  FALSE    <NA>      <NA>
#> 9                               folioviv, foliohog  FALSE    <NA>      <NA>
#> 10                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 11                              folioviv, foliohog   TRUE     upm   est_dis
#> 12                              folioviv, foliohog   TRUE     upm   est_dis
#> 13                              folioviv, foliohog   TRUE     upm   est_dis
#> 14                              folioviv, foliohog   TRUE     upm   est_dis
#> 15                              folioviv, foliohog   TRUE     upm   est_dis
#> 16                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 17                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 18                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 19                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 20                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 21                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 22                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 23                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 24                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 25                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 26                              folioviv, foliohog   TRUE     upm   est_dis
#> 27                              folioviv, foliohog   TRUE     upm   est_dis
#> 28                              folioviv, foliohog   TRUE     upm   est_dis
#> 29                              folioviv, foliohog   TRUE     upm   est_dis
#> 30                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 31                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 32                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 33                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 34                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 35                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 36                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 37                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 38                              folioviv, foliohog   TRUE     upm   est_dis
#> 39                              folioviv, foliohog   TRUE     upm   est_dis
#> 40                              folioviv, foliohog   TRUE     upm   est_dis
#> 41                              folioviv, foliohog   TRUE     upm   est_dis
#> 42                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 43                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 44                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 45                              folioviv, foliohog  FALSE    <NA>      <NA>
#> 46                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 47                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 48                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 49                      folioviv, foliohog, numren  FALSE    <NA>      <NA>
#> 50                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 51                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 52                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 53                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 54                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 55                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 56                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 57                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 58                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 59                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 60                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 61                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 62                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 63                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 64                           cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 65             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 66             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 67             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 68             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 69             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 70             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 71             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 72             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 73             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 74             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 75             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 76             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 77             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 78             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 79             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 80      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 81      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 82      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 83      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 84      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 85      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 86      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 87      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 88      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 89      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 90      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 91      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 92      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 93      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 94      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 95      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 96      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 97      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 98      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 99      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 100     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 101     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 102     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 103     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 104     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 105     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 106     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 107     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 108     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 109     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 110     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 111     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 112     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 113     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 114     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 115     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 116     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 117     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 118     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 119     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 120     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 121     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 122     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 123     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 124     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 125                          cd_a, ent, con, v_sel   TRUE     upm     est_d
#> 126            cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm     est_d
#> 127     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm     est_d
#> 128     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 129     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 130                          cd_a, ent, con, v_sel   TRUE     upm est_d_tri
#> 131            cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 132     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 133     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 134     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 135                          cd_a, ent, con, v_sel   TRUE     upm est_d_tri
#> 136                          cd_a, ent, con, v_sel   TRUE     upm est_d_tri
#> 137            cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 138            cd_a, ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 139     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 140     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 141     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 142     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 143     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 144     cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 145                      cd_a, cve_ent, con, v_sel   TRUE     upm est_d_tri
#> 146                      cd_a, cve_ent, con, v_sel   TRUE     upm est_d_tri
#> 147                      cd_a, cve_ent, con, v_sel   TRUE     upm est_d_tri
#> 148                      cd_a, cve_ent, con, v_sel   TRUE     upm est_d_tri
#> 149        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 150        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 151        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 152        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE     upm est_d_tri
#> 153 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 154 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 155 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 156 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE     upm est_d_tri
#> 157 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 158 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 159 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 160 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 161 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 162 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 163 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 164 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE    <NA>      <NA>
#> 165                                         id_viv  FALSE    <NA>      <NA>
#> 166                                         id_viv  FALSE    <NA>      <NA>
#> 167                                         id_viv  FALSE    <NA>      <NA>
#> 168                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 169                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 170                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 171                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 172                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 173                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 174                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 175                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 176                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 177                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 178                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 179                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 180                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 181                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 182                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 183                                        folio_i   TRUE     upm   est_sel
#> 184                                        folio_i   TRUE     upm   est_sel
#> 185                                        folio_i   TRUE     upm   est_sel
#> 186                                        folio_i   TRUE     upm   est_sel
#> 187                                        folio_i   TRUE     upm   est_sel
#> 188                                        folio_i   TRUE     upm   est_sel
#> 189                             folio_i, folio_int   TRUE     upm   est_sel
#> 190                             folio_i, folio_int   TRUE     upm   est_sel
#> 191                             folio_i, folio_int   TRUE     upm   est_sel
#> 192                             folio_i, folio_int   TRUE     upm   est_sel
#> 193                             folio_i, folio_int   TRUE     upm   est_sel
#> 194                             folio_i, folio_int   TRUE     upm   est_sel
#> 195                                         id_viv   TRUE     upm   estrato
#> 196                             id_viv, id_persona   TRUE     upm   estrato
#> 197        control, viv_sel, hogar, n_ren, renglon   TRUE upm_dis   est_dis
#> 198                        control, viv_sel, hogar   TRUE upm_dis   est_dis
#> 199                 control, viv_sel, hogar, n_mig   TRUE upm_dis   est_dis
#> 200                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 201                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 202                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 203                               control, viv_sel   TRUE upm_dis   est_dis
#> 204            upm, viv_sel, hogar, n_ren, renglon   TRUE upm_dis   est_dis
#> 205                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 206                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 207                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 208                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 209                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 210                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 211            upm, viv_sel, hogar, n_ren, renglon   TRUE upm_dis   est_dis
#> 212                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 213                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 214                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 215                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 216                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 217                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 218                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 219                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 220                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 221                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 222                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 223                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 224                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 225                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 226                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 227                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 228                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 229                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 230                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 231                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 232                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 233                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 234                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 235                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 236                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 237                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 238                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 239                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 240                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 241                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 242                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 243                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 244                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 245                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 246                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 247                                         id_viv   TRUE upm_dis   est_dis
#> 248                                   folio, n_ren  FALSE    <NA>      <NA>
#> 249                                          folio  FALSE    <NA>      <NA>
#> 250                   llaveviv, llavehog, llavesde   TRUE upm_dis   est_dis
#> 251                   llaveviv, llavehog, llavemod   TRUE upm_dis   est_dis
#> 252                             llaveviv, llavehog   TRUE upm_dis   est_dis
#> 253                   llaveviv, llavehog, llavemod   TRUE upm_dis   est_dis
#> 254                   llaveviv, llavehog, llavemod   TRUE upm_dis   est_dis
#> 255                                       llaveviv   TRUE upm_dis   est_dis
#> 256                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 257                          folio, viv_sel, hogar   TRUE upm_dis   est_dis
#> 258                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 259                                 folio, viv_sel   TRUE upm_dis   est_dis
#> 260                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 261                          folio, viv_sel, hogar   TRUE upm_dis   est_dis
#> 262                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 263                                 folio, viv_sel   TRUE upm_dis   est_dis
#> 264                                     upm, v_sel   TRUE upm_dis   est_dis
#> 265                              upm, v_sel, n_ren  FALSE    <NA>      <NA>
#> 266                              upm, v_sel, n_tra   TRUE upm_dis   est_dis
#> 267                       upm, v_sel, n_tra, u_eve   TRUE upm_dis   est_dis
#> 268                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 269                                 id_viv, id_per  FALSE    <NA>      <NA>
#> 270                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 271                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 272                id_viv, id_per, id_tra, nt_tipo   TRUE upm_dis   est_dis
#> 273                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 274                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 275                                 id_viv, id_per  FALSE    <NA>      <NA>
#> 276                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 277                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 278                id_viv, id_per, id_tra, nt_tipo   TRUE upm_dis   est_dis
#> 279                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 280                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 281                                 id_viv, id_per  FALSE    <NA>      <NA>
#> 282                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 283                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 284                id_viv, id_per, id_tra, nt_tipo   TRUE upm_dis   est_dis
#> 285                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 286                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 287                                 id_viv, id_per  FALSE    <NA>      <NA>
#> 288                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 289                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 290                id_viv, id_per, id_tra, nt_tipo   TRUE upm_dis   est_dis
#> 291                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 292                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 293                                 id_viv, id_per  FALSE    <NA>      <NA>
#> 294                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 295                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 296                id_viv, id_per, id_tra, nt_tipo   TRUE upm_dis   est_dis
#> 297                         id_viv, id_per, id_tra   TRUE upm_dis   est_dis
#> 298                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 299                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 300                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 301                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 302                                         id_viv   TRUE upm_dis   est_dis
#> 303                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 304                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 305                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 306                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 307                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 308                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 309                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 310                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 311                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 312                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 313                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 314                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 315                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 316                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 317                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 318                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 319                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 320                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 321                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 322                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 323                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 324                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 325                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 326                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 327                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 328                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 329                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 330                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 331                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 332                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 333                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 334                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 335                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 336                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 337                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 338                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 339                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 340                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 341                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 342                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 343                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 344                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 345                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 346                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 347                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 348                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 349                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 350                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 351                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 352                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 353                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 354                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 355                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 356                                         id_viv   TRUE upm_dis   est_dis
#> 357                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 358                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 359                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 360                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 361                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 362                    upm, viv_sel, hogar, numren   TRUE upm_dis   est_dis
#> 363                    upm, viv_sel, hogar, numren   TRUE upm_dis   est_dis
#> 364                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 365                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 366                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 367                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 368                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 369                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 370                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 371                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 372                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 373                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 374                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 375                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 376                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 377                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 378                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 379                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 380                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 381                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 382                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 383                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 384                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 385                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 386                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 387                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 388                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 389                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 390                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 391                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 392                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 393                   upm, viv_sel, hogar, num_ren   TRUE upm_dis   est_dis
#> 394                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 395                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 396                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 397                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 398                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 399                          folio, viv_sel, hogar   TRUE upm_dis   est_dis
#> 400                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 401                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 402                                 folio, viv_sel   TRUE upm_dis   est_dis
#> 403                          folio, viv_sel, hogar   TRUE upm_dis   est_dis
#> 404                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 405                   folio, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 406                                 folio, viv_sel   TRUE upm_dis   est_dis
#> 407                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 408                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 409                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 410                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 411                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 412                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 413                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 414                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 415                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 416                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 417                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 418                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 419                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 420                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 421                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 422                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 423                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 424                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 425                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 426                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 427                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 428                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 429                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 430                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 431                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 432                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 433                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 434                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 435                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 436                            upm, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 437                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 438                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 439                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 440                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 441                                         id_viv   TRUE upm_dis   est_dis
#> 442                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 443                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 444                                         id_viv   TRUE upm_dis   est_dis
#> 445                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 446                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 447                                         id_viv   TRUE upm_dis   est_dis
#> 448                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 449                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 450                                         id_viv   TRUE upm_dis   est_dis
#> 451                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 452                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 453                                         id_viv   TRUE upm_dis   est_dis
#> 454                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 455                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 456                                         id_viv   TRUE upm_dis   est_dis
#> 457                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 458                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 459                                         id_viv   TRUE upm_dis   est_dis
#> 460                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 461                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 462                                         id_viv   TRUE upm_dis   est_dis
#> 463                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 464                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 465                                         id_viv   TRUE upm_dis   est_dis
#> 466                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 467                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 468                                         id_viv   TRUE upm_dis   est_dis
#> 469                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 470                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 471                                         id_viv   TRUE upm_dis   est_dis
#> 472                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 473                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 474                                         id_viv   TRUE upm_dis   est_dis
#> 475                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 476                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 477                                         id_viv   TRUE upm_dis   est_dis
#> 478                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 479                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 480                                         id_viv   TRUE upm_dis   est_dis
#> 481                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 482                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 483                                         id_viv   TRUE upm_dis   est_dis
#> 484                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 485                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 486                                         id_viv   TRUE upm_dis   est_dis
#> 487                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 488                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 489                                         id_viv   TRUE upm_dis   est_dis
#> 490                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 491                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 492                                         id_viv   TRUE upm_dis   est_dis
#> 493                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 494                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 495                                         id_viv   TRUE upm_dis   est_dis
#> 496                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 497                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 498                                         id_viv   TRUE upm_dis   est_dis
#> 499                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 500                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 501                                         id_viv   TRUE upm_dis   est_dis
#> 502                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 503                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 504                                         id_viv   TRUE upm_dis   est_dis
#> 505                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 506                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 507                                         id_viv   TRUE upm_dis   est_dis
#> 508                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 509                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 510                                         id_viv   TRUE upm_dis   est_dis
#> 511                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 512                                 id_viv, id_per   TRUE upm_dis   est_dis
#> 513                                         id_viv   TRUE upm_dis   est_dis
#> 514                  ent, con, v_sel, n_hog, n_ren   TRUE     upm     est_d
#> 515                         ent, con, v_sel, n_hog   TRUE     upm     est_d
#> 516                  ent, con, v_sel, n_hog, n_ren   TRUE     upm     est_d
#> 517                                ent, con, v_sel   TRUE     upm     est_d
#> 518  ent, con, upm, n_pro_viv, v_sel, n_hog, n_ren   TRUE upm_dis     est_d
#> 519  ent, con, upm, n_pro_viv, v_sel, n_hog, n_ren   TRUE upm_dis     est_d
#> 520  ent, con, upm, n_pro_viv, v_sel, n_hog, n_ren  FALSE    <NA>      <NA>
#> 521  ent, con, upm, n_pro_viv, v_sel, n_hog, n_ren  FALSE    <NA>      <NA>
#> 522         ent, con, upm, n_pro_viv, v_sel, n_hog   TRUE upm_dis     est_d
#> 523  ent, con, upm, n_pro_viv, v_sel, n_hog, n_ren   TRUE upm_dis     est_d
#> 524                ent, con, upm, n_pro_viv, v_sel   TRUE upm_dis     est_d
#> 525                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 526                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 527                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 528                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 529                        control, viv_sel, hogar   TRUE upm_dis   est_dis
#> 530                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 531                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 532                 control, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 533                               control, viv_sel   TRUE upm_dis   est_dis
#> 534                            upm, viv_sel, hogar  FALSE    <NA>      <NA>
#> 535                    upm, viv_sel, hogar, id_del   TRUE upm_dis   est_dis
#> 536                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 537                            upm, viv_sel, hogar   TRUE upm_dis   est_dis
#> 538                     upm, viv_sel, hogar, n_ren   TRUE upm_dis   est_dis
#> 539                                   upm, viv_sel   TRUE upm_dis   est_dis
#> 540                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 541                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 542                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 543                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 544                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 545                                         id_viv   TRUE upm_dis   est_dis
#> 546                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 547        id_viv, id_hog, id_per, id_del, nd_tipo   TRUE upm_dis   est_dis
#> 548                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 549                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 550                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 551                                         id_viv   TRUE upm_dis   est_dis
#> 552                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 553                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 554                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 555                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 556                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 557                                         id_viv   TRUE upm_dis   est_dis
#> 558                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 559                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 560                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 561                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 562                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 563                                         id_viv   TRUE upm_dis   est_dis
#> 564                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 565                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 566                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 567                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 568                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 569                                         id_viv   TRUE upm_dis   est_dis
#> 570                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 571                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 572                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 573                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 574                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 575                                         id_viv   TRUE upm_dis   est_dis
#> 576                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 577                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 578                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 579                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 580                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 581                                         id_viv   TRUE upm_dis   est_dis
#> 582                                 id_viv, id_hog   TRUE upm_dis   est_dis
#> 583                 id_viv, id_hog, id_per, id_del   TRUE upm_dis   est_dis
#> 584                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 585                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 586                         id_viv, id_hog, id_per   TRUE upm_dis   est_dis
#> 587                                         id_viv   TRUE upm_dis   est_dis
#> 588               folio, entidad, control, viv_sel  FALSE    <NA>      <NA>
#> 589               folio, entidad, control, viv_sel  FALSE    <NA>      <NA>
#> 590                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 591                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 592                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 593                               control, viv_sel   TRUE upm_dis   est_dis
#> 594               folio, entidad, control, viv_sel   TRUE upm_dis   est_dis
#> 595               folio, entidad, control, viv_sel   TRUE upm_dis   est_dis
#> 596                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 597                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 598                        control, viv_sel, n_ren   TRUE upm_dis   est_dis
#> 599                               control, viv_sel   TRUE upm_dis   est_dis
#>         factor
#> 1       factor
#> 2       factor
#> 3       factor
#> 4       factor
#> 5       factor
#> 6         <NA>
#> 7         <NA>
#> 8         <NA>
#> 9         <NA>
#> 10        <NA>
#> 11      factor
#> 12      factor
#> 13      factor
#> 14      factor
#> 15      factor
#> 16        <NA>
#> 17        <NA>
#> 18        <NA>
#> 19        <NA>
#> 20        <NA>
#> 21        <NA>
#> 22        <NA>
#> 23        <NA>
#> 24        <NA>
#> 25        <NA>
#> 26  factor_hog
#> 27  factor_hog
#> 28  factor_hog
#> 29  factor_hog
#> 30        <NA>
#> 31        <NA>
#> 32        <NA>
#> 33        <NA>
#> 34        <NA>
#> 35        <NA>
#> 36        <NA>
#> 37        <NA>
#> 38  factor_hog
#> 39  factor_hog
#> 40  factor_hog
#> 41  factor_hog
#> 42        <NA>
#> 43        <NA>
#> 44        <NA>
#> 45        <NA>
#> 46        <NA>
#> 47        <NA>
#> 48        <NA>
#> 49        <NA>
#> 50         fac
#> 51         fac
#> 52         fac
#> 53         fac
#> 54         fac
#> 55         fac
#> 56         fac
#> 57         fac
#> 58         fac
#> 59         fac
#> 60         fac
#> 61         fac
#> 62         fac
#> 63         fac
#> 64         fac
#> 65         fac
#> 66         fac
#> 67         fac
#> 68         fac
#> 69         fac
#> 70         fac
#> 71         fac
#> 72         fac
#> 73         fac
#> 74         fac
#> 75         fac
#> 76         fac
#> 77         fac
#> 78         fac
#> 79         fac
#> 80         fac
#> 81         fac
#> 82         fac
#> 83         fac
#> 84         fac
#> 85         fac
#> 86         fac
#> 87         fac
#> 88         fac
#> 89         fac
#> 90         fac
#> 91         fac
#> 92         fac
#> 93         fac
#> 94         fac
#> 95        <NA>
#> 96        <NA>
#> 97        <NA>
#> 98        <NA>
#> 99        <NA>
#> 100       <NA>
#> 101       <NA>
#> 102       <NA>
#> 103       <NA>
#> 104       <NA>
#> 105       <NA>
#> 106       <NA>
#> 107       <NA>
#> 108       <NA>
#> 109       <NA>
#> 110       <NA>
#> 111       <NA>
#> 112       <NA>
#> 113       <NA>
#> 114       <NA>
#> 115       <NA>
#> 116       <NA>
#> 117       <NA>
#> 118       <NA>
#> 119       <NA>
#> 120       <NA>
#> 121       <NA>
#> 122       <NA>
#> 123       <NA>
#> 124       <NA>
#> 125        fac
#> 126        fac
#> 127        fac
#> 128       <NA>
#> 129       <NA>
#> 130    fac_tri
#> 131    fac_tri
#> 132    fac_tri
#> 133       <NA>
#> 134       <NA>
#> 135    fac_tri
#> 136    fac_tri
#> 137    fac_tri
#> 138    fac_tri
#> 139    fac_tri
#> 140    fac_tri
#> 141       <NA>
#> 142       <NA>
#> 143       <NA>
#> 144       <NA>
#> 145    fac_tri
#> 146    fac_tri
#> 147    fac_tri
#> 148    fac_tri
#> 149    fac_tri
#> 150    fac_tri
#> 151    fac_tri
#> 152    fac_tri
#> 153    fac_tri
#> 154    fac_tri
#> 155    fac_tri
#> 156    fac_tri
#> 157       <NA>
#> 158       <NA>
#> 159       <NA>
#> 160       <NA>
#> 161       <NA>
#> 162       <NA>
#> 163       <NA>
#> 164       <NA>
#> 165       <NA>
#> 166       <NA>
#> 167       <NA>
#> 168    fac_hog
#> 169    fac_hog
#> 170    fac_hog
#> 171    fac_hog
#> 172    fac_hog
#> 173    fac_hog
#> 174    fac_ele
#> 175    fac_ele
#> 176    fac_ele
#> 177    fac_ele
#> 178    fac_ele
#> 179    fac_ele
#> 180    fac_del
#> 181    fac_del
#> 182    fac_del
#> 183    ponde_f
#> 184    ponde_f
#> 185    ponde_f
#> 186    ponde_f
#> 187    ponde_f
#> 188    ponde_f
#> 189    ponde_f
#> 190    ponde_f
#> 191    ponde_f
#> 192    ponde_f
#> 193    ponde_f
#> 194    ponde_f
#> 195     factor
#> 196     factor
#> 197    fac_per
#> 198    fac_viv
#> 199    fac_viv
#> 200    fac_per
#> 201    fac_per
#> 202    fac_viv
#> 203    fac_viv
#> 204    fac_per
#> 205    fac_viv
#> 206    fac_viv
#> 207    fac_per
#> 208    fac_per
#> 209    fac_viv
#> 210    fac_viv
#> 211    fac_per
#> 212    fac_viv
#> 213    fac_hog
#> 214    fac_mod
#> 215    fac_mod
#> 216    fac_viv
#> 217    fac_viv
#> 218 factor_per
#> 219 factor_per
#> 220 factor_per
#> 221 factor_per
#> 222 factor_per
#> 223 factor_hog
#> 224 factor_per
#> 225 factor_per
#> 226 factor_per
#> 227 factor_per
#> 228 factor_per
#> 229 factor_per
#> 230     factor
#> 231 factor_viv
#> 232    fac_ado
#> 233    fac_afr
#> 234  fac_afr_v
#> 235    fac_p18
#> 236    fac_dis
#> 237  fac_dis_v
#> 238    fac_ind
#> 239  fac_ind_v
#> 240    fac_may
#> 241    fac_mig
#> 242    fac_muj
#> 243    fac_nin
#> 244    fac_rel
#> 245  fac_rel_v
#> 246    fac_per
#> 247    fac_viv
#> 248       <NA>
#> 249       <NA>
#> 250    fac_hog
#> 251    fac_uni
#> 252    fac_hog
#> 253    fac_ele
#> 254    fac_cui
#> 255    fac_viv
#> 256    fac_ele
#> 257    fac_hog
#> 258    fac_hog
#> 259    fac_viv
#> 260    fac_ele
#> 261    fac_hog
#> 262    fac_hog
#> 263    fac_viv
#> 264    fac_p18
#> 265       <NA>
#> 266    fac_p18
#> 267    fac_tra
#> 268    fac_p18
#> 269       <NA>
#> 270    fac_p18
#> 271    fac_p18
#> 272    fac_tra
#> 273    fac_p18
#> 274    fac_p18
#> 275       <NA>
#> 276    fac_p18
#> 277    fac_p18
#> 278    fac_tra
#> 279    fac_p18
#> 280    fac_p18
#> 281       <NA>
#> 282    fac_p18
#> 283    fac_p18
#> 284    fac_tra
#> 285    fac_p18
#> 286    fac_p18
#> 287       <NA>
#> 288    fac_p18
#> 289    fac_p18
#> 290    fac_tra
#> 291    fac_p18
#> 292    fac_p18
#> 293       <NA>
#> 294    fac_p18
#> 295    fac_p18
#> 296    fac_tra
#> 297    fac_p18
#> 298    fac_viv
#> 299    fac_sel
#> 300    fac_sel
#> 301    fac_sel
#> 302    fac_viv
#> 303    fac_muj
#> 304    fac_muj
#> 305    fac_muj
#> 306    fac_muj
#> 307    fac_muj
#> 308    fac_muj
#> 309    fac_muj
#> 310    fac_muj
#> 311    fac_muj
#> 312    fac_muj
#> 313    fac_muj
#> 314    fac_muj
#> 315    fac_muj
#> 316    fac_muj
#> 317    fac_muj
#> 318    fac_muj
#> 319    fac_muj
#> 320    fac_muj
#> 321    fac_muj
#> 322    fac_muj
#> 323    fac_muj
#> 324    fac_muj
#> 325    fac_muj
#> 326    fac_muj
#> 327    fac_viv
#> 328    fac_viv
#> 329    fac_muj
#> 330    fac_muj
#> 331    fac_muj
#> 332    fac_muj
#> 333    fac_muj
#> 334    fac_muj
#> 335    fac_muj
#> 336    fac_muj
#> 337    fac_muj
#> 338    fac_muj
#> 339    fac_muj
#> 340    fac_muj
#> 341    fac_muj
#> 342    fac_muj
#> 343    fac_muj
#> 344    fac_muj
#> 345    fac_muj
#> 346    fac_muj
#> 347    fac_muj
#> 348    fac_muj
#> 349    fac_muj
#> 350    fac_muj
#> 351    fac_muj
#> 352    fac_muj
#> 353    fac_muj
#> 354    fac_muj
#> 355    fac_viv
#> 356    fac_viv
#> 357    fac_hog
#> 358    fac_hog
#> 359    fac_per
#> 360    fac_viv
#> 361    fac_hog
#> 362    fac_hog
#> 363    fac_per
#> 364    fac_viv
#> 365    fac_hog
#> 366  fac_hogar
#> 367    fac_per
#> 368    fac_per
#> 369    fac_viv
#> 370    fac_hog
#> 371  fac_hogar
#> 372    fac_per
#> 373    fac_per
#> 374    fac_viv
#> 375    fac_hog
#> 376  fac_hogar
#> 377    fac_per
#> 378    fac_per
#> 379    fac_viv
#> 380    fac_hog
#> 381  fac_hogar
#> 382    fac_per
#> 383    fac_per
#> 384    fac_viv
#> 385    fac_hog
#> 386  fac_hogar
#> 387    fac_per
#> 388    fac_per
#> 389    fac_viv
#> 390    fac_hog
#> 391  fac_hogar
#> 392    fac_per
#> 393    fac_per
#> 394    fac_viv
#> 395    fac_per
#> 396    fac_per
#> 397    fac_hog
#> 398    fac_viv
#> 399    fac_hog
#> 400    fac_ele
#> 401    fac_hog
#> 402    fac_viv
#> 403    fac_hog
#> 404    fac_per
#> 405    fac_hog
#> 406    fac_viv
#> 407    fac_hog
#> 408    fac_ele
#> 409    fac_hog
#> 410    fac_viv
#> 411    fac_sel
#> 412    fac_viv
#> 413    fac_viv
#> 414    fac_sel
#> 415    fac_viv
#> 416    fac_viv
#> 417    fac_sel
#> 418    fac_viv
#> 419    fac_viv
#> 420    fac_sel
#> 421    fac_viv
#> 422    fac_viv
#> 423    fac_sel
#> 424    fac_viv
#> 425    fac_viv
#> 426    fac_sel
#> 427    fac_viv
#> 428    fac_viv
#> 429    fac_sel
#> 430    fac_viv
#> 431    fac_viv
#> 432    fac_sel
#> 433    fac_viv
#> 434    fac_viv
#> 435    fac_sel
#> 436    fac_viv
#> 437    fac_viv
#> 438    fac_sel
#> 439    fac_sel
#> 440    fac_viv
#> 441    fac_viv
#> 442    fac_sel
#> 443    fac_viv
#> 444    fac_viv
#> 445    fac_sel
#> 446    fac_viv
#> 447    fac_viv
#> 448    fac_sel
#> 449    fac_viv
#> 450    fac_viv
#> 451    fac_sel
#> 452    fac_viv
#> 453    fac_viv
#> 454    fac_sel
#> 455    fac_viv
#> 456    fac_viv
#> 457    fac_sel
#> 458    fac_viv
#> 459    fac_viv
#> 460    fac_sel
#> 461    fac_viv
#> 462    fac_viv
#> 463    fac_sel
#> 464    fac_viv
#> 465    fac_viv
#> 466    fac_sel
#> 467    fac_viv
#> 468    fac_viv
#> 469    fac_sel
#> 470    fac_viv
#> 471    fac_viv
#> 472    fac_sel
#> 473    fac_viv
#> 474    fac_viv
#> 475    fac_sel
#> 476    fac_viv
#> 477    fac_viv
#> 478    fac_sel
#> 479    fac_viv
#> 480    fac_viv
#> 481    fac_sel
#> 482    fac_viv
#> 483    fac_viv
#> 484    fac_sel
#> 485    fac_viv
#> 486    fac_viv
#> 487    fac_sel
#> 488    fac_viv
#> 489    fac_viv
#> 490    fac_sel
#> 491    fac_viv
#> 492    fac_viv
#> 493    fac_sel
#> 494    fac_viv
#> 495    fac_viv
#> 496    fac_sel
#> 497    fac_viv
#> 498    fac_viv
#> 499    fac_sel
#> 500    fac_viv
#> 501    fac_viv
#> 502    fac_sel
#> 503    fac_viv
#> 504    fac_viv
#> 505    fac_sel
#> 506    fac_viv
#> 507    fac_viv
#> 508    fac_sel
#> 509    fac_viv
#> 510    fac_viv
#> 511    fac_sel
#> 512    fac_viv
#> 513    fac_viv
#> 514     fac_cb
#> 515    fac_hog
#> 516    fac_pob
#> 517    fac_viv
#> 518        fac
#> 519        fac
#> 520       <NA>
#> 521       <NA>
#> 522        fac
#> 523        fac
#> 524        fac
#> 525    fac_hog
#> 526    fac_per
#> 527    fac_hog
#> 528    fac_viv
#> 529    fac_hog
#> 530    fac_per
#> 531    fac_hog
#> 532    fac_per
#> 533    fac_viv
#> 534       <NA>
#> 535    fac_del
#> 536    fac_ele
#> 537    fac_ele
#> 538    fac_hog
#> 539    fac_viv
#> 540    fac_hog
#> 541    fac_del
#> 542    fac_ele
#> 543    fac_ele
#> 544    fac_hog
#> 545    fac_viv
#> 546    fac_hog
#> 547    fac_del
#> 548    fac_ele
#> 549    fac_ele
#> 550    fac_hog
#> 551    fac_viv
#> 552    fac_hog
#> 553    fac_del
#> 554    fac_ele
#> 555    fac_ele
#> 556    fac_hog
#> 557    fac_viv
#> 558    fac_hog
#> 559    fac_del
#> 560    fac_ele
#> 561    fac_ele
#> 562    fac_hog
#> 563    fac_viv
#> 564    fac_hog
#> 565    fac_del
#> 566    fac_ele
#> 567    fac_ele
#> 568    fac_hog
#> 569    fac_viv
#> 570    fac_hog
#> 571    fac_del
#> 572    fac_ele
#> 573    fac_ele
#> 574    fac_hog
#> 575    fac_viv
#> 576    fac_hog
#> 577    fac_del
#> 578    fac_ele
#> 579    fac_ele
#> 580    fac_hog
#> 581    fac_viv
#> 582    fac_hog
#> 583    fac_del
#> 584    fac_ele
#> 585    fac_ele
#> 586    fac_hog
#> 587    fac_viv
#> 588       <NA>
#> 589       <NA>
#> 590    fac_ele
#> 591    fac_ele
#> 592     factor
#> 593    fac_viv
#> 594     factor
#> 595     factor
#> 596    fac_ele
#> 597    fac_ele
#> 598     factor
#> 599    fac_viv
#>                                                                       niveles
#> 1                                      nacional, entidad, tamaño de localidad
#> 2                                      nacional, entidad, tamaño de localidad
#> 3                                      nacional, entidad, tamaño de localidad
#> 4                                      nacional, entidad, tamaño de localidad
#> 5                                      nacional, entidad, tamaño de localidad
#> 6                                      nacional, entidad, tamaño de localidad
#> 7                                      nacional, entidad, tamaño de localidad
#> 8                                      nacional, entidad, tamaño de localidad
#> 9                                      nacional, entidad, tamaño de localidad
#> 10                                     nacional, entidad, tamaño de localidad
#> 11                                     nacional, entidad, tamaño de localidad
#> 12                                     nacional, entidad, tamaño de localidad
#> 13                                     nacional, entidad, tamaño de localidad
#> 14                                     nacional, entidad, tamaño de localidad
#> 15                                     nacional, entidad, tamaño de localidad
#> 16                                     nacional, entidad, tamaño de localidad
#> 17                                     nacional, entidad, tamaño de localidad
#> 18                                     nacional, entidad, tamaño de localidad
#> 19                                     nacional, entidad, tamaño de localidad
#> 20                                     nacional, entidad, tamaño de localidad
#> 21                                     nacional, entidad, tamaño de localidad
#> 22                                     nacional, entidad, tamaño de localidad
#> 23                                     nacional, entidad, tamaño de localidad
#> 24                                     nacional, entidad, tamaño de localidad
#> 25                                     nacional, entidad, tamaño de localidad
#> 26                                     nacional, entidad, tamaño de localidad
#> 27                                     nacional, entidad, tamaño de localidad
#> 28                                     nacional, entidad, tamaño de localidad
#> 29                                     nacional, entidad, tamaño de localidad
#> 30                                     nacional, entidad, tamaño de localidad
#> 31                                     nacional, entidad, tamaño de localidad
#> 32                                     nacional, entidad, tamaño de localidad
#> 33                                     nacional, entidad, tamaño de localidad
#> 34                                     nacional, entidad, tamaño de localidad
#> 35                                     nacional, entidad, tamaño de localidad
#> 36                                     nacional, entidad, tamaño de localidad
#> 37                                     nacional, entidad, tamaño de localidad
#> 38                                     nacional, entidad, tamaño de localidad
#> 39                                     nacional, entidad, tamaño de localidad
#> 40                                     nacional, entidad, tamaño de localidad
#> 41                                     nacional, entidad, tamaño de localidad
#> 42                                     nacional, entidad, tamaño de localidad
#> 43                                     nacional, entidad, tamaño de localidad
#> 44                                     nacional, entidad, tamaño de localidad
#> 45                                     nacional, entidad, tamaño de localidad
#> 46                                     nacional, entidad, tamaño de localidad
#> 47                                     nacional, entidad, tamaño de localidad
#> 48                                     nacional, entidad, tamaño de localidad
#> 49                                     nacional, entidad, tamaño de localidad
#> 50                             nacional, entidad, ciudades autorrepresentadas
#> 51                             nacional, entidad, ciudades autorrepresentadas
#> 52                             nacional, entidad, ciudades autorrepresentadas
#> 53                             nacional, entidad, ciudades autorrepresentadas
#> 54                             nacional, entidad, ciudades autorrepresentadas
#> 55                             nacional, entidad, ciudades autorrepresentadas
#> 56                             nacional, entidad, ciudades autorrepresentadas
#> 57                             nacional, entidad, ciudades autorrepresentadas
#> 58                             nacional, entidad, ciudades autorrepresentadas
#> 59                             nacional, entidad, ciudades autorrepresentadas
#> 60                             nacional, entidad, ciudades autorrepresentadas
#> 61                             nacional, entidad, ciudades autorrepresentadas
#> 62                             nacional, entidad, ciudades autorrepresentadas
#> 63                             nacional, entidad, ciudades autorrepresentadas
#> 64                             nacional, entidad, ciudades autorrepresentadas
#> 65                             nacional, entidad, ciudades autorrepresentadas
#> 66                             nacional, entidad, ciudades autorrepresentadas
#> 67                             nacional, entidad, ciudades autorrepresentadas
#> 68                             nacional, entidad, ciudades autorrepresentadas
#> 69                             nacional, entidad, ciudades autorrepresentadas
#> 70                             nacional, entidad, ciudades autorrepresentadas
#> 71                             nacional, entidad, ciudades autorrepresentadas
#> 72                             nacional, entidad, ciudades autorrepresentadas
#> 73                             nacional, entidad, ciudades autorrepresentadas
#> 74                             nacional, entidad, ciudades autorrepresentadas
#> 75                             nacional, entidad, ciudades autorrepresentadas
#> 76                             nacional, entidad, ciudades autorrepresentadas
#> 77                             nacional, entidad, ciudades autorrepresentadas
#> 78                             nacional, entidad, ciudades autorrepresentadas
#> 79                             nacional, entidad, ciudades autorrepresentadas
#> 80                             nacional, entidad, ciudades autorrepresentadas
#> 81                             nacional, entidad, ciudades autorrepresentadas
#> 82                             nacional, entidad, ciudades autorrepresentadas
#> 83                             nacional, entidad, ciudades autorrepresentadas
#> 84                             nacional, entidad, ciudades autorrepresentadas
#> 85                             nacional, entidad, ciudades autorrepresentadas
#> 86                             nacional, entidad, ciudades autorrepresentadas
#> 87                             nacional, entidad, ciudades autorrepresentadas
#> 88                             nacional, entidad, ciudades autorrepresentadas
#> 89                             nacional, entidad, ciudades autorrepresentadas
#> 90                             nacional, entidad, ciudades autorrepresentadas
#> 91                             nacional, entidad, ciudades autorrepresentadas
#> 92                             nacional, entidad, ciudades autorrepresentadas
#> 93                             nacional, entidad, ciudades autorrepresentadas
#> 94                             nacional, entidad, ciudades autorrepresentadas
#> 95                             nacional, entidad, ciudades autorrepresentadas
#> 96                             nacional, entidad, ciudades autorrepresentadas
#> 97                             nacional, entidad, ciudades autorrepresentadas
#> 98                             nacional, entidad, ciudades autorrepresentadas
#> 99                             nacional, entidad, ciudades autorrepresentadas
#> 100                            nacional, entidad, ciudades autorrepresentadas
#> 101                            nacional, entidad, ciudades autorrepresentadas
#> 102                            nacional, entidad, ciudades autorrepresentadas
#> 103                            nacional, entidad, ciudades autorrepresentadas
#> 104                            nacional, entidad, ciudades autorrepresentadas
#> 105                            nacional, entidad, ciudades autorrepresentadas
#> 106                            nacional, entidad, ciudades autorrepresentadas
#> 107                            nacional, entidad, ciudades autorrepresentadas
#> 108                            nacional, entidad, ciudades autorrepresentadas
#> 109                            nacional, entidad, ciudades autorrepresentadas
#> 110                            nacional, entidad, ciudades autorrepresentadas
#> 111                            nacional, entidad, ciudades autorrepresentadas
#> 112                            nacional, entidad, ciudades autorrepresentadas
#> 113                            nacional, entidad, ciudades autorrepresentadas
#> 114                            nacional, entidad, ciudades autorrepresentadas
#> 115                            nacional, entidad, ciudades autorrepresentadas
#> 116                            nacional, entidad, ciudades autorrepresentadas
#> 117                            nacional, entidad, ciudades autorrepresentadas
#> 118                            nacional, entidad, ciudades autorrepresentadas
#> 119                            nacional, entidad, ciudades autorrepresentadas
#> 120                            nacional, entidad, ciudades autorrepresentadas
#> 121                            nacional, entidad, ciudades autorrepresentadas
#> 122                            nacional, entidad, ciudades autorrepresentadas
#> 123                            nacional, entidad, ciudades autorrepresentadas
#> 124                            nacional, entidad, ciudades autorrepresentadas
#> 125                            nacional, entidad, ciudades autorrepresentadas
#> 126                            nacional, entidad, ciudades autorrepresentadas
#> 127                            nacional, entidad, ciudades autorrepresentadas
#> 128                            nacional, entidad, ciudades autorrepresentadas
#> 129                            nacional, entidad, ciudades autorrepresentadas
#> 130                            nacional, entidad, ciudades autorrepresentadas
#> 131                            nacional, entidad, ciudades autorrepresentadas
#> 132                            nacional, entidad, ciudades autorrepresentadas
#> 133                            nacional, entidad, ciudades autorrepresentadas
#> 134                            nacional, entidad, ciudades autorrepresentadas
#> 135                            nacional, entidad, ciudades autorrepresentadas
#> 136                            nacional, entidad, ciudades autorrepresentadas
#> 137                            nacional, entidad, ciudades autorrepresentadas
#> 138                            nacional, entidad, ciudades autorrepresentadas
#> 139                            nacional, entidad, ciudades autorrepresentadas
#> 140                            nacional, entidad, ciudades autorrepresentadas
#> 141                            nacional, entidad, ciudades autorrepresentadas
#> 142                            nacional, entidad, ciudades autorrepresentadas
#> 143                            nacional, entidad, ciudades autorrepresentadas
#> 144                            nacional, entidad, ciudades autorrepresentadas
#> 145                            nacional, entidad, ciudades autorrepresentadas
#> 146                            nacional, entidad, ciudades autorrepresentadas
#> 147                            nacional, entidad, ciudades autorrepresentadas
#> 148                            nacional, entidad, ciudades autorrepresentadas
#> 149                            nacional, entidad, ciudades autorrepresentadas
#> 150                            nacional, entidad, ciudades autorrepresentadas
#> 151                            nacional, entidad, ciudades autorrepresentadas
#> 152                            nacional, entidad, ciudades autorrepresentadas
#> 153                            nacional, entidad, ciudades autorrepresentadas
#> 154                            nacional, entidad, ciudades autorrepresentadas
#> 155                            nacional, entidad, ciudades autorrepresentadas
#> 156                            nacional, entidad, ciudades autorrepresentadas
#> 157                            nacional, entidad, ciudades autorrepresentadas
#> 158                            nacional, entidad, ciudades autorrepresentadas
#> 159                            nacional, entidad, ciudades autorrepresentadas
#> 160                            nacional, entidad, ciudades autorrepresentadas
#> 161                            nacional, entidad, ciudades autorrepresentadas
#> 162                            nacional, entidad, ciudades autorrepresentadas
#> 163                            nacional, entidad, ciudades autorrepresentadas
#> 164                            nacional, entidad, ciudades autorrepresentadas
#> 165                                     nacional, entidad, área metropolitana
#> 166                                     nacional, entidad, área metropolitana
#> 167                                     nacional, entidad, área metropolitana
#> 168                                     nacional, entidad, área metropolitana
#> 169                                     nacional, entidad, área metropolitana
#> 170                                     nacional, entidad, área metropolitana
#> 171                                     nacional, entidad, área metropolitana
#> 172                                     nacional, entidad, área metropolitana
#> 173                                     nacional, entidad, área metropolitana
#> 174                                     nacional, entidad, área metropolitana
#> 175                                     nacional, entidad, área metropolitana
#> 176                                     nacional, entidad, área metropolitana
#> 177                                     nacional, entidad, área metropolitana
#> 178                                     nacional, entidad, área metropolitana
#> 179                                     nacional, entidad, área metropolitana
#> 180                                     nacional, entidad, área metropolitana
#> 181                                     nacional, entidad, área metropolitana
#> 182                                     nacional, entidad, área metropolitana
#> 183 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 184 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 185 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 186 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 187 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 188 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 189 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 190 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 191 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 192 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 193 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 194 nacional, región, urbano y rural; por entidad, sólo al juntar 2020 a 2024
#> 195                 nacional, entidad, municipio, localidades de 50 mil y más
#> 196                 nacional, entidad, municipio, localidades de 50 mil y más
#> 197                                    nacional, entidad, tamaño de localidad
#> 198                                    nacional, entidad, tamaño de localidad
#> 199                                    nacional, entidad, tamaño de localidad
#> 200                                    nacional, entidad, tamaño de localidad
#> 201                                    nacional, entidad, tamaño de localidad
#> 202                                    nacional, entidad, tamaño de localidad
#> 203                                    nacional, entidad, tamaño de localidad
#> 204                                    nacional, entidad, tamaño de localidad
#> 205                                    nacional, entidad, tamaño de localidad
#> 206                                    nacional, entidad, tamaño de localidad
#> 207                                    nacional, entidad, tamaño de localidad
#> 208                                    nacional, entidad, tamaño de localidad
#> 209                                    nacional, entidad, tamaño de localidad
#> 210                                    nacional, entidad, tamaño de localidad
#> 211                                    nacional, entidad, tamaño de localidad
#> 212                                    nacional, entidad, tamaño de localidad
#> 213                                    nacional, entidad, tamaño de localidad
#> 214                                    nacional, entidad, tamaño de localidad
#> 215                                    nacional, entidad, tamaño de localidad
#> 216                                    nacional, entidad, tamaño de localidad
#> 217                                    nacional, entidad, tamaño de localidad
#> 218                          nacional; por entidad, según el grupo de estudio
#> 219                          nacional; por entidad, según el grupo de estudio
#> 220                          nacional; por entidad, según el grupo de estudio
#> 221                          nacional; por entidad, según el grupo de estudio
#> 222                          nacional; por entidad, según el grupo de estudio
#> 223                          nacional; por entidad, según el grupo de estudio
#> 224                          nacional; por entidad, según el grupo de estudio
#> 225                          nacional; por entidad, según el grupo de estudio
#> 226                          nacional; por entidad, según el grupo de estudio
#> 227                          nacional; por entidad, según el grupo de estudio
#> 228                          nacional; por entidad, según el grupo de estudio
#> 229                          nacional; por entidad, según el grupo de estudio
#> 230                          nacional; por entidad, según el grupo de estudio
#> 231                          nacional; por entidad, según el grupo de estudio
#> 232                          nacional; por entidad, según el grupo de estudio
#> 233                          nacional; por entidad, según el grupo de estudio
#> 234                          nacional; por entidad, según el grupo de estudio
#> 235                          nacional; por entidad, según el grupo de estudio
#> 236                          nacional; por entidad, según el grupo de estudio
#> 237                          nacional; por entidad, según el grupo de estudio
#> 238                          nacional; por entidad, según el grupo de estudio
#> 239                          nacional; por entidad, según el grupo de estudio
#> 240                          nacional; por entidad, según el grupo de estudio
#> 241                          nacional; por entidad, según el grupo de estudio
#> 242                          nacional; por entidad, según el grupo de estudio
#> 243                          nacional; por entidad, según el grupo de estudio
#> 244                          nacional; por entidad, según el grupo de estudio
#> 245                          nacional; por entidad, según el grupo de estudio
#> 246                          nacional; por entidad, según el grupo de estudio
#> 247                          nacional; por entidad, según el grupo de estudio
#> 248                                                                  nacional
#> 249                                                                  nacional
#> 250                                                  nacional, urbano y rural
#> 251                                                  nacional, urbano y rural
#> 252                                                  nacional, urbano y rural
#> 253                                                  nacional, urbano y rural
#> 254                                                  nacional, urbano y rural
#> 255                                                  nacional, urbano y rural
#> 256                                                         nacional, entidad
#> 257                                                         nacional, entidad
#> 258                                                         nacional, entidad
#> 259                                                         nacional, entidad
#> 260                                                         nacional, entidad
#> 261                                                         nacional, entidad
#> 262                                                         nacional, entidad
#> 263                                                         nacional, entidad
#> 264                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 265                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 266                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 267                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 268                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 269                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 270                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 271                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 272                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 273                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 274                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 275                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 276                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 277                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 278                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 279                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 280                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 281                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 282                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 283                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 284                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 285                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 286                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 287                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 288                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 289                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 290                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 291                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 292                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 293                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 294                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 295                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 296                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 297                   nacional urbano y entidad, en ciudades de 100 mil y más
#> 298                                                  nacional, urbano y rural
#> 299                                                  nacional, urbano y rural
#> 300                                                  nacional, urbano y rural
#> 301                                                  nacional, urbano y rural
#> 302                                                  nacional, urbano y rural
#> 303                                         nacional, urbano y rural, entidad
#> 304                                         nacional, urbano y rural, entidad
#> 305                                         nacional, urbano y rural, entidad
#> 306                                         nacional, urbano y rural, entidad
#> 307                                         nacional, urbano y rural, entidad
#> 308                                         nacional, urbano y rural, entidad
#> 309                                         nacional, urbano y rural, entidad
#> 310                                         nacional, urbano y rural, entidad
#> 311                                         nacional, urbano y rural, entidad
#> 312                                         nacional, urbano y rural, entidad
#> 313                                         nacional, urbano y rural, entidad
#> 314                                         nacional, urbano y rural, entidad
#> 315                                         nacional, urbano y rural, entidad
#> 316                                         nacional, urbano y rural, entidad
#> 317                                         nacional, urbano y rural, entidad
#> 318                                         nacional, urbano y rural, entidad
#> 319                                         nacional, urbano y rural, entidad
#> 320                                         nacional, urbano y rural, entidad
#> 321                                         nacional, urbano y rural, entidad
#> 322                                         nacional, urbano y rural, entidad
#> 323                                         nacional, urbano y rural, entidad
#> 324                                         nacional, urbano y rural, entidad
#> 325                                         nacional, urbano y rural, entidad
#> 326                                         nacional, urbano y rural, entidad
#> 327                                         nacional, urbano y rural, entidad
#> 328                                         nacional, urbano y rural, entidad
#> 329                                         nacional, urbano y rural, entidad
#> 330                                         nacional, urbano y rural, entidad
#> 331                                         nacional, urbano y rural, entidad
#> 332                                         nacional, urbano y rural, entidad
#> 333                                         nacional, urbano y rural, entidad
#> 334                                         nacional, urbano y rural, entidad
#> 335                                         nacional, urbano y rural, entidad
#> 336                                         nacional, urbano y rural, entidad
#> 337                                         nacional, urbano y rural, entidad
#> 338                                         nacional, urbano y rural, entidad
#> 339                                         nacional, urbano y rural, entidad
#> 340                                         nacional, urbano y rural, entidad
#> 341                                         nacional, urbano y rural, entidad
#> 342                                         nacional, urbano y rural, entidad
#> 343                                         nacional, urbano y rural, entidad
#> 344                                         nacional, urbano y rural, entidad
#> 345                                         nacional, urbano y rural, entidad
#> 346                                         nacional, urbano y rural, entidad
#> 347                                         nacional, urbano y rural, entidad
#> 348                                         nacional, urbano y rural, entidad
#> 349                                         nacional, urbano y rural, entidad
#> 350                                         nacional, urbano y rural, entidad
#> 351                                         nacional, urbano y rural, entidad
#> 352                                         nacional, urbano y rural, entidad
#> 353                                         nacional, urbano y rural, entidad
#> 354                                         nacional, urbano y rural, entidad
#> 355                                         nacional, urbano y rural, entidad
#> 356                                         nacional, urbano y rural, entidad
#> 357                                         nacional, urbano y rural, entidad
#> 358                                         nacional, urbano y rural, entidad
#> 359                                         nacional, urbano y rural, entidad
#> 360                                         nacional, urbano y rural, entidad
#> 361                                         nacional, urbano y rural, entidad
#> 362                                         nacional, urbano y rural, entidad
#> 363                                         nacional, urbano y rural, entidad
#> 364                                         nacional, urbano y rural, entidad
#> 365                                         nacional, urbano y rural, entidad
#> 366                                         nacional, urbano y rural, entidad
#> 367                                         nacional, urbano y rural, entidad
#> 368                                         nacional, urbano y rural, entidad
#> 369                                         nacional, urbano y rural, entidad
#> 370                                         nacional, urbano y rural, entidad
#> 371                                         nacional, urbano y rural, entidad
#> 372                                         nacional, urbano y rural, entidad
#> 373                                         nacional, urbano y rural, entidad
#> 374                                         nacional, urbano y rural, entidad
#> 375                                         nacional, urbano y rural, entidad
#> 376                                         nacional, urbano y rural, entidad
#> 377                                         nacional, urbano y rural, entidad
#> 378                                         nacional, urbano y rural, entidad
#> 379                                         nacional, urbano y rural, entidad
#> 380                                         nacional, urbano y rural, entidad
#> 381                                         nacional, urbano y rural, entidad
#> 382                                         nacional, urbano y rural, entidad
#> 383                                         nacional, urbano y rural, entidad
#> 384                                         nacional, urbano y rural, entidad
#> 385                                         nacional, urbano y rural, entidad
#> 386                                         nacional, urbano y rural, entidad
#> 387                                         nacional, urbano y rural, entidad
#> 388                                         nacional, urbano y rural, entidad
#> 389                                         nacional, urbano y rural, entidad
#> 390                                         nacional, urbano y rural, entidad
#> 391                                         nacional, urbano y rural, entidad
#> 392                                         nacional, urbano y rural, entidad
#> 393                                         nacional, urbano y rural, entidad
#> 394                                         nacional, urbano y rural, entidad
#> 395                                          nacional, urbano y rural, región
#> 396                                          nacional, urbano y rural, región
#> 397                                          nacional, urbano y rural, región
#> 398                                          nacional, urbano y rural, región
#> 399                                          nacional, urbano y rural, región
#> 400                                          nacional, urbano y rural, región
#> 401                                          nacional, urbano y rural, región
#> 402                                          nacional, urbano y rural, región
#> 403                                          nacional, urbano y rural, región
#> 404                                          nacional, urbano y rural, región
#> 405                                          nacional, urbano y rural, región
#> 406                                          nacional, urbano y rural, región
#> 407                                                         nacional, entidad
#> 408                                                         nacional, entidad
#> 409                                                         nacional, entidad
#> 410                                                         nacional, entidad
#> 411                                      nacional urbano, ciudades de interés
#> 412                                      nacional urbano, ciudades de interés
#> 413                                      nacional urbano, ciudades de interés
#> 414                                      nacional urbano, ciudades de interés
#> 415                                      nacional urbano, ciudades de interés
#> 416                                      nacional urbano, ciudades de interés
#> 417                                      nacional urbano, ciudades de interés
#> 418                                      nacional urbano, ciudades de interés
#> 419                                      nacional urbano, ciudades de interés
#> 420                                      nacional urbano, ciudades de interés
#> 421                                      nacional urbano, ciudades de interés
#> 422                                      nacional urbano, ciudades de interés
#> 423                                      nacional urbano, ciudades de interés
#> 424                                      nacional urbano, ciudades de interés
#> 425                                      nacional urbano, ciudades de interés
#> 426                                      nacional urbano, ciudades de interés
#> 427                                      nacional urbano, ciudades de interés
#> 428                                      nacional urbano, ciudades de interés
#> 429                                      nacional urbano, ciudades de interés
#> 430                                      nacional urbano, ciudades de interés
#> 431                                      nacional urbano, ciudades de interés
#> 432                                      nacional urbano, ciudades de interés
#> 433                                      nacional urbano, ciudades de interés
#> 434                                      nacional urbano, ciudades de interés
#> 435                                      nacional urbano, ciudades de interés
#> 436                                      nacional urbano, ciudades de interés
#> 437                                      nacional urbano, ciudades de interés
#> 438                                      nacional urbano, ciudades de interés
#> 439                                      nacional urbano, ciudades de interés
#> 440                                      nacional urbano, ciudades de interés
#> 441                                      nacional urbano, ciudades de interés
#> 442                                      nacional urbano, ciudades de interés
#> 443                                      nacional urbano, ciudades de interés
#> 444                                      nacional urbano, ciudades de interés
#> 445                                      nacional urbano, ciudades de interés
#> 446                                      nacional urbano, ciudades de interés
#> 447                                      nacional urbano, ciudades de interés
#> 448                                      nacional urbano, ciudades de interés
#> 449                                      nacional urbano, ciudades de interés
#> 450                                      nacional urbano, ciudades de interés
#> 451                                      nacional urbano, ciudades de interés
#> 452                                      nacional urbano, ciudades de interés
#> 453                                      nacional urbano, ciudades de interés
#> 454                                      nacional urbano, ciudades de interés
#> 455                                      nacional urbano, ciudades de interés
#> 456                                      nacional urbano, ciudades de interés
#> 457                                      nacional urbano, ciudades de interés
#> 458                                      nacional urbano, ciudades de interés
#> 459                                      nacional urbano, ciudades de interés
#> 460                                      nacional urbano, ciudades de interés
#> 461                                      nacional urbano, ciudades de interés
#> 462                                      nacional urbano, ciudades de interés
#> 463                                      nacional urbano, ciudades de interés
#> 464                                      nacional urbano, ciudades de interés
#> 465                                      nacional urbano, ciudades de interés
#> 466                                      nacional urbano, ciudades de interés
#> 467                                      nacional urbano, ciudades de interés
#> 468                                      nacional urbano, ciudades de interés
#> 469                                      nacional urbano, ciudades de interés
#> 470                                      nacional urbano, ciudades de interés
#> 471                                      nacional urbano, ciudades de interés
#> 472                                      nacional urbano, ciudades de interés
#> 473                                      nacional urbano, ciudades de interés
#> 474                                      nacional urbano, ciudades de interés
#> 475                                      nacional urbano, ciudades de interés
#> 476                                      nacional urbano, ciudades de interés
#> 477                                      nacional urbano, ciudades de interés
#> 478                                      nacional urbano, ciudades de interés
#> 479                                      nacional urbano, ciudades de interés
#> 480                                      nacional urbano, ciudades de interés
#> 481                                      nacional urbano, ciudades de interés
#> 482                                      nacional urbano, ciudades de interés
#> 483                                      nacional urbano, ciudades de interés
#> 484                                      nacional urbano, ciudades de interés
#> 485                                      nacional urbano, ciudades de interés
#> 486                                      nacional urbano, ciudades de interés
#> 487                                      nacional urbano, ciudades de interés
#> 488                                      nacional urbano, ciudades de interés
#> 489                                      nacional urbano, ciudades de interés
#> 490                                      nacional urbano, ciudades de interés
#> 491                                      nacional urbano, ciudades de interés
#> 492                                      nacional urbano, ciudades de interés
#> 493                                      nacional urbano, ciudades de interés
#> 494                                      nacional urbano, ciudades de interés
#> 495                                      nacional urbano, ciudades de interés
#> 496                                      nacional urbano, ciudades de interés
#> 497                                      nacional urbano, ciudades de interés
#> 498                                      nacional urbano, ciudades de interés
#> 499                                      nacional urbano, ciudades de interés
#> 500                                      nacional urbano, ciudades de interés
#> 501                                      nacional urbano, ciudades de interés
#> 502                                      nacional urbano, ciudades de interés
#> 503                                      nacional urbano, ciudades de interés
#> 504                                      nacional urbano, ciudades de interés
#> 505                                      nacional urbano, ciudades de interés
#> 506                                      nacional urbano, ciudades de interés
#> 507                                      nacional urbano, ciudades de interés
#> 508                                      nacional urbano, ciudades de interés
#> 509                                      nacional urbano, ciudades de interés
#> 510                                      nacional urbano, ciudades de interés
#> 511                                      nacional urbano, ciudades de interés
#> 512                                      nacional urbano, ciudades de interés
#> 513                                      nacional urbano, ciudades de interés
#> 514                                                         nacional, entidad
#> 515                                                         nacional, entidad
#> 516                                                         nacional, entidad
#> 517                                                         nacional, entidad
#> 518                                                         nacional, entidad
#> 519                                                         nacional, entidad
#> 520                                                         nacional, entidad
#> 521                                                         nacional, entidad
#> 522                                                         nacional, entidad
#> 523                                                         nacional, entidad
#> 524                                                         nacional, entidad
#> 525                                                         nacional, entidad
#> 526                                                         nacional, entidad
#> 527                                                         nacional, entidad
#> 528                                                         nacional, entidad
#> 529                                                         nacional, entidad
#> 530                                                         nacional, entidad
#> 531                                                         nacional, entidad
#> 532                                                         nacional, entidad
#> 533                                                         nacional, entidad
#> 534                                     nacional, entidad, área metropolitana
#> 535                                     nacional, entidad, área metropolitana
#> 536                                     nacional, entidad, área metropolitana
#> 537                                     nacional, entidad, área metropolitana
#> 538                                     nacional, entidad, área metropolitana
#> 539                                     nacional, entidad, área metropolitana
#> 540                                     nacional, entidad, área metropolitana
#> 541                                     nacional, entidad, área metropolitana
#> 542                                     nacional, entidad, área metropolitana
#> 543                                     nacional, entidad, área metropolitana
#> 544                                     nacional, entidad, área metropolitana
#> 545                                     nacional, entidad, área metropolitana
#> 546                                     nacional, entidad, área metropolitana
#> 547                                     nacional, entidad, área metropolitana
#> 548                                     nacional, entidad, área metropolitana
#> 549                                     nacional, entidad, área metropolitana
#> 550                                     nacional, entidad, área metropolitana
#> 551                                     nacional, entidad, área metropolitana
#> 552                                     nacional, entidad, área metropolitana
#> 553                                     nacional, entidad, área metropolitana
#> 554                                     nacional, entidad, área metropolitana
#> 555                                     nacional, entidad, área metropolitana
#> 556                                     nacional, entidad, área metropolitana
#> 557                                     nacional, entidad, área metropolitana
#> 558                                     nacional, entidad, área metropolitana
#> 559                                     nacional, entidad, área metropolitana
#> 560                                     nacional, entidad, área metropolitana
#> 561                                     nacional, entidad, área metropolitana
#> 562                                     nacional, entidad, área metropolitana
#> 563                                     nacional, entidad, área metropolitana
#> 564                                     nacional, entidad, área metropolitana
#> 565                                     nacional, entidad, área metropolitana
#> 566                                     nacional, entidad, área metropolitana
#> 567                                     nacional, entidad, área metropolitana
#> 568                                     nacional, entidad, área metropolitana
#> 569                                     nacional, entidad, área metropolitana
#> 570                                     nacional, entidad, área metropolitana
#> 571                                     nacional, entidad, área metropolitana
#> 572                                     nacional, entidad, área metropolitana
#> 573                                     nacional, entidad, área metropolitana
#> 574                                     nacional, entidad, área metropolitana
#> 575                                     nacional, entidad, área metropolitana
#> 576                                     nacional, entidad, área metropolitana
#> 577                                     nacional, entidad, área metropolitana
#> 578                                     nacional, entidad, área metropolitana
#> 579                                     nacional, entidad, área metropolitana
#> 580                                     nacional, entidad, área metropolitana
#> 581                                     nacional, entidad, área metropolitana
#> 582                                     nacional, entidad, área metropolitana
#> 583                                     nacional, entidad, área metropolitana
#> 584                                     nacional, entidad, área metropolitana
#> 585                                     nacional, entidad, área metropolitana
#> 586                                     nacional, entidad, área metropolitana
#> 587                                     nacional, entidad, área metropolitana
#> 588                             nacional urbano, 32 ciudades de 100 mil y más
#> 589                             nacional urbano, 32 ciudades de 100 mil y más
#> 590                             nacional urbano, 32 ciudades de 100 mil y más
#> 591                             nacional urbano, 32 ciudades de 100 mil y más
#> 592                             nacional urbano, 32 ciudades de 100 mil y más
#> 593                             nacional urbano, 32 ciudades de 100 mil y más
#> 594                             nacional urbano, 32 ciudades de 100 mil y más
#> 595                             nacional urbano, 32 ciudades de 100 mil y más
#> 596                             nacional urbano, 32 ciudades de 100 mil y más
#> 597                             nacional urbano, 32 ciudades de 100 mil y más
#> 598                             nacional urbano, 32 ciudades de 100 mil y más
#> 599                             nacional urbano, 32 ciudades de 100 mil y más
#>                                                          serie panel validada
#> 1                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 2                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 3                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 4                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 5                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 6                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 7                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 8                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 9                               ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 10                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 11                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 12                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 13                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 14                              ENIGH Nueva serie (desde 2016) FALSE     TRUE
#> 15                              ENIGH Nueva serie (desde 2016) FALSE     TRUE
#> 16                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 17                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 18                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 19                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 20                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 21                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 22                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 23                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 24                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 25                              ENIGH Nueva serie (desde 2016) FALSE    FALSE
#> 26         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 27         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 28         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 29         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 30         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 31         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 32         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 33         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 34         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 35         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 36         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 37         ENIGH Nueva construcción de variables (2008 a 2014) FALSE    FALSE
#> 38                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 39                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 40                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 41                              ENIGH tradicional (hasta 2014) FALSE     TRUE
#> 42                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 43                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 44                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 45                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 46                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 47                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 48                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 49                              ENIGH tradicional (hasta 2014) FALSE    FALSE
#> 50  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 51  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 52  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 53  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 54  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 55  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 56  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 57  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 58  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 59  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 60  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 61  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 62  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 63  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 64  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 65  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 66  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 67  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 68  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 69  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 70  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 71  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 72  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 73  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 74  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 75  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 76  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 77  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 78  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 79  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 80  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 81  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 82  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 83  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 84  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 85  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 86  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 87  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 88  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 89  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 90  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 91  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 92  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 93  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 94  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 95  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 96  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 97  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 98  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 99  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 100 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 101 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 102 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 103 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 104 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 105 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 106 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 107 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 108 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 109 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 110 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 111 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 112 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 113 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 114 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 115 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 116 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 117 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 118 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 119 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 120 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 121 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 122 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 123 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 124 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 125 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 126 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 127 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 128 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 129 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 130 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 131 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 132 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 133 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 134 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 135 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 136 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 137 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 138 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 139 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 140 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 141 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 142 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 143 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 144 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 145 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 146 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 147 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 148 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 149 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 150 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 151 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 152 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 153 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 154 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 155 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 156 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 157 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 158 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 159 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 160 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 161 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 162 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 163 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 164 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 165                                        ENVIPE (desde 2011) FALSE    FALSE
#> 166                                        ENVIPE (desde 2011) FALSE    FALSE
#> 167                                        ENVIPE (desde 2011) FALSE    FALSE
#> 168                                        ENVIPE (desde 2011) FALSE    FALSE
#> 169                                        ENVIPE (desde 2011) FALSE    FALSE
#> 170                                        ENVIPE (desde 2011) FALSE    FALSE
#> 171                                        ENVIPE (desde 2011) FALSE    FALSE
#> 172                                        ENVIPE (desde 2011) FALSE    FALSE
#> 173                                        ENVIPE (desde 2011) FALSE    FALSE
#> 174                                        ENVIPE (desde 2011) FALSE    FALSE
#> 175                                        ENVIPE (desde 2011) FALSE    FALSE
#> 176                                        ENVIPE (desde 2011) FALSE     TRUE
#> 177                                        ENVIPE (desde 2011) FALSE    FALSE
#> 178                                        ENVIPE (desde 2011) FALSE    FALSE
#> 179                                        ENVIPE (desde 2011) FALSE    FALSE
#> 180                                        ENVIPE (desde 2011) FALSE    FALSE
#> 181                                        ENVIPE (desde 2011) FALSE    FALSE
#> 182                                        ENVIPE (desde 2011) FALSE    FALSE
#> 183                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 184                              ENSANUT Continua (desde 2020) FALSE     TRUE
#> 185                              ENSANUT Continua (desde 2020) FALSE     TRUE
#> 186                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 187                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 188                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 189                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 190                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 191                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 192                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 193                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 194                              ENSANUT Continua (desde 2020) FALSE    FALSE
#> 195                             Intercensales y muestra censal FALSE    FALSE
#> 196                             Intercensales y muestra censal FALSE     TRUE
#> 197                                                     ENADID FALSE    FALSE
#> 198                                                     ENADID FALSE    FALSE
#> 199                                                     ENADID FALSE    FALSE
#> 200                                                     ENADID FALSE    FALSE
#> 201                                                     ENADID FALSE    FALSE
#> 202                                                     ENADID FALSE    FALSE
#> 203                                                     ENADID FALSE    FALSE
#> 204                                                     ENADID FALSE    FALSE
#> 205                                                     ENADID FALSE    FALSE
#> 206                                                     ENADID FALSE    FALSE
#> 207                                                     ENADID FALSE    FALSE
#> 208                                                     ENADID FALSE    FALSE
#> 209                                                     ENADID FALSE    FALSE
#> 210                                                     ENADID FALSE    FALSE
#> 211                                                     ENADID FALSE    FALSE
#> 212                                                     ENADID FALSE    FALSE
#> 213                                                     ENADID FALSE    FALSE
#> 214                                                     ENADID FALSE    FALSE
#> 215                                                     ENADID FALSE    FALSE
#> 216                                                     ENADID FALSE     TRUE
#> 217                                                     ENADID FALSE    FALSE
#> 218                                                     ENADIS FALSE    FALSE
#> 219                                                     ENADIS FALSE    FALSE
#> 220                                                     ENADIS FALSE    FALSE
#> 221                                                     ENADIS FALSE    FALSE
#> 222                                                     ENADIS FALSE    FALSE
#> 223                                                     ENADIS FALSE    FALSE
#> 224                                                     ENADIS FALSE    FALSE
#> 225                                                     ENADIS FALSE    FALSE
#> 226                                                     ENADIS FALSE    FALSE
#> 227                                                     ENADIS FALSE    FALSE
#> 228                                                     ENADIS FALSE    FALSE
#> 229                                                     ENADIS FALSE    FALSE
#> 230                                                     ENADIS FALSE    FALSE
#> 231                                                     ENADIS FALSE    FALSE
#> 232                                                     ENADIS FALSE    FALSE
#> 233                                                     ENADIS FALSE    FALSE
#> 234                                                     ENADIS FALSE    FALSE
#> 235                                                     ENADIS FALSE    FALSE
#> 236                                                     ENADIS FALSE    FALSE
#> 237                                                     ENADIS FALSE    FALSE
#> 238                                                     ENADIS FALSE    FALSE
#> 239                                                     ENADIS FALSE    FALSE
#> 240                                                     ENADIS FALSE    FALSE
#> 241                                                     ENADIS FALSE    FALSE
#> 242                                                     ENADIS FALSE    FALSE
#> 243                                                     ENADIS FALSE    FALSE
#> 244                                                     ENADIS FALSE    FALSE
#> 245                                                     ENADIS FALSE    FALSE
#> 246                                                     ENADIS FALSE    FALSE
#> 247                                                     ENADIS FALSE    FALSE
#> 248                                                      ENAPE FALSE    FALSE
#> 249                                                      ENAPE FALSE    FALSE
#> 250                                                     ENASIC FALSE    FALSE
#> 251                                                     ENASIC FALSE    FALSE
#> 252                                                     ENASIC FALSE    FALSE
#> 253                                                     ENASIC FALSE    FALSE
#> 254                                                     ENASIC FALSE    FALSE
#> 255                                                     ENASIC FALSE    FALSE
#> 256                                                    ENBIARE FALSE     TRUE
#> 257                                                    ENBIARE FALSE    FALSE
#> 258                                                    ENBIARE FALSE    FALSE
#> 259                                                    ENBIARE FALSE    FALSE
#> 260                                                    ENBIARE FALSE    FALSE
#> 261                                                    ENBIARE FALSE    FALSE
#> 262                                                    ENBIARE FALSE    FALSE
#> 263                                                    ENBIARE FALSE    FALSE
#> 264                                                      ENCIG FALSE    FALSE
#> 265                                                      ENCIG FALSE    FALSE
#> 266                                                      ENCIG FALSE    FALSE
#> 267                                                      ENCIG FALSE    FALSE
#> 268                                                      ENCIG FALSE    FALSE
#> 269                                                      ENCIG FALSE    FALSE
#> 270                                                      ENCIG FALSE    FALSE
#> 271                                                      ENCIG FALSE    FALSE
#> 272                                                      ENCIG FALSE    FALSE
#> 273                                                      ENCIG FALSE    FALSE
#> 274                                                      ENCIG FALSE    FALSE
#> 275                                                      ENCIG FALSE    FALSE
#> 276                                                      ENCIG FALSE    FALSE
#> 277                                                      ENCIG FALSE    FALSE
#> 278                                                      ENCIG FALSE    FALSE
#> 279                                                      ENCIG FALSE    FALSE
#> 280                                                      ENCIG FALSE    FALSE
#> 281                                                      ENCIG FALSE    FALSE
#> 282                                                      ENCIG FALSE    FALSE
#> 283                                                      ENCIG FALSE    FALSE
#> 284                                                      ENCIG FALSE    FALSE
#> 285                                                      ENCIG FALSE    FALSE
#> 286                                                      ENCIG FALSE    FALSE
#> 287                                                      ENCIG FALSE    FALSE
#> 288                                                      ENCIG FALSE    FALSE
#> 289                                                      ENCIG FALSE    FALSE
#> 290                                                      ENCIG FALSE    FALSE
#> 291                                                      ENCIG FALSE    FALSE
#> 292                                                      ENCIG FALSE     TRUE
#> 293                                                      ENCIG FALSE    FALSE
#> 294                                                      ENCIG FALSE    FALSE
#> 295                                                      ENCIG FALSE    FALSE
#> 296                                                      ENCIG FALSE    FALSE
#> 297                                                      ENCIG FALSE    FALSE
#> 298                                                     ENCUCI FALSE    FALSE
#> 299                                                     ENCUCI FALSE    FALSE
#> 300                                                     ENCUCI FALSE    FALSE
#> 301                                                     ENCUCI FALSE    FALSE
#> 302                                                     ENCUCI FALSE    FALSE
#> 303                                                    ENDIREH FALSE    FALSE
#> 304                                                    ENDIREH FALSE    FALSE
#> 305                                                    ENDIREH FALSE    FALSE
#> 306                                                    ENDIREH FALSE    FALSE
#> 307                                                    ENDIREH FALSE    FALSE
#> 308                                                    ENDIREH FALSE    FALSE
#> 309                                                    ENDIREH FALSE    FALSE
#> 310                                                    ENDIREH FALSE    FALSE
#> 311                                                    ENDIREH FALSE    FALSE
#> 312                                                    ENDIREH FALSE    FALSE
#> 313                                                    ENDIREH FALSE    FALSE
#> 314                                                    ENDIREH FALSE    FALSE
#> 315                                                    ENDIREH FALSE    FALSE
#> 316                                                    ENDIREH FALSE    FALSE
#> 317                                                    ENDIREH FALSE    FALSE
#> 318                                                    ENDIREH FALSE    FALSE
#> 319                                                    ENDIREH FALSE    FALSE
#> 320                                                    ENDIREH FALSE    FALSE
#> 321                                                    ENDIREH FALSE    FALSE
#> 322                                                    ENDIREH FALSE    FALSE
#> 323                                                    ENDIREH FALSE    FALSE
#> 324                                                    ENDIREH FALSE    FALSE
#> 325                                                    ENDIREH FALSE    FALSE
#> 326                                                    ENDIREH FALSE    FALSE
#> 327                                                    ENDIREH FALSE    FALSE
#> 328                                                    ENDIREH FALSE    FALSE
#> 329                                                    ENDIREH FALSE    FALSE
#> 330                                                    ENDIREH FALSE    FALSE
#> 331                                                    ENDIREH FALSE    FALSE
#> 332                                                    ENDIREH FALSE    FALSE
#> 333                                                    ENDIREH FALSE    FALSE
#> 334                                                    ENDIREH FALSE    FALSE
#> 335                                                    ENDIREH FALSE    FALSE
#> 336                                                    ENDIREH FALSE    FALSE
#> 337                                                    ENDIREH FALSE    FALSE
#> 338                                                    ENDIREH FALSE    FALSE
#> 339                                                    ENDIREH FALSE    FALSE
#> 340                                                    ENDIREH FALSE    FALSE
#> 341                                                    ENDIREH FALSE    FALSE
#> 342                                                    ENDIREH FALSE    FALSE
#> 343                                                    ENDIREH FALSE    FALSE
#> 344                                                    ENDIREH FALSE    FALSE
#> 345                                                    ENDIREH FALSE    FALSE
#> 346                                                    ENDIREH FALSE    FALSE
#> 347                                                    ENDIREH FALSE    FALSE
#> 348                                                    ENDIREH FALSE    FALSE
#> 349                                                    ENDIREH FALSE    FALSE
#> 350                                                    ENDIREH FALSE    FALSE
#> 351                                                    ENDIREH FALSE    FALSE
#> 352                                                    ENDIREH FALSE    FALSE
#> 353                                                    ENDIREH FALSE    FALSE
#> 354                                                    ENDIREH FALSE    FALSE
#> 355                                                    ENDIREH FALSE    FALSE
#> 356                                                    ENDIREH FALSE    FALSE
#> 357                                                    ENDUTIH FALSE    FALSE
#> 358                                                    ENDUTIH FALSE    FALSE
#> 359                                                    ENDUTIH FALSE    FALSE
#> 360                                                    ENDUTIH FALSE    FALSE
#> 361                                                    ENDUTIH FALSE    FALSE
#> 362                                                    ENDUTIH FALSE    FALSE
#> 363                                                    ENDUTIH FALSE    FALSE
#> 364                                                    ENDUTIH FALSE    FALSE
#> 365                                                    ENDUTIH FALSE    FALSE
#> 366                                                    ENDUTIH FALSE    FALSE
#> 367                                                    ENDUTIH FALSE    FALSE
#> 368                                                    ENDUTIH FALSE    FALSE
#> 369                                                    ENDUTIH FALSE    FALSE
#> 370                                                    ENDUTIH FALSE    FALSE
#> 371                                                    ENDUTIH FALSE    FALSE
#> 372                                                    ENDUTIH FALSE    FALSE
#> 373                                                    ENDUTIH FALSE    FALSE
#> 374                                                    ENDUTIH FALSE    FALSE
#> 375                                                    ENDUTIH FALSE    FALSE
#> 376                                                    ENDUTIH FALSE    FALSE
#> 377                                                    ENDUTIH FALSE    FALSE
#> 378                                                    ENDUTIH FALSE    FALSE
#> 379                                                    ENDUTIH FALSE    FALSE
#> 380                                                    ENDUTIH FALSE    FALSE
#> 381                                                    ENDUTIH FALSE    FALSE
#> 382                                                    ENDUTIH FALSE    FALSE
#> 383                                                    ENDUTIH FALSE    FALSE
#> 384                                                    ENDUTIH FALSE    FALSE
#> 385                                                    ENDUTIH FALSE    FALSE
#> 386                                                    ENDUTIH FALSE    FALSE
#> 387                                                    ENDUTIH FALSE     TRUE
#> 388                                                    ENDUTIH FALSE    FALSE
#> 389                                                    ENDUTIH FALSE    FALSE
#> 390                                                    ENDUTIH FALSE    FALSE
#> 391                                                    ENDUTIH FALSE    FALSE
#> 392                                                    ENDUTIH FALSE     TRUE
#> 393                                                    ENDUTIH FALSE    FALSE
#> 394                                                    ENDUTIH FALSE    FALSE
#> 395                                                       ENIF FALSE    FALSE
#> 396                                                       ENIF FALSE    FALSE
#> 397                                                       ENIF FALSE    FALSE
#> 398                                                       ENIF FALSE    FALSE
#> 399                                                       ENIF FALSE    FALSE
#> 400                                                       ENIF FALSE    FALSE
#> 401                                                       ENIF FALSE    FALSE
#> 402                                                       ENIF FALSE    FALSE
#> 403                                                       ENIF FALSE    FALSE
#> 404                                                       ENIF FALSE    FALSE
#> 405                                                       ENIF FALSE    FALSE
#> 406                                                       ENIF FALSE    FALSE
#> 407                                                     ENSAFI FALSE    FALSE
#> 408                                                     ENSAFI FALSE    FALSE
#> 409                                                     ENSAFI FALSE    FALSE
#> 410                                                     ENSAFI FALSE    FALSE
#> 411                                                       ENSU  TRUE    FALSE
#> 412                                                       ENSU  TRUE    FALSE
#> 413                                                       ENSU  TRUE    FALSE
#> 414                                                       ENSU  TRUE    FALSE
#> 415                                                       ENSU  TRUE    FALSE
#> 416                                                       ENSU  TRUE    FALSE
#> 417                                                       ENSU  TRUE    FALSE
#> 418                                                       ENSU  TRUE    FALSE
#> 419                                                       ENSU  TRUE    FALSE
#> 420                                                       ENSU  TRUE    FALSE
#> 421                                                       ENSU  TRUE    FALSE
#> 422                                                       ENSU  TRUE    FALSE
#> 423                                                       ENSU  TRUE    FALSE
#> 424                                                       ENSU  TRUE    FALSE
#> 425                                                       ENSU  TRUE    FALSE
#> 426                                                       ENSU  TRUE    FALSE
#> 427                                                       ENSU  TRUE    FALSE
#> 428                                                       ENSU  TRUE    FALSE
#> 429                                                       ENSU  TRUE    FALSE
#> 430                                                       ENSU  TRUE    FALSE
#> 431                                                       ENSU  TRUE    FALSE
#> 432                                                       ENSU  TRUE    FALSE
#> 433                                                       ENSU  TRUE    FALSE
#> 434                                                       ENSU  TRUE    FALSE
#> 435                                                       ENSU  TRUE    FALSE
#> 436                                                       ENSU  TRUE    FALSE
#> 437                                                       ENSU  TRUE    FALSE
#> 438                                                       ENSU  TRUE    FALSE
#> 439                                                       ENSU  TRUE    FALSE
#> 440                                                       ENSU  TRUE    FALSE
#> 441                                                       ENSU  TRUE    FALSE
#> 442                                                       ENSU  TRUE    FALSE
#> 443                                                       ENSU  TRUE    FALSE
#> 444                                                       ENSU  TRUE    FALSE
#> 445                                                       ENSU  TRUE    FALSE
#> 446                                                       ENSU  TRUE    FALSE
#> 447                                                       ENSU  TRUE    FALSE
#> 448                                                       ENSU  TRUE    FALSE
#> 449                                                       ENSU  TRUE    FALSE
#> 450                                                       ENSU  TRUE    FALSE
#> 451                                                       ENSU  TRUE    FALSE
#> 452                                                       ENSU  TRUE    FALSE
#> 453                                                       ENSU  TRUE    FALSE
#> 454                                                       ENSU  TRUE    FALSE
#> 455                                                       ENSU  TRUE    FALSE
#> 456                                                       ENSU  TRUE    FALSE
#> 457                                                       ENSU  TRUE    FALSE
#> 458                                                       ENSU  TRUE    FALSE
#> 459                                                       ENSU  TRUE    FALSE
#> 460                                                       ENSU  TRUE    FALSE
#> 461                                                       ENSU  TRUE    FALSE
#> 462                                                       ENSU  TRUE    FALSE
#> 463                                                       ENSU  TRUE    FALSE
#> 464                                                       ENSU  TRUE    FALSE
#> 465                                                       ENSU  TRUE    FALSE
#> 466                                                       ENSU  TRUE    FALSE
#> 467                                                       ENSU  TRUE    FALSE
#> 468                                                       ENSU  TRUE    FALSE
#> 469                                                       ENSU  TRUE    FALSE
#> 470                                                       ENSU  TRUE    FALSE
#> 471                                                       ENSU  TRUE    FALSE
#> 472                                                       ENSU  TRUE    FALSE
#> 473                                                       ENSU  TRUE    FALSE
#> 474                                                       ENSU  TRUE    FALSE
#> 475                                                       ENSU  TRUE    FALSE
#> 476                                                       ENSU  TRUE    FALSE
#> 477                                                       ENSU  TRUE    FALSE
#> 478                                                       ENSU  TRUE    FALSE
#> 479                                                       ENSU  TRUE    FALSE
#> 480                                                       ENSU  TRUE    FALSE
#> 481                                                       ENSU  TRUE    FALSE
#> 482                                                       ENSU  TRUE    FALSE
#> 483                                                       ENSU  TRUE    FALSE
#> 484                                                       ENSU  TRUE    FALSE
#> 485                                                       ENSU  TRUE    FALSE
#> 486                                                       ENSU  TRUE    FALSE
#> 487                                                       ENSU  TRUE    FALSE
#> 488                                                       ENSU  TRUE    FALSE
#> 489                                                       ENSU  TRUE    FALSE
#> 490                                                       ENSU  TRUE    FALSE
#> 491                                                       ENSU  TRUE    FALSE
#> 492                                                       ENSU  TRUE    FALSE
#> 493                                                       ENSU  TRUE    FALSE
#> 494                                                       ENSU  TRUE    FALSE
#> 495                                                       ENSU  TRUE    FALSE
#> 496                                                       ENSU  TRUE     TRUE
#> 497                                                       ENSU  TRUE    FALSE
#> 498                                                       ENSU  TRUE    FALSE
#> 499                                                       ENSU  TRUE    FALSE
#> 500                                                       ENSU  TRUE    FALSE
#> 501                                                       ENSU  TRUE    FALSE
#> 502                                                       ENSU  TRUE     TRUE
#> 503                                                       ENSU  TRUE    FALSE
#> 504                                                       ENSU  TRUE    FALSE
#> 505                                                       ENSU  TRUE    FALSE
#> 506                                                       ENSU  TRUE    FALSE
#> 507                                                       ENSU  TRUE    FALSE
#> 508                                                       ENSU  TRUE     TRUE
#> 509                                                       ENSU  TRUE    FALSE
#> 510                                                       ENSU  TRUE    FALSE
#> 511                                                       ENSU  TRUE     TRUE
#> 512                                                       ENSU  TRUE    FALSE
#> 513                                                       ENSU  TRUE    FALSE
#> 514                                                       ENTI FALSE    FALSE
#> 515                                                       ENTI FALSE    FALSE
#> 516                                                       ENTI FALSE    FALSE
#> 517                                                       ENTI FALSE    FALSE
#> 518                                                       ENTI FALSE    FALSE
#> 519                                                       ENTI FALSE    FALSE
#> 520                                                       ENTI FALSE    FALSE
#> 521                                                       ENTI FALSE    FALSE
#> 522                                                       ENTI FALSE    FALSE
#> 523                                                       ENTI FALSE    FALSE
#> 524                                                       ENTI FALSE    FALSE
#> 525                                                       ENUT FALSE    FALSE
#> 526                                                       ENUT FALSE    FALSE
#> 527                                                       ENUT FALSE    FALSE
#> 528                                                       ENUT FALSE    FALSE
#> 529                                                       ENUT FALSE    FALSE
#> 530                                                       ENUT FALSE    FALSE
#> 531                                                       ENUT FALSE    FALSE
#> 532                                                       ENUT FALSE    FALSE
#> 533                                                       ENUT FALSE    FALSE
#> 534                                        ENVIPE (desde 2011) FALSE    FALSE
#> 535                                        ENVIPE (desde 2011) FALSE    FALSE
#> 536                                        ENVIPE (desde 2011) FALSE     TRUE
#> 537                                        ENVIPE (desde 2011) FALSE    FALSE
#> 538                                        ENVIPE (desde 2011) FALSE    FALSE
#> 539                                        ENVIPE (desde 2011) FALSE    FALSE
#> 540                                        ENVIPE (desde 2011) FALSE    FALSE
#> 541                                        ENVIPE (desde 2011) FALSE    FALSE
#> 542                                        ENVIPE (desde 2011) FALSE     TRUE
#> 543                                        ENVIPE (desde 2011) FALSE    FALSE
#> 544                                        ENVIPE (desde 2011) FALSE    FALSE
#> 545                                        ENVIPE (desde 2011) FALSE    FALSE
#> 546                                        ENVIPE (desde 2011) FALSE    FALSE
#> 547                                        ENVIPE (desde 2011) FALSE    FALSE
#> 548                                        ENVIPE (desde 2011) FALSE     TRUE
#> 549                                        ENVIPE (desde 2011) FALSE    FALSE
#> 550                                        ENVIPE (desde 2011) FALSE    FALSE
#> 551                                        ENVIPE (desde 2011) FALSE    FALSE
#> 552                                        ENVIPE (desde 2011) FALSE    FALSE
#> 553                                        ENVIPE (desde 2011) FALSE    FALSE
#> 554                                        ENVIPE (desde 2011) FALSE     TRUE
#> 555                                        ENVIPE (desde 2011) FALSE    FALSE
#> 556                                        ENVIPE (desde 2011) FALSE    FALSE
#> 557                                        ENVIPE (desde 2011) FALSE    FALSE
#> 558                                        ENVIPE (desde 2011) FALSE    FALSE
#> 559                                        ENVIPE (desde 2011) FALSE    FALSE
#> 560                                        ENVIPE (desde 2011) FALSE     TRUE
#> 561                                        ENVIPE (desde 2011) FALSE    FALSE
#> 562                                        ENVIPE (desde 2011) FALSE    FALSE
#> 563                                        ENVIPE (desde 2011) FALSE    FALSE
#> 564                                        ENVIPE (desde 2011) FALSE    FALSE
#> 565                                        ENVIPE (desde 2011) FALSE    FALSE
#> 566                                        ENVIPE (desde 2011) FALSE    FALSE
#> 567                                        ENVIPE (desde 2011) FALSE    FALSE
#> 568                                        ENVIPE (desde 2011) FALSE    FALSE
#> 569                                        ENVIPE (desde 2011) FALSE    FALSE
#> 570                                        ENVIPE (desde 2011) FALSE    FALSE
#> 571                                        ENVIPE (desde 2011) FALSE    FALSE
#> 572                                        ENVIPE (desde 2011) FALSE     TRUE
#> 573                                        ENVIPE (desde 2011) FALSE    FALSE
#> 574                                        ENVIPE (desde 2011) FALSE    FALSE
#> 575                                        ENVIPE (desde 2011) FALSE    FALSE
#> 576                                        ENVIPE (desde 2011) FALSE    FALSE
#> 577                                        ENVIPE (desde 2011) FALSE    FALSE
#> 578                                        ENVIPE (desde 2011) FALSE     TRUE
#> 579                                        ENVIPE (desde 2011) FALSE    FALSE
#> 580                                        ENVIPE (desde 2011) FALSE    FALSE
#> 581                                        ENVIPE (desde 2011) FALSE    FALSE
#> 582                                        ENVIPE (desde 2011) FALSE    FALSE
#> 583                                        ENVIPE (desde 2011) FALSE    FALSE
#> 584                                        ENVIPE (desde 2011) FALSE     TRUE
#> 585                                        ENVIPE (desde 2011) FALSE    FALSE
#> 586                                        ENVIPE (desde 2011) FALSE    FALSE
#> 587                                        ENVIPE (desde 2011) FALSE    FALSE
#> 588                                                      MOLEC FALSE    FALSE
#> 589                                                      MOLEC FALSE    FALSE
#> 590                                                      MOLEC FALSE    FALSE
#> 591                                                      MOLEC FALSE    FALSE
#> 592                                                      MOLEC FALSE    FALSE
#> 593                                                      MOLEC FALSE    FALSE
#> 594                                                   MOPRADEF FALSE     TRUE
#> 595                                                   MOPRADEF FALSE     TRUE
#> 596                                                   MOPRADEF FALSE    FALSE
#> 597                                                   MOPRADEF FALSE    FALSE
#> 598                                                   MOPRADEF FALSE    FALSE
#> 599                                                   MOPRADEF FALSE    FALSE
#>         lectura
#> 1   importinegi
#> 2   importinegi
#> 3   importinegi
#> 4   importinegi
#> 5   importinegi
#> 6   importinegi
#> 7   importinegi
#> 8   importinegi
#> 9   importinegi
#> 10  importinegi
#> 11  importinegi
#> 12  importinegi
#> 13  importinegi
#> 14  importinegi
#> 15  importinegi
#> 16  importinegi
#> 17  importinegi
#> 18  importinegi
#> 19  importinegi
#> 20  importinegi
#> 21  importinegi
#> 22  importinegi
#> 23  importinegi
#> 24  importinegi
#> 25  importinegi
#> 26  importinegi
#> 27  importinegi
#> 28  importinegi
#> 29  importinegi
#> 30  importinegi
#> 31  importinegi
#> 32  importinegi
#> 33  importinegi
#> 34  importinegi
#> 35  importinegi
#> 36  importinegi
#> 37  importinegi
#> 38  importinegi
#> 39  importinegi
#> 40  importinegi
#> 41  importinegi
#> 42  importinegi
#> 43  importinegi
#> 44  importinegi
#> 45  importinegi
#> 46  importinegi
#> 47  importinegi
#> 48  importinegi
#> 49  importinegi
#> 50  importinegi
#> 51  importinegi
#> 52  importinegi
#> 53  importinegi
#> 54  importinegi
#> 55  importinegi
#> 56  importinegi
#> 57  importinegi
#> 58  importinegi
#> 59  importinegi
#> 60  importinegi
#> 61  importinegi
#> 62  importinegi
#> 63  importinegi
#> 64  importinegi
#> 65  importinegi
#> 66  importinegi
#> 67  importinegi
#> 68  importinegi
#> 69  importinegi
#> 70  importinegi
#> 71  importinegi
#> 72  importinegi
#> 73  importinegi
#> 74  importinegi
#> 75  importinegi
#> 76  importinegi
#> 77  importinegi
#> 78  importinegi
#> 79  importinegi
#> 80  importinegi
#> 81  importinegi
#> 82  importinegi
#> 83  importinegi
#> 84  importinegi
#> 85  importinegi
#> 86  importinegi
#> 87  importinegi
#> 88  importinegi
#> 89  importinegi
#> 90  importinegi
#> 91  importinegi
#> 92  importinegi
#> 93  importinegi
#> 94  importinegi
#> 95  importinegi
#> 96  importinegi
#> 97  importinegi
#> 98  importinegi
#> 99  importinegi
#> 100 importinegi
#> 101 importinegi
#> 102 importinegi
#> 103 importinegi
#> 104 importinegi
#> 105 importinegi
#> 106 importinegi
#> 107 importinegi
#> 108 importinegi
#> 109 importinegi
#> 110 importinegi
#> 111 importinegi
#> 112 importinegi
#> 113 importinegi
#> 114 importinegi
#> 115 importinegi
#> 116 importinegi
#> 117 importinegi
#> 118 importinegi
#> 119 importinegi
#> 120 importinegi
#> 121 importinegi
#> 122 importinegi
#> 123 importinegi
#> 124 importinegi
#> 125 importinegi
#> 126 importinegi
#> 127 importinegi
#> 128 importinegi
#> 129 importinegi
#> 130 importinegi
#> 131 importinegi
#> 132 importinegi
#> 133 importinegi
#> 134 importinegi
#> 135 importinegi
#> 136 importinegi
#> 137 importinegi
#> 138 importinegi
#> 139 importinegi
#> 140 importinegi
#> 141 importinegi
#> 142 importinegi
#> 143 importinegi
#> 144 importinegi
#> 145 importinegi
#> 146 importinegi
#> 147 importinegi
#> 148 importinegi
#> 149 importinegi
#> 150 importinegi
#> 151 importinegi
#> 152 importinegi
#> 153 importinegi
#> 154 importinegi
#> 155 importinegi
#> 156 importinegi
#> 157 importinegi
#> 158 importinegi
#> 159 importinegi
#> 160 importinegi
#> 161 importinegi
#> 162 importinegi
#> 163 importinegi
#> 164 importinegi
#> 165       inegi
#> 166       inegi
#> 167       inegi
#> 168       inegi
#> 169       inegi
#> 170       inegi
#> 171       inegi
#> 172       inegi
#> 173       inegi
#> 174       inegi
#> 175       inegi
#> 176       inegi
#> 177       inegi
#> 178       inegi
#> 179       inegi
#> 180       inegi
#> 181       inegi
#> 182       inegi
#> 183   ensanutMX
#> 184   ensanutMX
#> 185   ensanutMX
#> 186   ensanutMX
#> 187   ensanutMX
#> 188   ensanutMX
#> 189   ensanutMX
#> 190   ensanutMX
#> 191   ensanutMX
#> 192   ensanutMX
#> 193   ensanutMX
#> 194   ensanutMX
#> 195 importinegi
#> 196 importinegi
#> 197    abiertos
#> 198    abiertos
#> 199    abiertos
#> 200    abiertos
#> 201    abiertos
#> 202    abiertos
#> 203    abiertos
#> 204    abiertos
#> 205    abiertos
#> 206    abiertos
#> 207    abiertos
#> 208    abiertos
#> 209    abiertos
#> 210    abiertos
#> 211    abiertos
#> 212    abiertos
#> 213    abiertos
#> 214    abiertos
#> 215    abiertos
#> 216    abiertos
#> 217    abiertos
#> 218    abiertos
#> 219    abiertos
#> 220    abiertos
#> 221    abiertos
#> 222    abiertos
#> 223    abiertos
#> 224    abiertos
#> 225    abiertos
#> 226    abiertos
#> 227    abiertos
#> 228    abiertos
#> 229    abiertos
#> 230    abiertos
#> 231    abiertos
#> 232    abiertos
#> 233    abiertos
#> 234    abiertos
#> 235    abiertos
#> 236    abiertos
#> 237    abiertos
#> 238    abiertos
#> 239    abiertos
#> 240    abiertos
#> 241    abiertos
#> 242    abiertos
#> 243    abiertos
#> 244    abiertos
#> 245    abiertos
#> 246    abiertos
#> 247    abiertos
#> 248    abiertos
#> 249    abiertos
#> 250    abiertos
#> 251    abiertos
#> 252    abiertos
#> 253    abiertos
#> 254    abiertos
#> 255    abiertos
#> 256    abiertos
#> 257    abiertos
#> 258    abiertos
#> 259    abiertos
#> 260    abiertos
#> 261    abiertos
#> 262    abiertos
#> 263    abiertos
#> 264    abiertos
#> 265    abiertos
#> 266    abiertos
#> 267    abiertos
#> 268    abiertos
#> 269    abiertos
#> 270    abiertos
#> 271    abiertos
#> 272    abiertos
#> 273    abiertos
#> 274    abiertos
#> 275    abiertos
#> 276    abiertos
#> 277    abiertos
#> 278    abiertos
#> 279    abiertos
#> 280    abiertos
#> 281    abiertos
#> 282    abiertos
#> 283    abiertos
#> 284    abiertos
#> 285    abiertos
#> 286    abiertos
#> 287    abiertos
#> 288    abiertos
#> 289    abiertos
#> 290    abiertos
#> 291    abiertos
#> 292    abiertos
#> 293    abiertos
#> 294    abiertos
#> 295    abiertos
#> 296    abiertos
#> 297    abiertos
#> 298    abiertos
#> 299    abiertos
#> 300    abiertos
#> 301    abiertos
#> 302    abiertos
#> 303    abiertos
#> 304    abiertos
#> 305    abiertos
#> 306    abiertos
#> 307    abiertos
#> 308    abiertos
#> 309    abiertos
#> 310    abiertos
#> 311    abiertos
#> 312    abiertos
#> 313    abiertos
#> 314    abiertos
#> 315    abiertos
#> 316    abiertos
#> 317    abiertos
#> 318    abiertos
#> 319    abiertos
#> 320    abiertos
#> 321    abiertos
#> 322    abiertos
#> 323    abiertos
#> 324    abiertos
#> 325    abiertos
#> 326    abiertos
#> 327    abiertos
#> 328    abiertos
#> 329    abiertos
#> 330    abiertos
#> 331    abiertos
#> 332    abiertos
#> 333    abiertos
#> 334    abiertos
#> 335    abiertos
#> 336    abiertos
#> 337    abiertos
#> 338    abiertos
#> 339    abiertos
#> 340    abiertos
#> 341    abiertos
#> 342    abiertos
#> 343    abiertos
#> 344    abiertos
#> 345    abiertos
#> 346    abiertos
#> 347    abiertos
#> 348    abiertos
#> 349    abiertos
#> 350    abiertos
#> 351    abiertos
#> 352    abiertos
#> 353    abiertos
#> 354    abiertos
#> 355    abiertos
#> 356    abiertos
#> 357    abiertos
#> 358    abiertos
#> 359    abiertos
#> 360    abiertos
#> 361    abiertos
#> 362    abiertos
#> 363    abiertos
#> 364    abiertos
#> 365    abiertos
#> 366    abiertos
#> 367    abiertos
#> 368    abiertos
#> 369    abiertos
#> 370    abiertos
#> 371    abiertos
#> 372    abiertos
#> 373    abiertos
#> 374    abiertos
#> 375    abiertos
#> 376    abiertos
#> 377    abiertos
#> 378    abiertos
#> 379    abiertos
#> 380    abiertos
#> 381    abiertos
#> 382    abiertos
#> 383    abiertos
#> 384    abiertos
#> 385    abiertos
#> 386    abiertos
#> 387    abiertos
#> 388    abiertos
#> 389    abiertos
#> 390    abiertos
#> 391    abiertos
#> 392    abiertos
#> 393    abiertos
#> 394    abiertos
#> 395    abiertos
#> 396    abiertos
#> 397    abiertos
#> 398    abiertos
#> 399    abiertos
#> 400    abiertos
#> 401    abiertos
#> 402    abiertos
#> 403    abiertos
#> 404    abiertos
#> 405    abiertos
#> 406    abiertos
#> 407    abiertos
#> 408    abiertos
#> 409    abiertos
#> 410    abiertos
#> 411    abiertos
#> 412    abiertos
#> 413    abiertos
#> 414    abiertos
#> 415    abiertos
#> 416    abiertos
#> 417    abiertos
#> 418    abiertos
#> 419    abiertos
#> 420    abiertos
#> 421    abiertos
#> 422    abiertos
#> 423    abiertos
#> 424    abiertos
#> 425    abiertos
#> 426    abiertos
#> 427    abiertos
#> 428    abiertos
#> 429    abiertos
#> 430    abiertos
#> 431    abiertos
#> 432    abiertos
#> 433    abiertos
#> 434    abiertos
#> 435    abiertos
#> 436    abiertos
#> 437    abiertos
#> 438    abiertos
#> 439    abiertos
#> 440    abiertos
#> 441    abiertos
#> 442    abiertos
#> 443    abiertos
#> 444    abiertos
#> 445    abiertos
#> 446    abiertos
#> 447    abiertos
#> 448    abiertos
#> 449    abiertos
#> 450    abiertos
#> 451    abiertos
#> 452    abiertos
#> 453    abiertos
#> 454    abiertos
#> 455    abiertos
#> 456    abiertos
#> 457    abiertos
#> 458    abiertos
#> 459    abiertos
#> 460    abiertos
#> 461    abiertos
#> 462    abiertos
#> 463    abiertos
#> 464    abiertos
#> 465    abiertos
#> 466    abiertos
#> 467    abiertos
#> 468    abiertos
#> 469    abiertos
#> 470    abiertos
#> 471    abiertos
#> 472    abiertos
#> 473    abiertos
#> 474    abiertos
#> 475    abiertos
#> 476    abiertos
#> 477    abiertos
#> 478    abiertos
#> 479    abiertos
#> 480    abiertos
#> 481    abiertos
#> 482    abiertos
#> 483    abiertos
#> 484    abiertos
#> 485    abiertos
#> 486    abiertos
#> 487    abiertos
#> 488    abiertos
#> 489    abiertos
#> 490    abiertos
#> 491    abiertos
#> 492    abiertos
#> 493    abiertos
#> 494    abiertos
#> 495    abiertos
#> 496    abiertos
#> 497    abiertos
#> 498    abiertos
#> 499    abiertos
#> 500    abiertos
#> 501    abiertos
#> 502    abiertos
#> 503    abiertos
#> 504    abiertos
#> 505    abiertos
#> 506    abiertos
#> 507    abiertos
#> 508    abiertos
#> 509    abiertos
#> 510    abiertos
#> 511    abiertos
#> 512    abiertos
#> 513    abiertos
#> 514    abiertos
#> 515    abiertos
#> 516    abiertos
#> 517    abiertos
#> 518    abiertos
#> 519    abiertos
#> 520    abiertos
#> 521    abiertos
#> 522    abiertos
#> 523    abiertos
#> 524    abiertos
#> 525    abiertos
#> 526    abiertos
#> 527    abiertos
#> 528    abiertos
#> 529    abiertos
#> 530    abiertos
#> 531    abiertos
#> 532    abiertos
#> 533    abiertos
#> 534    abiertos
#> 535    abiertos
#> 536    abiertos
#> 537    abiertos
#> 538    abiertos
#> 539    abiertos
#> 540    abiertos
#> 541    abiertos
#> 542    abiertos
#> 543    abiertos
#> 544    abiertos
#> 545    abiertos
#> 546    abiertos
#> 547    abiertos
#> 548    abiertos
#> 549    abiertos
#> 550    abiertos
#> 551    abiertos
#> 552    abiertos
#> 553    abiertos
#> 554    abiertos
#> 555    abiertos
#> 556    abiertos
#> 557    abiertos
#> 558    abiertos
#> 559    abiertos
#> 560    abiertos
#> 561    abiertos
#> 562    abiertos
#> 563    abiertos
#> 564    abiertos
#> 565    abiertos
#> 566    abiertos
#> 567    abiertos
#> 568    abiertos
#> 569    abiertos
#> 570    abiertos
#> 571    abiertos
#> 572    abiertos
#> 573    abiertos
#> 574    abiertos
#> 575    abiertos
#> 576    abiertos
#> 577    abiertos
#> 578    abiertos
#> 579    abiertos
#> 580    abiertos
#> 581    abiertos
#> 582    abiertos
#> 583    abiertos
#> 584    abiertos
#> 585    abiertos
#> 586    abiertos
#> 587    abiertos
#> 588    abiertos
#> 589    abiertos
#> 590    abiertos
#> 591    abiertos
#> 592    abiertos
#> 593    abiertos
#> 594    abiertos
#> 595    abiertos
#> 596    abiertos
#> 597    abiertos
#> 598    abiertos
#> 599    abiertos
encuestas_disponibles("enoe")
#>     encuesta familia edicion trimestres tabla                    unidad
#> 1       enoe    enoe    2005    1,2,3,4   viv                 viviendas
#> 2       enoe    enoe    2006    1,2,3,4   viv                 viviendas
#> 3       enoe    enoe    2007    1,2,3,4   viv                 viviendas
#> 4       enoe    enoe    2008    1,2,3,4   viv                 viviendas
#> 5       enoe    enoe    2009    1,2,3,4   viv                 viviendas
#> 6       enoe    enoe    2010    1,2,3,4   viv                 viviendas
#> 7       enoe    enoe    2011    1,2,3,4   viv                 viviendas
#> 8       enoe    enoe    2012    1,2,3,4   viv                 viviendas
#> 9       enoe    enoe    2013    1,2,3,4   viv                 viviendas
#> 10      enoe    enoe    2014    1,2,3,4   viv                 viviendas
#> 11      enoe    enoe    2015    1,2,3,4   viv                 viviendas
#> 12      enoe    enoe    2016    1,2,3,4   viv                 viviendas
#> 13      enoe    enoe    2017    1,2,3,4   viv                 viviendas
#> 14      enoe    enoe    2018    1,2,3,4   viv                 viviendas
#> 15      enoe    enoe    2019    1,2,3,4   viv                 viviendas
#> 16      enoe    enoe    2005    1,2,3,4   hog                   hogares
#> 17      enoe    enoe    2006    1,2,3,4   hog                   hogares
#> 18      enoe    enoe    2007    1,2,3,4   hog                   hogares
#> 19      enoe    enoe    2008    1,2,3,4   hog                   hogares
#> 20      enoe    enoe    2009    1,2,3,4   hog                   hogares
#> 21      enoe    enoe    2010    1,2,3,4   hog                   hogares
#> 22      enoe    enoe    2011    1,2,3,4   hog                   hogares
#> 23      enoe    enoe    2012    1,2,3,4   hog                   hogares
#> 24      enoe    enoe    2013    1,2,3,4   hog                   hogares
#> 25      enoe    enoe    2014    1,2,3,4   hog                   hogares
#> 26      enoe    enoe    2015    1,2,3,4   hog                   hogares
#> 27      enoe    enoe    2016    1,2,3,4   hog                   hogares
#> 28      enoe    enoe    2017    1,2,3,4   hog                   hogares
#> 29      enoe    enoe    2018    1,2,3,4   hog                   hogares
#> 30      enoe    enoe    2019    1,2,3,4   hog                   hogares
#> 31      enoe    enoe    2005    1,2,3,4  sdem                  personas
#> 32      enoe    enoe    2006    1,2,3,4  sdem                  personas
#> 33      enoe    enoe    2007    1,2,3,4  sdem                  personas
#> 34      enoe    enoe    2008    1,2,3,4  sdem                  personas
#> 35      enoe    enoe    2009    1,2,3,4  sdem                  personas
#> 36      enoe    enoe    2010    1,2,3,4  sdem                  personas
#> 37      enoe    enoe    2011    1,2,3,4  sdem                  personas
#> 38      enoe    enoe    2012    1,2,3,4  sdem                  personas
#> 39      enoe    enoe    2013    1,2,3,4  sdem                  personas
#> 40      enoe    enoe    2014    1,2,3,4  sdem                  personas
#> 41      enoe    enoe    2015    1,2,3,4  sdem                  personas
#> 42      enoe    enoe    2016    1,2,3,4  sdem                  personas
#> 43      enoe    enoe    2017    1,2,3,4  sdem                  personas
#> 44      enoe    enoe    2018    1,2,3,4  sdem                  personas
#> 45      enoe    enoe    2019    1,2,3,4  sdem                  personas
#> 46      enoe    enoe    2005    1,2,3,4  coe1 personas de 12 años o más
#> 47      enoe    enoe    2006    1,2,3,4  coe1 personas de 12 años o más
#> 48      enoe    enoe    2007    1,2,3,4  coe1 personas de 12 años o más
#> 49      enoe    enoe    2008    1,2,3,4  coe1 personas de 12 años o más
#> 50      enoe    enoe    2009    1,2,3,4  coe1 personas de 12 años o más
#> 51      enoe    enoe    2010    1,2,3,4  coe1 personas de 12 años o más
#> 52      enoe    enoe    2011    1,2,3,4  coe1 personas de 12 años o más
#> 53      enoe    enoe    2012    1,2,3,4  coe1 personas de 12 años o más
#> 54      enoe    enoe    2013    1,2,3,4  coe1 personas de 12 años o más
#> 55      enoe    enoe    2014    1,2,3,4  coe1 personas de 12 años o más
#> 56      enoe    enoe    2015    1,2,3,4  coe1 personas de 12 años o más
#> 57      enoe    enoe    2016    1,2,3,4  coe1 personas de 12 años o más
#> 58      enoe    enoe    2017    1,2,3,4  coe1 personas de 12 años o más
#> 59      enoe    enoe    2018    1,2,3,4  coe1 personas de 12 años o más
#> 60      enoe    enoe    2019    1,2,3,4  coe1 personas de 12 años o más
#> 61      enoe    enoe    2005    1,2,3,4  coe2 personas de 12 años o más
#> 62      enoe    enoe    2006    1,2,3,4  coe2 personas de 12 años o más
#> 63      enoe    enoe    2007    1,2,3,4  coe2 personas de 12 años o más
#> 64      enoe    enoe    2008    1,2,3,4  coe2 personas de 12 años o más
#> 65      enoe    enoe    2009    1,2,3,4  coe2 personas de 12 años o más
#> 66      enoe    enoe    2010    1,2,3,4  coe2 personas de 12 años o más
#> 67      enoe    enoe    2011    1,2,3,4  coe2 personas de 12 años o más
#> 68      enoe    enoe    2012    1,2,3,4  coe2 personas de 12 años o más
#> 69      enoe    enoe    2013    1,2,3,4  coe2 personas de 12 años o más
#> 70      enoe    enoe    2014    1,2,3,4  coe2 personas de 12 años o más
#> 71      enoe    enoe    2015    1,2,3,4  coe2 personas de 12 años o más
#> 72      enoe    enoe    2016    1,2,3,4  coe2 personas de 12 años o más
#> 73      enoe    enoe    2017    1,2,3,4  coe2 personas de 12 años o más
#> 74      enoe    enoe    2018    1,2,3,4  coe2 personas de 12 años o más
#> 75      enoe    enoe    2019    1,2,3,4  coe2 personas de 12 años o más
#> 76      enoe    enoe    2020          1   viv                 viviendas
#> 77      enoe    enoe    2020          1   hog                   hogares
#> 78      enoe    enoe    2020          1  sdem                  personas
#> 79      enoe    enoe    2020          1  coe1 personas de 12 años o más
#> 80      enoe    enoe    2020          1  coe2 personas de 12 años o más
#> 81      enoe    enoe    2020        3,4   viv                 viviendas
#> 82      enoe    enoe    2020        3,4   hog                   hogares
#> 83      enoe    enoe    2020        3,4  sdem                  personas
#> 84      enoe    enoe    2020        3,4  coe1 personas de 12 años o más
#> 85      enoe    enoe    2020        3,4  coe2 personas de 12 años o más
#> 86      enoe    enoe    2021    1,2,3,4   viv                 viviendas
#> 87      enoe    enoe    2022    1,2,3,4   viv                 viviendas
#> 88      enoe    enoe    2021    1,2,3,4   hog                   hogares
#> 89      enoe    enoe    2022    1,2,3,4   hog                   hogares
#> 90      enoe    enoe    2021    1,2,3,4  sdem                  personas
#> 91      enoe    enoe    2022    1,2,3,4  sdem                  personas
#> 92      enoe    enoe    2021    1,2,3,4  coe1 personas de 12 años o más
#> 93      enoe    enoe    2022    1,2,3,4  coe1 personas de 12 años o más
#> 94      enoe    enoe    2021    1,2,3,4  coe2 personas de 12 años o más
#> 95      enoe    enoe    2022    1,2,3,4  coe2 personas de 12 años o más
#> 96      enoe    enoe    2023    1,2,3,4   viv                 viviendas
#> 97      enoe    enoe    2024    1,2,3,4   viv                 viviendas
#> 98      enoe    enoe    2025    1,2,3,4   viv                 viviendas
#> 99      enoe    enoe    2026    1,2,3,4   viv                 viviendas
#> 100     enoe    enoe    2023    1,2,3,4   hog                   hogares
#> 101     enoe    enoe    2024    1,2,3,4   hog                   hogares
#> 102     enoe    enoe    2025    1,2,3,4   hog                   hogares
#> 103     enoe    enoe    2026    1,2,3,4   hog                   hogares
#> 104     enoe    enoe    2023    1,2,3,4  sdem                  personas
#> 105     enoe    enoe    2024    1,2,3,4  sdem                  personas
#> 106     enoe    enoe    2025    1,2,3,4  sdem                  personas
#> 107     enoe    enoe    2026    1,2,3,4  sdem                  personas
#> 108     enoe    enoe    2023    1,2,3,4  coe1 personas de 12 años o más
#> 109     enoe    enoe    2024    1,2,3,4  coe1 personas de 12 años o más
#> 110     enoe    enoe    2025    1,2,3,4  coe1 personas de 12 años o más
#> 111     enoe    enoe    2026    1,2,3,4  coe1 personas de 12 años o más
#> 112     enoe    enoe    2023    1,2,3,4  coe2 personas de 12 años o más
#> 113     enoe    enoe    2024    1,2,3,4  coe2 personas de 12 años o más
#> 114     enoe    enoe    2025    1,2,3,4  coe2 personas de 12 años o más
#> 115     enoe    enoe    2026    1,2,3,4  coe2 personas de 12 años o más
#>                                             llaves diseno  upm   estrato
#> 1                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 2                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 3                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 4                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 5                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 6                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 7                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 8                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 9                            cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 10                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 11                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 12                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 13                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 14                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 15                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 16             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 17             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 18             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 19             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 20             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 21             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 22             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 23             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 24             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 25             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 26             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 27             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 28             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 29             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 30             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 31      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 32      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 33      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 34      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 35      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 36      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 37      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 38      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 39      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 40      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 41      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 42      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 43      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 44      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 45      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 46      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 47      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 48      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 49      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 50      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 51      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 52      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 53      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 54      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 55      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 56      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 57      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 58      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 59      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 60      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 61      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 62      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 63      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 64      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 65      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 66      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 67      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 68      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 69      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 70      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 71      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 72      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 73      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 74      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 75      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 76                           cd_a, ent, con, v_sel   TRUE  upm     est_d
#> 77             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm     est_d
#> 78      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm     est_d
#> 79      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 80      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 81                           cd_a, ent, con, v_sel   TRUE  upm est_d_tri
#> 82             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 83      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 84      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 85      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 86                           cd_a, ent, con, v_sel   TRUE  upm est_d_tri
#> 87                           cd_a, ent, con, v_sel   TRUE  upm est_d_tri
#> 88             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 89             cd_a, ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 90      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 91      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 92      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 93      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 94      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 95      cd_a, ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 96                       cd_a, cve_ent, con, v_sel   TRUE  upm est_d_tri
#> 97                       cd_a, cve_ent, con, v_sel   TRUE  upm est_d_tri
#> 98                       cd_a, cve_ent, con, v_sel   TRUE  upm est_d_tri
#> 99                       cd_a, cve_ent, con, v_sel   TRUE  upm est_d_tri
#> 100        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 101        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 102        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 103        cd_a, cve_ent, con, v_sel, n_hog, h_mud   TRUE  upm est_d_tri
#> 104 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 105 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 106 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 107 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren   TRUE  upm est_d_tri
#> 108 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 109 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 110 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 111 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 112 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 113 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 114 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#> 115 cd_a, cve_ent, con, v_sel, n_hog, h_mud, n_ren  FALSE <NA>      <NA>
#>      factor                                        niveles
#> 1       fac nacional, entidad, ciudades autorrepresentadas
#> 2       fac nacional, entidad, ciudades autorrepresentadas
#> 3       fac nacional, entidad, ciudades autorrepresentadas
#> 4       fac nacional, entidad, ciudades autorrepresentadas
#> 5       fac nacional, entidad, ciudades autorrepresentadas
#> 6       fac nacional, entidad, ciudades autorrepresentadas
#> 7       fac nacional, entidad, ciudades autorrepresentadas
#> 8       fac nacional, entidad, ciudades autorrepresentadas
#> 9       fac nacional, entidad, ciudades autorrepresentadas
#> 10      fac nacional, entidad, ciudades autorrepresentadas
#> 11      fac nacional, entidad, ciudades autorrepresentadas
#> 12      fac nacional, entidad, ciudades autorrepresentadas
#> 13      fac nacional, entidad, ciudades autorrepresentadas
#> 14      fac nacional, entidad, ciudades autorrepresentadas
#> 15      fac nacional, entidad, ciudades autorrepresentadas
#> 16      fac nacional, entidad, ciudades autorrepresentadas
#> 17      fac nacional, entidad, ciudades autorrepresentadas
#> 18      fac nacional, entidad, ciudades autorrepresentadas
#> 19      fac nacional, entidad, ciudades autorrepresentadas
#> 20      fac nacional, entidad, ciudades autorrepresentadas
#> 21      fac nacional, entidad, ciudades autorrepresentadas
#> 22      fac nacional, entidad, ciudades autorrepresentadas
#> 23      fac nacional, entidad, ciudades autorrepresentadas
#> 24      fac nacional, entidad, ciudades autorrepresentadas
#> 25      fac nacional, entidad, ciudades autorrepresentadas
#> 26      fac nacional, entidad, ciudades autorrepresentadas
#> 27      fac nacional, entidad, ciudades autorrepresentadas
#> 28      fac nacional, entidad, ciudades autorrepresentadas
#> 29      fac nacional, entidad, ciudades autorrepresentadas
#> 30      fac nacional, entidad, ciudades autorrepresentadas
#> 31      fac nacional, entidad, ciudades autorrepresentadas
#> 32      fac nacional, entidad, ciudades autorrepresentadas
#> 33      fac nacional, entidad, ciudades autorrepresentadas
#> 34      fac nacional, entidad, ciudades autorrepresentadas
#> 35      fac nacional, entidad, ciudades autorrepresentadas
#> 36      fac nacional, entidad, ciudades autorrepresentadas
#> 37      fac nacional, entidad, ciudades autorrepresentadas
#> 38      fac nacional, entidad, ciudades autorrepresentadas
#> 39      fac nacional, entidad, ciudades autorrepresentadas
#> 40      fac nacional, entidad, ciudades autorrepresentadas
#> 41      fac nacional, entidad, ciudades autorrepresentadas
#> 42      fac nacional, entidad, ciudades autorrepresentadas
#> 43      fac nacional, entidad, ciudades autorrepresentadas
#> 44      fac nacional, entidad, ciudades autorrepresentadas
#> 45      fac nacional, entidad, ciudades autorrepresentadas
#> 46     <NA> nacional, entidad, ciudades autorrepresentadas
#> 47     <NA> nacional, entidad, ciudades autorrepresentadas
#> 48     <NA> nacional, entidad, ciudades autorrepresentadas
#> 49     <NA> nacional, entidad, ciudades autorrepresentadas
#> 50     <NA> nacional, entidad, ciudades autorrepresentadas
#> 51     <NA> nacional, entidad, ciudades autorrepresentadas
#> 52     <NA> nacional, entidad, ciudades autorrepresentadas
#> 53     <NA> nacional, entidad, ciudades autorrepresentadas
#> 54     <NA> nacional, entidad, ciudades autorrepresentadas
#> 55     <NA> nacional, entidad, ciudades autorrepresentadas
#> 56     <NA> nacional, entidad, ciudades autorrepresentadas
#> 57     <NA> nacional, entidad, ciudades autorrepresentadas
#> 58     <NA> nacional, entidad, ciudades autorrepresentadas
#> 59     <NA> nacional, entidad, ciudades autorrepresentadas
#> 60     <NA> nacional, entidad, ciudades autorrepresentadas
#> 61     <NA> nacional, entidad, ciudades autorrepresentadas
#> 62     <NA> nacional, entidad, ciudades autorrepresentadas
#> 63     <NA> nacional, entidad, ciudades autorrepresentadas
#> 64     <NA> nacional, entidad, ciudades autorrepresentadas
#> 65     <NA> nacional, entidad, ciudades autorrepresentadas
#> 66     <NA> nacional, entidad, ciudades autorrepresentadas
#> 67     <NA> nacional, entidad, ciudades autorrepresentadas
#> 68     <NA> nacional, entidad, ciudades autorrepresentadas
#> 69     <NA> nacional, entidad, ciudades autorrepresentadas
#> 70     <NA> nacional, entidad, ciudades autorrepresentadas
#> 71     <NA> nacional, entidad, ciudades autorrepresentadas
#> 72     <NA> nacional, entidad, ciudades autorrepresentadas
#> 73     <NA> nacional, entidad, ciudades autorrepresentadas
#> 74     <NA> nacional, entidad, ciudades autorrepresentadas
#> 75     <NA> nacional, entidad, ciudades autorrepresentadas
#> 76      fac nacional, entidad, ciudades autorrepresentadas
#> 77      fac nacional, entidad, ciudades autorrepresentadas
#> 78      fac nacional, entidad, ciudades autorrepresentadas
#> 79     <NA> nacional, entidad, ciudades autorrepresentadas
#> 80     <NA> nacional, entidad, ciudades autorrepresentadas
#> 81  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 82  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 83  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 84     <NA> nacional, entidad, ciudades autorrepresentadas
#> 85     <NA> nacional, entidad, ciudades autorrepresentadas
#> 86  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 87  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 88  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 89  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 90  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 91  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 92     <NA> nacional, entidad, ciudades autorrepresentadas
#> 93     <NA> nacional, entidad, ciudades autorrepresentadas
#> 94     <NA> nacional, entidad, ciudades autorrepresentadas
#> 95     <NA> nacional, entidad, ciudades autorrepresentadas
#> 96  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 97  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 98  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 99  fac_tri nacional, entidad, ciudades autorrepresentadas
#> 100 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 101 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 102 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 103 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 104 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 105 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 106 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 107 fac_tri nacional, entidad, ciudades autorrepresentadas
#> 108    <NA> nacional, entidad, ciudades autorrepresentadas
#> 109    <NA> nacional, entidad, ciudades autorrepresentadas
#> 110    <NA> nacional, entidad, ciudades autorrepresentadas
#> 111    <NA> nacional, entidad, ciudades autorrepresentadas
#> 112    <NA> nacional, entidad, ciudades autorrepresentadas
#> 113    <NA> nacional, entidad, ciudades autorrepresentadas
#> 114    <NA> nacional, entidad, ciudades autorrepresentadas
#> 115    <NA> nacional, entidad, ciudades autorrepresentadas
#>                                                          serie panel validada
#> 1   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 2   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 3   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 4   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 5   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 6   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 7   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 8   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 9   ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 10  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 11  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 12  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 13  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 14  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 15  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 16  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 17  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 18  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 19  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 20  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 21  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 22  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 23  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 24  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 25  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 26  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 27  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 28  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 29  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 30  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 31  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 32  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 33  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 34  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 35  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 36  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 37  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 38  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 39  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 40  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 41  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 42  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 43  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 44  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 45  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 46  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 47  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 48  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 49  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 50  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 51  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 52  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 53  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 54  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 55  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 56  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 57  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 58  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 59  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 60  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 61  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 62  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 63  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 64  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 65  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 66  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 67  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 68  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 69  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 70  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 71  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 72  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 73  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 74  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 75  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 76  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 77  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 78  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 79  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 80  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 81  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 82  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 83  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 84  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 85  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 86  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 87  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 88  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 89  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 90  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 91  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 92  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 93  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 94  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 95  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 96  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 97  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 98  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 99  ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 100 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 101 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 102 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 103 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 104 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 105 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 106 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE     TRUE
#> 107 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 108 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 109 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 110 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 111 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 112 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 113 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 114 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#> 115 ENOE (desde 2005, incluida la ENOEN de 2020-III a 2022-IV)  TRUE    FALSE
#>         lectura
#> 1   importinegi
#> 2   importinegi
#> 3   importinegi
#> 4   importinegi
#> 5   importinegi
#> 6   importinegi
#> 7   importinegi
#> 8   importinegi
#> 9   importinegi
#> 10  importinegi
#> 11  importinegi
#> 12  importinegi
#> 13  importinegi
#> 14  importinegi
#> 15  importinegi
#> 16  importinegi
#> 17  importinegi
#> 18  importinegi
#> 19  importinegi
#> 20  importinegi
#> 21  importinegi
#> 22  importinegi
#> 23  importinegi
#> 24  importinegi
#> 25  importinegi
#> 26  importinegi
#> 27  importinegi
#> 28  importinegi
#> 29  importinegi
#> 30  importinegi
#> 31  importinegi
#> 32  importinegi
#> 33  importinegi
#> 34  importinegi
#> 35  importinegi
#> 36  importinegi
#> 37  importinegi
#> 38  importinegi
#> 39  importinegi
#> 40  importinegi
#> 41  importinegi
#> 42  importinegi
#> 43  importinegi
#> 44  importinegi
#> 45  importinegi
#> 46  importinegi
#> 47  importinegi
#> 48  importinegi
#> 49  importinegi
#> 50  importinegi
#> 51  importinegi
#> 52  importinegi
#> 53  importinegi
#> 54  importinegi
#> 55  importinegi
#> 56  importinegi
#> 57  importinegi
#> 58  importinegi
#> 59  importinegi
#> 60  importinegi
#> 61  importinegi
#> 62  importinegi
#> 63  importinegi
#> 64  importinegi
#> 65  importinegi
#> 66  importinegi
#> 67  importinegi
#> 68  importinegi
#> 69  importinegi
#> 70  importinegi
#> 71  importinegi
#> 72  importinegi
#> 73  importinegi
#> 74  importinegi
#> 75  importinegi
#> 76  importinegi
#> 77  importinegi
#> 78  importinegi
#> 79  importinegi
#> 80  importinegi
#> 81  importinegi
#> 82  importinegi
#> 83  importinegi
#> 84  importinegi
#> 85  importinegi
#> 86  importinegi
#> 87  importinegi
#> 88  importinegi
#> 89  importinegi
#> 90  importinegi
#> 91  importinegi
#> 92  importinegi
#> 93  importinegi
#> 94  importinegi
#> 95  importinegi
#> 96  importinegi
#> 97  importinegi
#> 98  importinegi
#> 99  importinegi
#> 100 importinegi
#> 101 importinegi
#> 102 importinegi
#> 103 importinegi
#> 104 importinegi
#> 105 importinegi
#> 106 importinegi
#> 107 importinegi
#> 108 importinegi
#> 109 importinegi
#> 110 importinegi
#> 111 importinegi
#> 112 importinegi
#> 113 importinegi
#> 114 importinegi
#> 115 importinegi
```
