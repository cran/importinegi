## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Ampliar a cuatro horas el tiempo máximo de cada descarga
#  options(importinegi.timeout = 14400)
#  
#  # Conservar las descargas entre sesiones, en una carpeta propia
#  options(importinegi.cache = TRUE, importinegi.cache_dir = "~/datos/inegi")

## ----eval = FALSE-------------------------------------------------------------
#  # Accede a la documentación del Censo Nacional de Derechos Humanos Estatal 2018
#  catalogo_inegi(id = 443)

## ----eval = FALSE-------------------------------------------------------------
#  # Descarga y almacena el catálogo de proyectos estadísticos del INEGI
#  catalogoINEGI = catalogo_inegi()

## ----eval = FALSE-------------------------------------------------------------
#  # Proyectos de la ENOE, buscados por sus siglas
#  catalogo.enoe = catalogo_inegi(buscar = "enoe")
#  
#  # Proyectos cuyo nombre contiene las palabras "ocupacion" y "empleo"
#  catalogo.empleo = catalogo_inegi(buscar = "ocupacion empleo")
#  
#  # Proyectos con levantamiento de datos en 2020
#  catalogo.2020 = catalogo_inegi(year = 2020)
#  
#  # Proyectos de ocupación y empleo con levantamiento de datos en 2020
#  catalogo.empleo2020 = catalogo_inegi(buscar = "ocupacion empleo", year = 2020)

## ----eval = FALSE-------------------------------------------------------------
#  # Busca los proyectos del Módulo sobre Ciberacoso
#  ciberacoso = catalogo_inegi(buscar = "ciberacoso")
#  
#  # Revisa el número, el nombre y el periodo de los proyectos encontrados
#  ciberacoso[, c("id", "title", "year_start", "year_end")]
#  
#  # Accede a la documentación de uno de los proyectos con su número
#  catalogo_inegi(id = ciberacoso$id[1])

## ----eval = FALSE-------------------------------------------------------------
#  # Todas las bases de datos que descarga el paquete
#  bases = bases_importinegi()
#  
#  # Bases de datos del Censo de Población y Vivienda
#  bases.censo = bases_importinegi(proyecto = "cpv_censo")
#  
#  # Bases de datos del Censo de Población y Vivienda 2020
#  bases.censo2020 = bases_importinegi(proyecto = "cpv_censo", year = 2020)

