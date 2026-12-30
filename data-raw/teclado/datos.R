# Arma datos.json para el teclado: encuestas, tablas, variables y funciones de los seis paquetes
setwd("trabajo/encuestasMX"); suppressMessages(pkgload::load_all(".", quiet = TRUE))
r <- crear_registro(); V <- dic_inegi$variables; V$i <- seq_len(nrow(V))
fil <- split(V$i, paste(V$encuesta, V$tabla))
filas <- function(e, y, t, q) {
  i <- fil[[paste(e, t)]]; if (is.null(i)) return(integer())
  v <- V[i, c("edicion", "trimestre", "i")]
  if (e == "enoe") {
    h <- unique(v[c("edicion", "trimestre")]); h$t <- as.integer(as.character(h$trimestre)); if (y < min(h$edicion)) return(integer())
    m <- h[(h$t == 1) == (q == 1), ]; if (!nrow(m)) m <- h; z <- m[which.min(abs(m$edicion + m$t / 10 - y - q / 10)), ]
    return(v$i[v$edicion == z$edicion & v$trimestre == z$trimestre])
  }
  v$i[v$edicion == y & (is.na(q) | v$trimestre == as.character(q))]
}
ne <- as.character(V$ne); cod <- ifelse(is.na(V$codigos), "", dic_inegi$codigos[V$codigos])
# De cada catálogo bastan las primeras respuestas
corto <- vapply(strsplit(cod, "\u001e", fixed = TRUE), function(x) { if (!length(x)) return(""); x <- x[seq_len(min(14, length(x)))]; paste(substr(x, 1, 60), collapse = "\u001e") }, "")
desc <- substr(as.character(V$descripcion), 1, 260); ud <- unique(desc); uc <- unique(corto)
combo <- paste(V$variable, match(desc, ud), match(corto, uc)); ucombo <- unique(combo); V$c <- match(combo, ucombo); pri <- match(ucombo, combo)
combos <- list(n = as.character(V$variable)[pri], d = match(desc[pri], ud) - 1L, c = match(corto[pri], uc) - 1L)
tb <- do.call(rbind, lapply(seq_len(nrow(r)), function(k) data.frame(r[k, c("encuesta", "edicion", "tabla", "unidad", "diseno")], q = if (is.na(r$trimestres[k])) NA else as.integer(strsplit(r$trimestres[k], ",")[[1]]))))
listas <- lapply(seq_len(nrow(tb)), function(k) V$c[filas(tb$encuesta[k], tb$edicion[k], tb$tabla[k], tb$q[k])] - 1L)
ll <- vapply(listas, paste, "", collapse = " "); ul <- unique(ll)
dif <- function(x) { x <- as.integer(strsplit(x, " ")[[1]]); if (!length(x)) return(list()); I(c(x[1], diff(x))) }
# ENSANUT: sus tablas y preguntas las tiene ensanutMX
ee <- new.env(); load("../R/sysdata.rda", ee); N <- ee$nombres_ensanut; cat("ENSANUT", nrow(N), "\n"); print(head(N, 3)); print(head(ee$tablas_ensanut, 3))
ns <- asNamespace("ensanutMX"); N$nombre <- as.character(N$nombre)
for (tt in intersect(names(ns$patrones), levels(N$tabla))) for (a in unique(N$anio[N$tabla == tt])) { i <- which(N$tabla == tt & N$anio == a); z <- ns$pregunta_plana(as.character(N$pregunta[i]))
  for (nuevo in names(ns$patrones[[tt]])) { j <- which(grepl(ns$patrones[[tt]][[nuevo]], z)); if (length(j) == 1) N$nombre[i[j]] <- nuevo } }
np <- length(combos$n); q <- substr(as.character(N$pregunta), 1, 260); uq <- unique(q); cq <- paste(N$nombre, match(q, uq)); uqc <- unique(cq); pq <- match(uqc, cq)
combos$n <- c(combos$n, as.character(N$nombre)[pq]); combos$d <- c(combos$d, length(ud) + match(q[pq], uq) - 1L); vacio <- match("", uc); combos$c <- c(combos$c, rep(vacio - 1L, length(pq))); ud <- c(ud, uq)
ll <- ll[tb$encuesta != "ensanut"]; tb <- tb[tb$encuesta != "ensanut", ]
te <- unique(data.frame(edicion = N$anio, tabla = as.character(N$tabla)))
uni_ens <- function(t) if (grepl("^hogar|bienestar$|alimentaria", t)) "hogares" else "personas"
tb <- rbind(tb, data.frame(encuesta = "ensanut", edicion = te$edicion, tabla = te$tabla, unidad = vapply(te$tabla, uni_ens, ""), diseno = TRUE, q = NA))
ll <- c(ll, vapply(seq_len(nrow(te)), function(k) paste(np + match(unique(cq[N$anio == te$edicion[k] & N$tabla == te$tabla[k]]), uqc) - 1L, collapse = " "), "")); ul <- unique(ll)
un <- unique(tb$unidad); en <- unique(tb$encuesta)
pks <- c("encuestasMX", "ensanutMX", "hwiseMX", "territorioMX", "contextoMX", "graficasMX")
fn <- do.call(c, lapply(pks, function(p) {
  ex <- sub("^export\\((.*)\\)$", "\\1", grep("^export\\(", readLines(file.path("..", p, "NAMESPACE")), value = TRUE)); amb <- new.env()
  if (p == "encuestasMX") amb <- asNamespace(p) else for (f in list.files(file.path("..", p, "R"), "[.]R$", full.names = TRUE)) for (z in parse(f, encoding = "UTF-8")) if (is.call(z) && identical(as.character(z[[1]]), "<-") && is.call(z[[3]]) && identical(z[[3]][[1]], quote(`function`))) amb[[as.character(z[[2]])]] <- eval(z[[3]])
  rd <- lapply(list.files(file.path("..", p, "man"), "[.]Rd$", full.names = TRUE), tools::parse_Rd, encoding = "UTF-8")
  tex <- function(x) trimws(gsub("\\s+", " ", paste(unlist(x), collapse = "")))
  sec <- function(d, t) Filter(function(z) identical(attr(z, "Rd_tag"), t), d)
  out <- list()
  for (d in rd) { al <- vapply(sec(d, "\\alias"), tex, ""); tit <- tex(sec(d, "\\title"))
    ar <- list(); for (z in if (length(sec(d, "\\arguments"))) sec(d, "\\arguments")[[1]] else list()) if (identical(attr(z, "Rd_tag"), "\\item")) for (q in trimws(strsplit(tex(z[[1]]), ",")[[1]])) ar[[q]] <- substr(tex(z[[2]]), 1, 170)
    for (a in intersect(al, ex)) { f <- formals(amb[[a]]); f <- f[names(f) != "..."]
      out[[length(out) + 1]] <- list(p = p, n = a, t = tit, a = lapply(names(f), function(q) list(q, if (is.null(ar[[q]])) "" else ar[[q]], if (is.symbol(f[[q]])) "" else paste(deparse(f[[q]]), collapse = "")))) } }
  out }))
ind <- crear_indicadores()
D <- list(enc = lapply(en, function(e) list(e, unname(nombres_encuestas()[e]), unname(temas_encuestas()[e]))), un = un,
  tb = lapply(seq_len(nrow(tb)), function(k) list(match(tb$encuesta[k], en) - 1L, tb$edicion[k], if (is.na(tb$q[k])) 0L else tb$q[k], tb$tabla[k], match(tb$unidad[k], un) - 1L, as.integer(tb$diseno[k]), match(ll[k], ul) - 1L)),
  li = lapply(ul, dif), vn = combos$n, vd = combos$d, vc = combos$c, de = ud, co = uc, fn = fn,
  ind = lapply(seq_len(nrow(ind)), function(k) list(ind$encuesta[k], ind$tabla[k], ind$indicador[k], ind$descripcion[k])))
writeLines(jsonlite::toJSON(D, auto_unbox = TRUE, na = "null"), "trabajo/teclado/datos.json", useBytes = TRUE)
cat(length(fn), "funciones", length(ucombo), "variables distintas", length(ud), "descripciones", nrow(tb), "tablas", file.size("trabajo/teclado/datos.json") / 1e6, "MB\n")
system("gzip -9 -k -f trabajo/teclado/datos.json; ls -la trabajo/teclado")
print(table(vapply(fn, `[[`, "", "p"))); str(fn[[1]])
