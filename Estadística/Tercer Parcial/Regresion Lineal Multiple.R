###############
#REGRESION LINEAL MULTIPLE

#Y = tiempo uso maquina (min)
#X1 = nro unidades producidas
#X2 = nro de unidades reprocesadas
# Y = f(X1, X2) = B0 + B1x1 + B2x2

#datos observados
y=c(40,35,30,20,25)
x1=c(100,90,80,75,70)
x2=c(35,32,28,20,30)
n=length(y)
p= 3 #nro de betas

#construir las matrices Y y X (matriz de disenio)

Y=matrix(y,n,1)
X=matrix(c(rep(1,n),x1,x2), n, p)
Y;X

#construir el sistema de ecuaciones normales de regresion: A * (BETA) = b
A=t(X) %*% X
A

b=t(X) %*% Y
b

#Beta por MCO se obtiene resolviendo el sistema

Ainv = solve(A)
Ainv

B.MCO= Ainv %*% b
B.MCO #betas estimados por MCO

# Modelo de regresion lineal multiple
# Y = -21.856 + 0.379x1 + 0.7x2 + E

X[1,] %*% B.MCO #proyeccion del modelo de regresion lineal multiple


#CALCULAR EL VECTOR DE PROYECCIONES Y DE RESIDUOS

Proy = X %*% B.MCO
Proy

resid=Y-Proy
resid


#Calcular  el promedio, SCR, varianza del residuo
prom=mean(resid)

SCR=sum(resid^2)
SCR

sigma2=SCR/(n-p)
sigma2
sigma=sqrt(sigma2)
sigma
gl=n-p #grados de libertad
##############################
#Funcion automatica lm

modelo=lm(y ~ x1 + x2)
summary(modelo)


####################
#Inferencia en RLM

cov.beta=sigma2*Ainv
cov.beta

err.tip.beta=sqrt(diag(cov.beta))
err.tip.beta

T.test.beta=B.MCO/err.tip.beta
T.test.beta

P.valor.beta=2*(1-pt(abs(T.test.beta),n-p))
P.valor.beta

#Como todos los P valores son mayores al 0.05, todos los Betas se anulan
#Posibles causas:
#Muestra muy pequenia, no se cumplen los supuestos: linealidad, homocedasticidad, normalidad
#, independecia

SCT=sum((y-mean(y))^2)
R2=1-SCR/SCT
R2

R2.aj=1-sigma2/var(y)
R2.aj #R cuadrado ajustado

##############################
#Prueba F
#SCT=SCref+SCR

SCreg=SCT-SCR

F.test=(SCreg/(p-1))/(SCR/(n-p))
F.test #como es positivo 1-pf

P.valor.F=1-pf(F.test,p-1,n-p)
P.valor.F
#Como el p.valor es menor que 0.05, H0 se rechaza y Y si depende de algun x
#Esto parece contradecir las pruebas T


######################################
#Comprobacion de los supuestos (solo con lm)

#Linealidad
library(lmtest)
?reset
reset(modelo)
#No se puede comprobar linealidad pues muestra es muy pequenia

#Homocedasticidad
bptest(modelo)

#Como el p valor es alto, se cumple la homocedasticidad

#Independencia
dwtest(modelo, alternative="two.sided")
#Como el p.valor es alto, se cumple la independencia

#Normalidad
shapiro.test(resid)
#Como P.valor es maypr al 5% si se cumple normalidad

#En conclusion, el modelo RLM no cumple linealidad por muestra pequenia
#por eso el modelo no es valido


###########################
#Multicolinealidad(Solo en RLM)

#Hay que evitar la multicolinealidad, se debe medir el factor de inflacion de varianza vif

library(car)
?vif

vif(modelo)
#Todos los vif deben ser menores a 5. Si alguna tiene un vif mayor a 5 se debe eliminar del modelo

################################
# PREDICCIONES EN RLM (usando el objeto "lm")
# se desea predecir el tiempo de uso de maquina para:
# X1 = 95 unidad producidas y X2 = 25 unidades reprocesadas
# X1 = 92 unidad producidas y X2 = 27 unidades reprocesadas
# OJO: X1 y X2 deben ser valores dentro del rango de observacion
?predict.lm
new = data.frame( x1 = c(95, 92), x2 = c(25, 27) )

# Estimacion de la media condicionada (rango del hiperplano RLM)
predict(modelo, newdata = new, interval = "confidence")

# Prediccion puntual (incluyendo el error)
predict(modelo, newdata = new, interval = "prediction")
