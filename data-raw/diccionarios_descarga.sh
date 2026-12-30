B=https://www.inegi.org.mx/contenidos/programas
baja(){ o=zip/$1.zip; shift; [ -s $o ] && return; for u in "$@"; do curl -sL -m 400 -A Mozilla/5.0 -o $o "$B/$u"; [ "$(head -c2 $o)" = PK ] && { echo "$o $(stat -c%s $o) $u"; return; }; rm -f $o; done; echo "NO $o"; }
export -f baja; export B
{ for y in 2024 2025 2026; do echo "envipe_$y envipe/$y/datosabiertos/conjunto_de_datos_envipe_${y}_csv.zip"; done
for yt in 2016_1 2017_1 2018_1 2019_1 2019_4 2020_1 2020_3 2021_1 2021_4 2022_1 2023_1 2024_1 2025_1 2025_4 2026_1 2026_3; do y=${yt%_*}; t=${yt#*_}; l="enoe_$yt"; for q in enoe enoen enoe_n; do l="$l enoe/15ymas/datosabiertos/$y/conjunto_de_datos_${q}_${y}_${t}t_csv.zip"; done; echo $l; done; echo "enigh_2016 enigh/nc/2016/datosabiertos/conjunto_de_datos_enigh2016_nueva_serie_csv.zip enigh/nc/2016/datosabiertos/conjunto_de_datos_enigh_2016_ns_csv.zip"; } | xargs -P 6 -I{} bash -c 'baja {}'
