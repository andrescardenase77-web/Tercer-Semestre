#EJERCICIO 13.18
y=c(83,85,
    84,85,85,86,86,87,
    86,87,88,88,88,90,87,87,88,88,89,
    89,90,90,91,
    90,92)

x=c(rep("67°",2),rep("71°",6),rep("75°",11),rep("79°",4),rep("83°",2))
x=as.factor(x)
x

##################################
#Creamos un data frame 
datos=data.frame(presion=y,angulo=x)
datos
attach(datos)

##################################
#ANALISIS EXPLORATORIO
library(psych)
describeBy(presion,angulo)

library(PASWR)
plot.design(presion~angulo, data=datos)

mean(presion) #media global

oneway.plots(presion,angulo)
par(mfrow = c(1,1))

#########################################
#Analasis de variabilidad

plot(angulo, presion)
abline(v = mean(y), col=2)

##########################################
#Calculo de promedios
prom.gral=mean(presion)
prom.67=mean(presion[angulo=="67°"])
prom.71=mean(presion[angulo=="71°"])
prom.75=mean(presion[angulo=="75°"])
prom.79=mean(presion[angulo=="79°"])
prom.83=mean(presion[angulo=="83°"])

n=length(presion)
k=nlevels(x)

plot(presion,angulo)
abline(v=mean(y),col=2)
points(c(prom.67,prom.71,prom.75,prom.79,prom.83),c(1,2,3,4,5),col=4,pch=8)

#Calcular la variabilidad total
SCT=sum((presion-prom.gral)^2) #suma cuadrada total
gl.T=n-1

MCT=SCT/gl.T
MCT
var(presion)

###############################################
#Calcular la variabilidad intermuestral
SCInter= 2*(prom.67-prom.gral)^2 +
  6*(prom.71-prom.gral)^2 +
  11*(prom.75-prom.gral)^2+
  4*(prom.79-prom.gral)^2+
  2*(prom.83-prom.gral)^2
SCInter

glInter=k-1
glInter

MCInter=SCInter/glInter
MCInter #variabilidad intermuestral

#############################################
#calcular la variabilidad intramuestral
vec.prom=c(rep(prom.67,2),rep(prom.71,6),rep(prom.75,11),rep(prom.79,4),rep(prom.83,2))
vec.prom

SCIntra=sum((presion-vec.prom)^2)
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
#La hipotesis nula SI se rechaza, almenos un angulo tiene un promedio distinta (cual???)

#########################################
#Funcion automatica: "anova"
modelo=aov(presion ~ angulo)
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
pairw.anova(x=angulo,y=presion,method="scheffe")
#ESTO TE DICE QUE LA DE 67 y 71, 79 y 83 son iguales. Osea que todas las demas son diferentes 

