## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Por omisión: concentrado de hogares de la ENIGH 2006
#  concentrado06 = enigh_tradicional(year = 2006)
#  
#  # Tabla de ingresos de la ENIGH 1994
#  ingresos94 = enigh_tradicional(year = 1994, tabla = "ingresos")
#  
#  # Tablas de hogares y de población de la ENIGH 2006, en una lista
#  tablas06 = enigh_tradicional(year = 2006, tabla = c("hogares", "poblacion"))
#  poblacion06 = tablas06$poblacion

## ----eval = FALSE-------------------------------------------------------------
#  # Tabla de ingresos de Jalisco en la ENIGH 2006
#  ingresos06.jal = enigh_tradicional(year = 2006, estado = "Jalisco", tabla = "ingresos")

## ----eval = FALSE-------------------------------------------------------------
#  # Unir el factor de expansión de cada hogar a las personas de la ENIGH 2006
#  personas06 = merge(tablas06$poblacion, tablas06$hogares[, c("FOLIO", "FACTOR")], by = "FOLIO")

## ----eval = FALSE-------------------------------------------------------------
#  # Consultar la dirección del descriptor de archivos de la edición
#  attr(concentrado06, "descriptor")
#  
#  # Consultar la dirección de los archivos descargados
#  attr(concentrado06, "fuente")

## ----eval = FALSE-------------------------------------------------------------
#  # Por omisión: concentrado de hogares de la ENIGH 2014
#  concentrado14 = enigh_nc(year = 2014)
#  
#  # Descargar datos de viviendas
#  viviendas14 = enigh_nc(year = 2014, tabla = "viviendas")
#  
#  # Descargar datos de hogares
#  hogares14 = enigh_nc(year = 2014, tabla = "hogares")
#  
#  # Descargar datos de agro
#  agro14 = enigh_nc(year = 2014, tabla = "agro")
#  
#  # Descargar datos de hogares de Jalisco
#  hogares14.jal = enigh_nc(year = 2014, estado = "Jalisco", tabla = "hogares")

## ----eval = FALSE-------------------------------------------------------------
#  # Tablas de hogares y de población de la ENIGH 2014, en una lista
#  tablas14 = enigh_nc(year = 2014, tabla = c("hogares", "poblacion"))
#  
#  # Unir el factor de expansión de cada hogar a las personas
#  factores14 = tablas14$hogares[, c("FOLIOVIV", "FOLIOHOG", "FACTOR_HOG")]
#  personas14 = merge(tablas14$poblacion, factores14, by = c("FOLIOVIV", "FOLIOHOG"))

## ----eval = FALSE-------------------------------------------------------------
#  # Por omisión: concentrado de hogares de la ENIGH 2024
#  concentrado24 = enigh_ns(year = 2024)
#  
#  # Tabla de viviendas de la ENIGH 2018
#  viviendas18 = enigh_ns(year = 2018, tabla = "viviendas")
#  
#  # Tablas de población y de ingresos de la ENIGH 2022, en una lista
#  tablas22 = enigh_ns(year = 2022, tabla = c("poblacion", "ingresos"))
#  ingresos22 = tablas22$ingresos

## ----eval = FALSE-------------------------------------------------------------
#  # Concentrado de hogares de Jalisco en la ENIGH 2024
#  concentrado24.jal = enigh_ns(year = 2024, estado = "Jalisco")
#  
#  # Población de Jalisco y de Colima en la ENIGH 2022
#  poblacion22.occ = enigh_ns(year = 2022, tabla = "poblacion", estado = c("Jalisco", "Colima"))

## ----eval = FALSE-------------------------------------------------------------
#  # Tablas de concentrado y de población de la ENIGH 2020, en una lista
#  tablas20 = enigh_ns(year = 2020, tabla = c("concentrado", "poblacion"))
#  
#  # Unir el factor de expansión de cada hogar a las personas
#  factores20 = tablas20$concentrado[, c("FOLIOVIV", "FOLIOHOG", "FACTOR")]
#  personas20 = merge(tablas20$poblacion, factores20, by = c("FOLIOVIV", "FOLIOHOG"))
#  
#  # Hogares que representa la muestra de cada entidad en la ENIGH 2024
#  hogares24.ent = tapply(concentrado24$FACTOR, substr(concentrado24$FOLIOVIV, 1, 2), sum)

