## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Por omisión: a nivel localidad, pero sin datos a nivel estado ni municipio
#  censo.jalisco  = cpv_censo(year = 2010, estado = "Jalisco")
#  
#  # Datos a nivel estado, municipio y localidad
#  censo.jalisco  = cpv_censo(year = 2010, estado = "Jalisco", nivel = c("entidad", "municipio", "localidad"))
#  
#  # Datos a nivel estado y municipio, pero sin datos a nivel localidad
#  censo.jalisco  = cpv_censo(year = 2010, estado = "Jalisco", nivel = c("entidad", "municipio"))
#  
#  # Datos a nivel nacional
#  censo.nacional = cpv_censo(year = 2010, estado = "nacional")

## ----eval = FALSE-------------------------------------------------------------
#  # Resultados por manzana urbana del Censo 2020 en Jalisco
#  manzanas.jalisco = cpv_censo(year = 2020, base = "ageb", estado = "Jalisco")
#  
#  # Características de las localidades del Censo 2020, todo el país
#  localidades = cpv_censo(year = 2020, base = "localidades")
#  
#  # ITER del Censo 2020 de Jalisco y Colima, en una sola base de datos
#  censo.occidente = cpv_censo(year = 2020, estado = c("Jalisco", "Colima"))

## ----eval = FALSE-------------------------------------------------------------
#  # Descarga cuestionario de personas
#  muestra.jalisco = cpv_censo(year = 2010, base = "muestra", estado = "Jalisco", tabla = "personas")
#  
#  # Descarga los cuestionarios de personas y de viviendas, en una lista
#  tablas.colima = cpv_censo(year = 2020, base = "muestra", estado = "Colima", tabla = c("personas", "viviendas"))
#  viviendas.colima = tablas.colima$viviendas

## ----eval = FALSE-------------------------------------------------------------
#  # Consultar la dirección de los archivos descargados
#  attr(censo.jalisco, "fuente")

## ----eval = FALSE-------------------------------------------------------------
#  # ITER del Conteo 2005, todo el país
#  iter05 = cpv_conteo(2005)
#  
#  # Personas de la muestra del Conteo 1995 en Aguascalientes (entidad por omisión)
#  personas95 = cpv_conteo(1995, base = "muestra")
#  
#  # Hogares de la muestra del Conteo 2005 en Yucatán
#  hogares05 = cpv_conteo(2005, base = "muestra", estado = "Yucatán", tabla = "hogares")
#  
#  # Personas y hogares de la muestra del Conteo 2005 en Yucatán, en una lista
#  tablas05 = cpv_conteo(2005, base = "muestra", estado = "Yucatán", tabla = c("personas", "hogares"))
#  
#  # Muestra del Conteo 2005 de todo el país: descarga y combina las 32 entidades
#  personas05 = cpv_conteo(2005, base = "muestra", estado = "nacional")

## ----eval = FALSE-------------------------------------------------------------
#  # Personas de la muestra de 2015 en Aguascalientes (entidad por omisión)
#  personas15 = cpv_intercensal(2015)
#  
#  # Viviendas de la muestra de 2025 en Oaxaca
#  viviendas25 = cpv_intercensal(2025, estado = "Oaxaca", tabla = "viviendas")
#  
#  # Migrantes internacionales de la muestra de 2025 en Michoacán
#  migrantes25 = cpv_intercensal(2025, estado = "Michoacán", tabla = "migrantes")
#  
#  # Personas y viviendas de la muestra de 2025 en Oaxaca, en una lista
#  tablas25 = cpv_intercensal(2025, estado = "Oaxaca", tabla = c("personas", "viviendas"))
#  
#  # Resultados de todos los municipios del país en 2025
#  municipios25 = cpv_intercensal(2025, base = "resultados", nivel = "municipio")
#  
#  # Población estimada de cada entidad en 2015, descargando una entidad a la vez
#  poblacion15 = sapply(1:32, function(entidad) sum(cpv_intercensal(2015, estado = entidad)$FACTOR))

