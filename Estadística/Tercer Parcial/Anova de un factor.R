##################################
#PRACTICA ANOVA DE UN FACTOR
#Anova: Y=F(X) + E
#Y es numerica y X es categorica

##################################
#Ingreso de Datos
y=c(85, 72, 83, 80, 80, 84, 81, 78, 82, 82, 80, 85, 90, 88) #lees los datos por columna
x=c(rep("P1",4), rep("P2",5), rep("P3", 5))
y; x

x=as.factor(x) #aqui si declaramos x como un factor
x

##################################
#Creamos un data frame 
datos=data.frame(nota=y, programa=x)
datos
attach(datos) #carga las variables del data frame en memoria

##################################
#ANALISIS EXPLORATORIO
library(psych)
describeBy(nota, programa)
plot(programa,nota)

library(PASWR)
plot.design(nota~programa, data=datos)

mean(nota) #media global

oneway.plots(nota, programa)
par(mfrow = c(1,1))

#########################################
#Analasis de variabilidad

plot(nota, programa)
abline(v = mean(y), col=2)
points(c(80,81,85), c(1,2,3), col=4, pch=8)

#varianza INTRAmuestral es la de cada dato con su media local
#varianza INTERmuestral es la de cada campana (cada media local) respecto a la media global

##########################################
#Calculo de promedios
prom.gral=mean(nota)
prom.P1=mean(nota[programa=="P1"])
prom.P2=mean(nota[programa=="P2"])
prom.P3=mean(nota[programa=="P3"])

n=length(nota)
k=nlevels(x) #total de programas
##############################################
#Calcular la variabilidad total
SCT=sum((nota-prom.gral)^2) #suma cuadrada total
gl.T=n-1

MCT=SCT/gl.T
MCT #Igual a la varianza muestral de Y
var(nota)

###############################################
#Calcular la variabilidad intermuestral
SCInter= 4*(prom.P1-prom.gral)^2 +
         5*(prom.P2-prom.gral)^2 +
         5*(prom.P3-prom.gral)^2
SCInter

glInter=k-1
glInter

MCInter=SCInter/glInter
MCInter #variabilidad intermuestral

#calcular la variabilidad intramuestral
vec.prom=c(rep(prom.P1,4), rep(prom.P2,5), rep(prom.P3,5))
vec.prom

SCIntra=sum((nota-vec.prom)^2)
SCIntra

glIntra=n-k
glIntra

MCIntra=SCIntra/glIntra
MCIntra

#Comprobacion
SCT
SCInter + SCIntra

gl.T
glInter+glIntra

###############################################
#Prueba F
F.test=MCInter/MCIntra
F.test

P.valor=1-pf(F.test,glInter,glIntra)
P.valor #es mayor a 0.05

########################
#DECISION
#La hipotesis nula no se rechaza, todos los programas tienen medias iguales



#########################################
#Funcion automatica: "anova"
modelo=aov(nota ~ programa)
summary(modelo)


###########################################
#Comprobacion de supuestos
#Homocedasticidad: Test de Levene
#Independencia: Test de Durbin Watson
#Normalidad: Test de Shapior Wilk (n<50). Lilliefors (si hay mas de 50 residuos)
#Ojo: en todos los casos, P valor debe ser mayor a alfa

library(car)
leveneTest(modelo) #homocedasticidad

library(nortest)
resid=modelo$residuals #calculo de residuos
shapiro.test(resid) #si se cumple normalidad
#lillie.test(resid) #para n >50

library(lmtest)
dwtest(modelo, alternative="two.sided")
#si se cumple la independencia


###############################################
#Pruebas de comprobacion multiple
#Solo se utiliza si la H0 se rechaza


##################################################################################################
###########################################################################################
##########################################################################################
#EJERCICIO 13.23
y=c(55,55,57,54,54,56,
    60,61,60,60,60,60,
    70,72,72,68,77,77,
    72,72,72,70,68,69,
    65,66,60,64,65,65)

x=c(rep("0C",6),rep("25C",6),rep("50C",6),rep("75C",6),rep("100C",6))
x=as.factor(x)

x=as.factor(x) #aqui si declaramos x como un factor
x

##################################
#Creamos un data frame 
datos=data.frame(segundos=y, temperatura=x)
datos
attach(datos) #carga las variables del data frame en memoria

##################################
#ANALISIS EXPLORATORIO
library(psych)
describeBy(segundos,temperatura)
plot(temperatura,segundos)

library(PASWR)
plot.design(segundos~temperatura, data=datos)

mean(segundos) #media global

oneway.plots(segundos,temperatura)
par(mfrow = c(1,1))

#########################################
#Analasis de variabilidad

plot(segundos, temperatura)
abline(v = mean(y), col=2)

#varianza INTRAmuestral es la de cada dato con su media local
#varianza INTERmuestral es la de cada campana (cada media local) respecto a la media global

##########################################
#Calculo de promedios
prom.gral=mean(segundos)
prom.0=mean(segundos[temperatura=="0C"])
prom.25=mean(segundos[temperatura=="25C"])
prom.50=mean(segundos[temperatura=="50C"])
prom.75=mean(segundos[temperatura=="75C"])
prom.100=mean(segundos[temperatura=="100C"])

n=length(segundos)
k=nlevels(x)

plot(segundos,temperatura)
abline(v=mean(y),col=2)
points(c(prom.0,prom.100,prom.25,prom.50,prom.75),c(1,2,3,4,5),col=4,pch=8)

#Calcular la variabilidad total
SCT=sum((segundos-prom.gral)^2) #suma cuadrada total
gl.T=n-1

MCT=SCT/gl.T
MCT
var(segundos)

###############################################
#Calcular la variabilidad intermuestral
SCInter= 6*(prom.0-prom.gral)^2 +
  6*(prom.25-prom.gral)^2 +
  6*(prom.50-prom.gral)^2+
  6*(prom.75-prom.gral)^2+
  6*(prom.100-prom.gral)^2
SCInter

glInter=k-1
glInter

MCInter=SCInter/glInter
MCInter #variabilidad intermuestral

#############################################
#calcular la variabilidad intramuestral
vec.prom=c(rep(prom.0,6),rep(prom.25,6),rep(prom.50,6),rep(prom.75,6),rep(prom.100,6))
vec.prom

SCIntra=sum((segundos-vec.prom)^2)
SCIntra

glIntra=n-k
glIntra

MCIntra=SCIntra/glIntra
MCIntra

#Comprobacion
SCT
SCInter + SCIntra

gl.T
glInter+glIntra

###############################################
#Prueba F
F.test=MCInter/MCIntra
F.test

P.valor=1-pf(F.test,glInter,glIntra)
P.valor #es menor que 0.5

########################
#DECISION
#La hipotesis nula SI se rechaza, almenos una temperatura tiene un promedio de vida util
#distinta (cual???)

#########################################
#Funcion automatica: "anova"
modelo=aov(segundos ~ temperatura)
summary(modelo)


###########################################
#Comprobacion de supuestos
#Homocedasticidad: Test de Levene
#Independencia: Test de Durbin Watson
#Normalidad: Test de Shapior Wilk (n<50). Lilliefors (si hay mas de 50 residuos)
#Ojo: en todos los casos, P valor debe ser mayor a alfa

library(car)
leveneTest(modelo) #homocedasticidad
#mayor a 0.05 asi que cumple

library(nortest)
resid=modelo$residuals #calculo de residuos
shapiro.test(resid) #si se cumple normalidad pq es mayor a 0.05
#lillie.test(resid) #para n >50

library(lmtest)
dwtest(modelo, alternative="two.sided")
#si se cumple la independencia pq es mayor a 0.05

#EL MODELO ANOVA ES VALIDO


############################
#PRUEBAS DE COMPARACION MULTIPLE
library(asbio)
pairw.anova(x=temperatura,y=segundos,method="tukey")
#ESTO TE DICE QUE LA DE 50 Y 75 SON IGUALES, OSEA QUE TODAS LAS DEMAS ERAN DISTINTAS

#es mejor tukey cuando todos los tratamientos se hicieron el mismo numero de veces (disenio equilibrado)
#Bonferroni= no balanceado, con menos de 4 niveles
#Scheffe= no balanceado, con 4 o mas niveles
#lo de niveles es el numero de categorias que hay, osea el k

