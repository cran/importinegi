## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Crear un objeto con las cinco tablas de la ENOE, separadas.
#  lista.enoe05 = enoe(year = 2005, trimestre = "trim1")

## ----eval = FALSE-------------------------------------------------------------
#  #  Resumen de las cinco tablas
#  summary(lista.enoe05)

## ----eval = FALSE-------------------------------------------------------------
#  # Identificar y extraer tabla del cuestionario hogares
#  dt.hog105 = lista.enoe05[[3]]
#  
#  # Extraer la misma tabla con su nombre
#  dt.hog105 = lista.enoe05$hog

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar e integrar las tablas de la ENOE 2005, Trimestre I
#  dt.enoe105 = enoe(year = 2005, trimestre = "trim1", integrar = TRUE)

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar solamente la tabla sociodemográfica de la ENOE 2024, Trimestre I
#  dt.sdem124 = enoe(year = 2024, trimestre = "trim1", tabla = "sdem")
#  
#  # Descargar e integrar las tablas de Jalisco de la ENOE 2024, Trimestre I
#  dt.enoe124.jal = enoe(year = 2024, trimestre = "trim1", integrar = TRUE, estado = "Jalisco")

## ----eval = FALSE-------------------------------------------------------------
#  # Residentes con entrevista completa, sin ausentes definitivos, de 15 a 98 años
#  edad = as.numeric(dt.sdem124$EDA)
#  validos = dt.sdem124$R_DEF %in% "00" & dt.sdem124$C_RES %in% c("1", "3") & edad %in% 15:98
#  
#  # Estimar la población económicamente activa
#  sum(dt.sdem124$FAC_TRI[validos & dt.sdem124$CLASE1 %in% 1])

## ----eval = FALSE-------------------------------------------------------------
#  # Crear un objeto con las cinco tablas de la ETOE de abril de 2020, separadas.
#  lista.etoe.abril = etoe(year = 2020, mes = "abril")
#  
#  # Descargar e integrar las tablas de la ETOE de junio de 2020.
#  dt.etoe.junio = etoe(year = 2020, mes = "junio", integrar = TRUE)

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar la tabla sociodemográfica de mayo de 2020,
#  # con los ponderadores de las proyecciones de población del CONAPO
#  dt.sdem.mayo = etoe(year = 2020, mes = "mayo", tabla = "sdem", poblacion = "conapo")

## ----eval = FALSE-------------------------------------------------------------
#  # Unir la tabla sociodemográfica de abril y mayo de 2020,
#  # con una columna que indica el mes
#  dt.sdem.abril = etoe(year = 2020, mes = "abril", tabla = "sdem")
#  dt.sdem.mayo  = etoe(year = 2020, mes = "mayo", tabla = "sdem")
#  dt.sdem.abril$MES = "abril"
#  dt.sdem.mayo$MES  = "mayo"
#  dt.sdem = rbind(dt.sdem.abril, dt.sdem.mayo)

