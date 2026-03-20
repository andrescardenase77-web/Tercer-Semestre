#Ejercicio 2.8 de probabilidades
datos = matrix (c(21,48,36,26,30,19), nrow=2)
rownames(datos) = c("H", "NH")
colnames(datos) = c("NF", "FM", "FE")
datos

tabla = as.table(datos)
tabla

addmargins(tabla) #tabla de contingencia
addmargins(prop.table(tabla)) #tabla de probabilidades

#literal a P(H|FE)
0.1166667/0.2722222
addmargins(prop.table(tabla,2)) #condicional de columna

#literal b P(NF|NH)
0.2666667/0.5166667
addmargins(prop.table(tabla,1)) #condicional de fila


