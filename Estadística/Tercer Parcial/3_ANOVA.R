################################
# PRACTICA ANOVA DE 1 FACTOR
# ANOVA: Y = F(X) + E 
# Y = var. numerica, X = categorica

#########################
# Ingreso datos
y = c(85, 72, 83, 80, 80, 84, 81, 78, 82, 82, 80, 85, 90, 88)
x = c(rep("P1", 4), rep ("P2", 5), rep ("P3", 5))
y; x
x = as.factor(x) #declarando al vector x como factor
x

##########################
# Crear un dataframe
datos = data.frame (nota = y, programa = x)
datos
attach(datos) # carga las variables del DF en memoria

#########################
# ANALISIS EXPLORATORIO

library(psych)
describeBy(nota, programa)

plot(programa, nota)  # boxplot de notas (Y) por programa (X)

library(PASWR)
?plot.design
plot.design(nota ~ programa, data = datos)

mean(nota) # media global

oneway.plots(nota, programa)
par(mfrow = c(1,1))

##########################3
# ANALISIS DE VARIABILIDAD

plot(nota, programa)
abline(v = mean(y), col = 2)
points(c(80,81,85), c(1,2,3), col = 4, pch = 8)

# Calculo de promedios
prom.gral = mean(nota)
prom.P1 = mean(nota[programa=="P1"])
prom.P2 = mean(nota[programa=="P2"])
prom.P3 = mean(nota[programa=="P3"])

n = length(nota) # total muestra
k = 3 #total de programas

# Calcular la variabilidad total
SCT = sum((nota - prom.gral)^2) # suma cuadrada total
SCT
gl.T = n - 1
gl.T

MCT = SCT/gl.T 
MCT # variabilidad total = variana muestral de Y
var(nota)

# Calcular la variabilidad intermuestral
SCInter = 4*(prom.P1 - prom.gral)^2 +
          5*(prom.P2 - prom.gral)^2 +
          5*(prom.P3 - prom.gral)^2
SCInter
glInter = k - 1
glInter

MCInter = SCInter / glInter
MCInter # variabilidad intermuestral

# Calcular la variabilidad intramuestral
vec.prom = c(rep(prom.P1,4), rep(prom.P2,5), rep(prom.P3,5))
vec.prom

SCIntra = sum((nota - vec.prom)^2)
SCIntra # variabilidad intramuestral

glIntra = n - k
glIntra

MCIntra = SCIntra / glIntra
MCIntra

# Comprobacion
SCT
SCInter + SCIntra

gl.T
glInter + glIntra

##################
# PRUEBA F 
F.test = MCInter / MCIntra
F.test

P.valor = 1 - pf(F.test, glInter, glIntra)
P.valor # P valor mayor al 5% 

# DECISION: H0 NO SE RECHAZA 
# Todos los programas tienen notas medias iguales

#####################
# FUNCION AUTOMATICA: "anova"
?aov
modelo = aov(nota ~ programa)
summary(modelo)