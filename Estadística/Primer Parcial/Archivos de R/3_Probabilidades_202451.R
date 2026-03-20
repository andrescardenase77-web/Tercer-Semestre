###########################
# PRACTICA DE PROBABILIDADES

#########################
# CARGA DE DATOS
library(ISLR)
Auto
datos = Auto

#########################
# EJ. 2.80 - Walpole
tabla = matrix(c(21,48,36,26,30,19), nrow = 2)
rownames(tabla) = c("H", "NH")
colnames(tabla) = c("NF", "FM", "FE")
tabla
tabla = as.table(tabla)
tabla

addmargins(tabla) # tabla de contingencia

addmargins(prop.table(tabla)) # tabla de probabilidad

?prop.table

addmargins(prop.table(tabla, margin = 1))# condicional de fila

addmargins(prop.table(tabla, margin = 2))# condicional de columna
