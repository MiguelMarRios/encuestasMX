# Diccionarios de la ENIGH, la ENOE y la ENVIPE, tomados de los datos abiertos del INEGI.
# 1. diccionarios_descarga.sh baja los zips; 2. diccionarios.py une sus tablas en dic.json;
# 3. este script las compacta en R/sysdata.rda. No incluye catálogos geográficos: los tiene territorioMX.
d <- jsonlite::fromJSON("trabajo/dicc/dic.json")
V <- as.data.frame(d$V); names(V) <- c("encuesta", "edicion", "trimestre", "tabla", "variable", "descripcion", "tipo", "rango", "ne")
C <- as.data.frame(d$C); names(C) <- c("encuesta", "edicion", "trimestre", "tabla", "variable", "valor", "etiqueta")
k <- function(x) paste(x$encuesta, x$edicion, x$trimestre, x$tabla, x$variable, sep = "|")
V <- V[!duplicated(k(V)), ]; V$ne[!V$ne %in% c("&", "-1")] <- ""; V$rango[grepl("NULL|^[CN] ", V$rango)] <- ""
C <- C[!duplicated(paste(k(C), C$valor)), ]
# El INEGI parte algunas preguntas en dos: "\u00bf...se siente" y "seguro?"
suelta <- grepl("[?]$", C$etiqueta) & !grepl("\u00bf", C$etiqueta); C$etiqueta[suelta] <- sub(" *[?]$", "", C$etiqueta[suelta])
C$etiqueta <- sub("[.:;,]+$", "", C$etiqueta); substr(C$etiqueta, 1, 1) <- toupper(substr(C$etiqueta, 1, 1))
C$etiqueta <- trimws(gsub(",(?=[a-z])", ", ", C$etiqueta, perl = TRUE))
juego <- vapply(split(paste(C$valor, C$etiqueta, sep = "\u001f"), k(C)), paste, "", collapse = "\u001e")
unicos <- unique(unname(juego))
V$codigos <- match(juego[k(V)], unicos)
rownames(V) <- NULL; V$edicion <- as.integer(V$edicion)
for (v in c("encuesta", "trimestre", "tabla", "variable", "descripcion", "tipo", "rango", "ne")) V[[v]] <- factor(V[[v]])
dic_inegi <- list(variables = V, codigos = unicos)
save(dic_inegi, file = "../R/sysdata.rda", compress = "xz", version = 3)
cat(nrow(V), length(unicos), file.size("../R/sysdata.rda") / 1024, "KB\n")
