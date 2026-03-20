y=c(55,55,57,54,54,56,
    60,61,60,60,60,60,
    70,72,72,68,77,77,
    72,72,72,70,68,69,
    65,66,60,64,65,65) #

x=c(rep("0C",6),rep("25C",6),rep("50C",6),rep("75C",6),rep("100C",6))
x=as.factor(x)

##################################
#Creamos un data frame 
datos=data.frame(segundos=y, temperatura=x)
datos
attach(datos) #carga las variables del data frame en memoria

##################################
#ANALISIS EXPLORATORIO
library(psych)
describeBy(segundos,temperatura)


#########################################
#Calculo de promedios
prom.gral=mean(segundos)
prom.0=mean(segundos[temperatura=="0C"])
prom.25=mean(segundos[temperatura=="25C"])
prom.50=mean(segundos[temperatura=="50C"])
prom.75=mean(segundos[temperatura=="75C"])
prom.100=mean(segundos[temperatura=="100C"])

n=length(segundos)
k=nlevels(x)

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
  6*(prom.100-prom.gral)^2 #ese 6 es el # de veces que sale esa variable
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
F.test #es positivo entonces 1-pf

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

