# Compacta abiertos.json (de abiertos.py) y lo une a los diccionarios de la ENIGH, la ENOE y la ENVIPE (dic.json).
# Escribe en R/sysdata.rda: dic_inegi y registro_abiertos.
leer_dic <- function(d, ne = TRUE) {
  V <- as.data.frame(d$V); names(V) <- c("encuesta", "edicion", "trimestre", "tabla", "variable", "descripcion", "tipo", "rango", if (ne) "ne")
  if (!ne) V$ne <- ""
  C <- as.data.frame(d$C); names(C) <- c("encuesta", "edicion", "trimestre", "tabla", "variable", "valor", "etiqueta")
  list(V = V, C = C)
}
k <- function(x) paste(x$encuesta, x$edicion, x$trimestre, x$tabla, x$variable, sep = "|")
a <- leer_dic(jsonlite::fromJSON("trabajo/dicc/dic.json"))
j <- jsonlite::fromJSON("trabajo/enc/abiertos.json"); b <- leer_dic(j, FALSE)
# Llaves, diseño y geografía no llevan catálogo; tampoco "1 = 1, 2 = 2...", que es una cantidad
geo <- "^(upm|est$|est_|fac|id_|llave|nom_|viv_sel$|v_sel$|folio$|control$|hogar$|n_ren|cve_|cvegeo|mun$|ent$|entidad$|loc$|aream)"
b$C <- b$C[!grepl(geo, b$C$variable), ]
b$C <- b$C[!grepl("[[:cntrl:]]|^CLAVE$", b$C$valor), ]
# "01...09 = Nivel de satisfacci\u00f3n": un rango largo es una cantidad (quedan s\u00f3lo sus c\u00f3digos especiales);
# uno corto son varios c\u00f3digos con la misma respuesta
ran <- "^([0-9]+)\\s*,?\\s*(?:[.]{2,3}|\u2026|-|a|al)\\s*,?\\s*([0-9]+)$"
v <- trimws(b$C$valor); es <- grepl(ran, v, perl = TRUE)
de <- as.numeric(ifelse(es, sub(ran, "\\1", v, perl = TRUE), NA)); al <- as.numeric(ifelse(es, sub(ran, "\\2", v, perl = TRUE), NA))
largo <- es & al - de >= 4; corto <- es & !largo & al > de
otro <- !es & !grepl("^-?[0-9]{1,8}$|^[[:alpha:]][0-9]?$", v)
esp <- grepl("^(no (sabe|resp|espec|aplica|cont)|blanco|ns|nr)|no especificad", tolower(b$C$etiqueta))
cantidades <- unique(k(b$C[largo, ])); cant <- k(b$C) %in% cantidades
ext <- if (any(corto)) do.call(rbind, lapply(which(corto), function(i) cbind(b$C[i, setdiff(names(b$C), "valor")], valor = as.character(de[i]:al[i])))) else NULL
b$C <- b$C[!(es | otro | (cant & !esp)), ]; b$C <- rbind(b$C, ext[names(b$C)])
b$V$tipo[k(b$V) %in% cantidades] <- "N"
num <- function(x) suppressWarnings(as.numeric(x))
igual <- !is.na(num(b$C$valor)) & num(b$C$valor) %in% NA == FALSE & num(b$C$valor) == num(b$C$etiqueta)
igual[is.na(igual)] <- FALSE
kc <- k(b$C); prop <- tapply(igual, kc, mean); tot <- table(kc)
b$C <- b$C[!(igual & prop[kc] > 0.6 & tot[kc] > 8), ]
V <- rbind(a$V, b$V[names(a$V)]); C <- rbind(a$C, b$C)
V <- V[!duplicated(k(V)), ]; V$ne[!V$ne %in% c("&", "-1")] <- ""; V$rango[grepl("NULL|^[CN] ", V$rango)] <- ""
V$rango[V$encuesta != "enigh" & V$encuesta != "enoe"] <- ""
V$descripcion <- trimws(gsub("\\s+", " ", sub("^Pregunta ", "", V$descripcion)))
C$etiqueta <- trimws(C$etiqueta); C <- C[C$etiqueta != "" & !duplicated(paste(k(C), C$valor)), ]
suelta <- grepl("[?]$", C$etiqueta) & !grepl("\u00bf", C$etiqueta); C$etiqueta[suelta] <- sub(" *[?]$", "", C$etiqueta[suelta])
C$etiqueta <- sub("[.:;,]+$", "", C$etiqueta); substr(C$etiqueta, 1, 1) <- toupper(substr(C$etiqueta, 1, 1))
C$etiqueta <- trimws(gsub(",(?=[a-z])", ", ", C$etiqueta, perl = TRUE))
juego <- vapply(split(paste(C$valor, C$etiqueta, sep = "\u001f"), k(C)), paste, "", collapse = "\u001e")
unicos <- unique(unname(juego)); V$codigos <- match(juego[k(V)], unicos)
rownames(V) <- NULL; V$edicion <- as.integer(V$edicion)
for (v in c("encuesta", "trimestre", "tabla", "variable", "descripcion", "tipo", "rango", "ne")) V[[v]] <- factor(V[[v]])
dic_inegi <- list(variables = V, codigos = unicos)

# Registro
T <- j$T; url <- read.table("trabajo/enc/lista.txt", col.names = c("id", "ruta"))
id <- ifelse(T$trimestre == "", paste(T$encuesta, T$edicion, sep = "_"), paste(T$encuesta, T$edicion, T$trimestre, sep = "_"))
T$url <- url$ruta[match(id, url$id)]; stopifnot(!anyNA(T$url))
sd <- grepl("sdem|^sd$|^cs$|^residentes$", T$tabla)
esc <- function(f, s, t) {
  o <- if (s) c("fac_viv", "fac_hog", "fac_hogar", "fac_pob", "factor", "fac") else c("fac_sel", "fac_muj", "fac_ele", "fac_p18", "fac_tra", "fac_del", "fac_cb")
  h <- intersect(o, f); if (length(h)) h[1] else f[1]
}
if (is.list(T$factores)) T$factor <- mapply(esc, T$factores, sd, T$tabla) else stop("factores")
uni <- function(e, t) {
  if (grepl("^t?viv", t)) return("viviendas")
  if (grepl("^t?hog", t)) return(if (grepl("unip", t)) "hogares unipersonales" else "hogares")
  if (grepl("sdem|^sd$|^cs$|^residentes$", t)) return("personas")
  switch(e, endutih = "personas de 6 a\u00f1os o m\u00e1s", ensu = "personas de 18 a\u00f1os o m\u00e1s", endireh = "mujeres de 15 a\u00f1os o m\u00e1s",
    envipe = if (t == "tmod_vic") "delitos" else "personas de 18 a\u00f1os o m\u00e1s",
    encig = if (grepl("sec_[678]", t)) "tr\u00e1mites o servicios" else "personas de 18 a\u00f1os o m\u00e1s",
    enadid = c(tmujer1 = "mujeres de 15 a 54 a\u00f1os", tmujer2 = "mujeres de 15 a 54 a\u00f1os", tfechisemb = "embarazos", tmigrante = "migrantes internacionales")[[t]],
    enadis = "personas del grupo de estudio", "personas elegidas")
}
T$unidad <- mapply(uni, T$encuesta, T$tabla)
# En thogar de la ENVIPE 2015 el INEGI repitió la misma UPM y estrato en todos los renglones
T$diseno <- !is.na(T$upm) & !is.na(T$estrato) & !is.na(T$factor) & T$nupm > 1
for (v in c("upm", "estrato", "factor")) T[[v]][!T$diseno] <- NA
registro_abiertos <- T[c("encuesta", "edicion", "trimestre", "tabla", "unidad", "llaves", "diseno", "upm", "estrato", "factor", "archivo", "url")]
registro_abiertos$trimestre[registro_abiertos$trimestre == ""] <- NA
registro_abiertos <- registro_abiertos[do.call(order, registro_abiertos[c("encuesta", "edicion", "trimestre", "tabla")]), ]; rownames(registro_abiertos) <- NULL
save(dic_inegi, registro_abiertos, file = "../R/sysdata.rda", compress = "xz", version = 3)
cat(nrow(V), length(unicos), file.size("../R/sysdata.rda") / 1024, "KB\n")
print(table(T$encuesta, T$diseno)); print(unique(T[!T$diseno, c("encuesta", "edicion", "tabla")]))
print(unique(T[c("encuesta", "tabla", "unidad", "factor")]), row.names = FALSE)
