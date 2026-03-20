#Ejercicio 2.106
datos = matrix(c(2,4,5,7,1,3,4,7,1,2,2,5),nrow=4)
rownames(datos)=c("suministro","computador","equipo","humano")
colnames(datos)=c("A","B","C")

tabla = as.table(datos)
tabla

addmargins(prop.table(tabla))
0.11627907/0.44186047

addmargins(prop.table(tabla,1))