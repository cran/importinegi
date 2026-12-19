## ----setup, include = FALSE---------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----eval = FALSE-------------------------------------------------------------
#  # Descargar el MGN de 1995
#  mapa.estados95 = sig_mg(year = 1995, capa = "entidades")
#  
#  # Visualizar mapa básico
#  plot(sf::st_geometry(mapa.estados95))
#  
#  # Descargar las manzanas de Colima del MGN de 2020
#  mapa.manzanas = sig_mg(year = 2020, capa = "manzanas", estado = "Colima")

## ----eval = FALSE-------------------------------------------------------------
#  # Obtener la capa de puentes de la RNC de 2024
#  mapa.puentes = sig_rnc(year = 2024, capa = "puente")
#  
#  # Obtener la tabla de tarifas de las plazas de cobro de 2024
#  tarifas = sig_rnc(year = 2024, capa = "tarifas")
#  
#  # Dibujar los puentes sobre los municipios del MGN de 2024
#  mapa.municipios = sig_mg(year = 2024, capa = "municipios")
#  mapa.puentes = sf::st_transform(mapa.puentes, sf::st_crs(mapa.municipios))
#  plot(sf::st_geometry(mapa.municipios))
#  plot(sf::st_geometry(mapa.puentes), add = TRUE, col = "red", pch = 20)

