#Practica de REGRESION LINEAL SIMPLE

x=c(4.6,4.2,4.8,5.5,6.2,5.9,5.7,6.8,6.2,4.8) #grosor en cm
y=c(8.1,8.8,8.4,10.5,11.8,11.2,10.9,15.1,14.2,12) #tiempo en minutos
n=length(x) #o de y, da igual. Es el tamanio muestral = nro pares ordenados

#Medidas descriptivas bidimensionales

vecmed=c(mean(x),mean(y))
vecmed
#en promedio el grosor es de 5.47 cm y el tiempo de corte es de 11.1 min
#este vector es el centroide de los datos

#GRAFICO DE DISPERSION
plot(x,y,main="Grafico de dispersion Grosor vs Tiempo de corte")
abline(v = mean(x),col=2)
abline(h = mean(y),col=2)

#COVARIANZA

Sxy=sum((x-mean(x))*(y-mean(y)))/n
Sxy

cov(x,y)*(n-1)/n

#como covarianza es Positiva, la relacion entre X e Y es directamente proporcional


#####################################
#Modelos de regresion
#suponiendo 

Sxx=sum((x-mean(x))*(x-mean(x)))/n
Sxx

beta_1=Sxy/Sxx
beta_0=mean(y)-beta_1*mean(x)

beta_0;beta_1

#modelo estimado y = -1.68 + 2.34x

plot(x,y)
abline(a=beta_0,b=beta_1,col=2)

#Proyecciones del modelo
Proy = beta_0 + beta_1*x
Proy

points(x,Proy,col=2) #aniade las proyecciones del grafico

resid=y-Proy
resid #calculamos todos los residuos

promres=mean(resid)
promres #promedio de los residuos, deberia ser 0 pues distribucion normal

sumResCuadrado=sum((y-Proy)^2)
sumResCuadrado #suma de residuos cuadrado

hist(resid) #debe salir una campana de gaus pues los residuos (el error)
#es una v.a con distribucion normal


#VARIANZA HOMOCEDASTICA DE LOS ERRORES
#La varianza del error es la suma de residuos cuadrado / n-2
#Ese n-2 es pq fijas 2 datos para encontrar el error (b0 y b1)
#ese 2 tamb se conoce como p, que es el #de betas
sigma2=sumResCuadrado/(n-2)
sigma2


#INFERENCIA DE LAS BETAS
#PARA B_0
err.tip.Beta0=sqrt(sigma2)*sqrt(1/n+(mean(x))^2/(n*Sxx))
err.tip.Beta0

#Para B_1
err.tip.Beta1=sqrt(sigma2) / sqrt(Sxx*n)
err.tip.Beta1

#Estadistico de contraste B_0
T.test.Beta0=beta_0/err.tip.Beta0
T.test.Beta0

#P. valor B_0
p.valor.B0=2*pt(T.test.Beta0,n-2)
p.valor.B0 #como es mayor a alfa=0.5, el B_0 se anula
#La interseccion de la recta es nula



#Estadistico de contraste B_1
T.test.Beta1=beta_1/err.tip.Beta1
T.test.Beta1

#P. valor B_1
p.valor.B1=2*(1-pt(T.test.Beta1,n-2))
p.valor.B1 #como es menor que 0.5 B1 no se rechaza
#La pendiente de la recta NO se anula (Y si es funcion de X)


######FUNCION AUTOMATICA = ln = LINEAL MODEL
?lm
modelo=lm(y ~ x)
modelo
summary(modelo)


###############
#Coeficiente de correlacion R^2

SCT=sum((y-mean(y))^2)
SCT

SCR=sumResCuadrado

R2=1-SCR/SCT
R2

#################
#Prueba F
SCReg=sum((Proy-mean(y))^2)
SCReg

SCReg+SCR
SCT#Descomposicion de la variabilidad: SCT=SCReg+SCR

F.test=(SCReg/(2-1)) / (SCR/(n-2))
F.test

Pvalor.F=1-pf(F.test,2-1,n-2)
Pvalor.F #muy bajo, se rechaza la H0 de independencia de Y
#Osea que Y si depende de X


#Predicciones del modelo
x
y
#queremos predecir el tiempo medio de corte de una lamina con grosor de 5 cm (no observado)
x0=5.0

?predict.lm

#quiero predecir el tiempo medio de corte
new = data.frame(x=x0)

predict(modelo, new, interval="confidence") #estimacion de la media condicionada
#esos valores de lwr y upr son LIC LSC de la recta

predict(modelo, new, interval="prediction") #estimacion de la prediccion puntual
#esos valores de lwr y upr son LIC LSC de la recta considerando el error

y0=beta_0 + beta_1 * x0
y0 #proyeccion de x0 en el modelo

plot(x,y)
abline(modelo,col=2)

points(x0,y0,col=2)

#################################################################################
####################################################################################
#Ejercicio FABRICA
x=c(5.6,5,5.8,6.6,7.4,7.1,6.8,8.1,7.4,5.7) #costo de produccion unitario 
y=c(7.7,10.4,7.2,6.4,4.6,5.1,5.8,5.3,7,11) #utilidad en usd/unidad
n=length(x)

#Medidas descriptivas bidimensionales

vecmed=c(mean(x),mean(y))
vecmed
#en promedio el costo unitario es 6.55 y la utilidad es 7.05

#GRAFICO DE DISPERSION
plot(x,y,main="Grafico de dispersion: Costo unitario vs Utilidad")
abline(v = mean(x),col=2)
abline(h = mean(y),col=2)

#COVARIANZA

Sxy=sum((x-mean(x))*(y-mean(y)))/n
Sxy

cov(x,y)*(n-1)/n

#como covarianza es negativa, la relacion entre X e Y es inversamente proporcional

#Modelos de regresion
#suponiendo las propiedades que se cumplen

Sxx=sum((x-mean(x))*(x-mean(x)))/n
Sxx

beta_1=Sxy/Sxx
beta_0=mean(y)-beta_1*mean(x)

beta_0;beta_1

#modelo estimado y = 18.61 -1.74x

plot(x,y)
abline(a=beta_0,b=beta_1,col=2)

#Proyecciones del modelo
Proy = beta_0 + beta_1*x
Proy

points(x,Proy,col=2) #aniade las proyecciones del grafico

resid=y-Proy
resid #calculamos todos los residuos

promres=mean(resid)
promres #promedio de los residuos, deberia ser 0 pues distribucion normal

sumResCuadrado=sum((y-Proy)^2)
sumResCuadrado #suma de residuos cuadrado

hist(resid) #debe salir una campana de gaus pues los residuos (el error)
#es una v.a con distribucion normal


#VARIANZA HOMOCEDASTICA DE LOS ERRORES
#La varianza del error es la suma de residuos cuadrado / n-2
#Ese n-2 es pq fijas 2 datos para encontrar el error (b0 y b1)
#ese 2 tamb se conoce como p, que es el #de betas
sigma2=sumResCuadrado/(n-2)
sigma2


#INFERENCIA DE LAS BETAS
#PARA B_0
err.tip.Beta0=sqrt(sigma2)*sqrt(1/n+(mean(x))^2/(n*Sxx))
err.tip.Beta0

#Para B_1
err.tip.Beta1=sqrt(sigma2) / sqrt(Sxx*n)
err.tip.Beta1

#Estadistico de contraste B_0
T.test.Beta0=beta_0/err.tip.Beta0
T.test.Beta0

#P. valor B_0
p.valor.B0=2*pt(T.test.Beta0,n-2)
p.valor.B0 #como es mayor a alfa=0.5, el B_0 se anula
#La interseccion de la recta es nula



#Estadistico de contraste B_1
T.test.Beta1=beta_1/err.tip.Beta1
T.test.Beta1

#P. valor B_1
p.valor.B1=2*pt(T.test.Beta1,n-2)
p.valor.B1 #como es menor que 0.5 B1 no se rechaza
#La pendiente de la recta NO se anula (Y si es funcion de X)


######FUNCION AUTOMATICA = ln = LINEAL MODEL
?lm
modelo=lm(y ~ x)
modelo
summary(modelo)


###############
#Coeficiente de correlacion R^2

SCT=sum((y-mean(y))^2)
SCT

SCR=sumResCuadrado

R2=1-SCR/SCT
R2

#################
#Prueba F
SCReg=sum((Proy-mean(y))^2)
SCReg

SCReg+SCR
SCT#Descomposicion de la variabilidad: SCT=SCReg+SCR

F.test=(SCReg/(2-1)) / (SCR/(n-2))
F.test

Pvalor.F=1-pf(F.test,2-1,n-2)
Pvalor.F #muy bajo, se rechaza la H0 de independencia de Y
#Osea que Y si depende de X


#Predicciones del modelo
x
y
#queremos predecir la utilidad con un costo de produccion de x0=0.5
x0=5.0

?predict.lm

#quiero predecir el tiempo medio de corte
new = data.frame(x=x0)

predict(modelo, new, interval="confidence") #estimacion de la media condicionada
#esos valores de lwr y upr son LIC LSC de la recta

predict(modelo, new, interval="prediction") #estimacion de la prediccion puntual
#esos valores de lwr y upr son LIC LSC de la recta considerando el error

y0=beta_0 + beta_1 * x0
y0 #proyeccion de x0 en el modelo

plot(x,y)
abline(modelo,col=2)

points(x0,y0,col=2)