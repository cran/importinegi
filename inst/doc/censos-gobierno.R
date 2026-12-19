## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Temas del CNGMD 2025, con su módulo y el tamaño de cada descarga
#  temas.2025 = bases_importinegi(proyecto = "cngmd", year = 2025)
#  
#  # Temas del módulo de seguridad pública en todas las ediciones
#  temas = bases_importinegi(proyecto = "cngmd")
#  temas.seguridad = temas[temas$modulo == "seguridad", ]

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar el tema "comision" del censo 2011
#  datos.comision = cngmd(year = 2011, modulo = "ayuntamiento", tema = "comision")

## ----eval = FALSE-------------------------------------------------------------
#  # Explorar la posición de cada tabla en la lista
#  summary(datos.comision)
#  
#  # Extraer la tabla act_ayun, en la posición 1
#  datos.actas = datos.comision[[1]]
#  
#  # Extraer la misma tabla con su nombre
#  datos.actas = datos.comision$act_ayun

## ----eval = FALSE-------------------------------------------------------------
#  # Índice de las tablas del tema "Ayuntamientos" del CNGMD 2025
#  indice = cngmd(2025, modulo = "ayuntamiento", tema = "ayuntamientos", tabla = "indice")
#  
#  # Personas síndicas de los ayuntamientos de Jalisco en el CNGMD 2025
#  sindicas = cngmd(2025, modulo = "ayuntamiento", tema = "ayuntamientos", tabla = "m1s1p3", estado = "Jalisco")
#  
#  # Dos tablas del tema, en una lista
#  tablas = cngmd(2025, modulo = "ayuntamiento", tema = "ayuntamientos", tabla = c("m1s1p1", "m1s1p3"))
#  
#  # Catálogos del tema, para interpretar los códigos
#  catalogos = cngmd(2025, modulo = "ayuntamiento", tema = "ayuntamientos", tabla = "catalogos")

## ----eval = FALSE-------------------------------------------------------------
#  # Temas del CNDHF 2025, con su módulo y el tamaño de cada descarga
#  temas.2025 = bases_importinegi(proyecto = "cndhf", year = 2025)
#  
#  # Temas del módulo de protección de derechos humanos en todas las ediciones
#  temas = bases_importinegi(proyecto = "cndhf")
#  temas.proteccion = temas[temas$modulo == "proteccion", ]

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar el tema "Consejo Consultivo" del CNDHF 2025
#  datos.consejo = cndhf(year = 2025, modulo = "estructura", tema = "consejo consultivo")
#  
#  # Explorar la posición de cada tabla en la lista
#  summary(datos.consejo)
#  
#  # Extraer la tabla de las personas consejeras con su nombre
#  datos.consejeras = datos.consejo$m1s1p2
#  
#  # Descargar dos tablas del tema, en una lista
#  tablas.consejo = cndhf(2025, modulo = "estructura", tema = "consejo consultivo", tabla = c("m1s1p2", "m1s1p3"))
#  
#  # Descargar una sola tabla: hechos presuntamente violatorios, por tipo de hecho
#  datos.hechos = cndhf(2025, modulo = "proteccion", tema = "expedientes calificados", tabla = "m2s5p24")

## ----eval = FALSE-------------------------------------------------------------
#  # Índice de las tablas del tema "Expedientes calificados" del CNDHF 2025
#  indice = cndhf(2025, modulo = "proteccion", tema = "expedientes calificados", tabla = "indice")
#  
#  # Catálogos del tema, para interpretar los códigos
#  catalogos = cndhf(2025, modulo = "proteccion", tema = "expedientes calificados", tabla = "catalogos")
#  
#  # Hechos violatorios seleccionados, por municipio, en el CNDHF 2025
#  datos.municipios = cndhf(2025, modulo = "proteccion", tema = "hechos violatorios", tabla = "m2s9p2cp4")
#  
#  # Clave de cinco dígitos del municipio, a partir de las claves de la entidad y del municipio
#  datos.municipios$CVEGEO = paste0(datos.municipios$ENTICVE1, datos.municipios$MUNICVE1)

