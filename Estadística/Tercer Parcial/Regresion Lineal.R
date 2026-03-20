x=c(4.6,4.2,4.8,5.5,6.2,5.9,5.7,6.8,6.2,4.8)
y=c(8.1,8.8,8.4,10.5,11.8,11.2,10.9,15.1,14.2,12)
n=length(x)

#Medidas descriptivas bidimensionales

#vector de medias
vecmed=c(mean(x),mean(y))
vecmed

#COVARIANZA

Sxy=sum((x-mean(x))*(y-mean(y)))/n
Sxy

#como covarianza es Positiva, la relacion entre X e Y es directamente proporcional


#####################################
#Modelo de regresion
Sxx=sum((x-mean(x))*(x-mean(x)))/n
Sxx

beta_1=Sxy/Sxx
beta_0=mean(y)-beta_1*mean(x)

beta_0;beta_1

#Proyecciones del modelo
Proy = beta_0 + beta_1*x
Proy

#grafico del modelo estimado
plot(x,y)
abline(a=beta_0,b=beta_1,col=2)
points(x,Proy,col=2)

#Calculo de los residuos
resid=y-Proy
resid

sumResCuadrado=sum((y-Proy)^2)
sumResCuadrado #suma de residuos cuadrado

#Calculo de la varianza
sigma2=sumResCuadrado/(n-2)
sigma2


#INFERENCIA DE LAS BETAS
#Error tipico PARA B_0
err.tip.Beta0=sqrt(sigma2)*sqrt(1/n+(mean(x))^2/(n*Sxx))
err.tip.Beta0

#Estadistico de contraste B_0
T.test.Beta0=beta_0/err.tip.Beta0
T.test.Beta0 #salio negativo entonces es solo pt

#P. valor B_0
p.valor.B0=2*pt(T.test.Beta0,n-2)
p.valor.B0 #como es mayor a alfa=0.5, el B_0 se anula
#osea que b0 no sirve

#Error tipico Para B_1
err.tip.Beta1=sqrt(sigma2) / sqrt(Sxx*n)
err.tip.Beta1

#Estadistico de contraste B_1
T.test.Beta1=beta_1/err.tip.Beta1
T.test.Beta1 #salio positivo, entonces es 1-pt

#P. valor B_1
p.valor.B1=2*(1-pt(T.test.Beta1,n-2))
p.valor.B1 #como es menor que 0.5 B1 no se rechaza
#La pendiente de la recta NO se anula (Y si es funcion de X)


######FUNCION AUTOMATICA para comprobar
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
R2 #es cercano a 1 de modo que el modelo se ajusta a los datos

#################
#Prueba F
SCReg=sum((Proy-mean(y))^2)
SCReg #SCT=SCReg+SCR

F.test=(SCReg/(2-1)) / (SCR/(n-2))
F.test #salio positivo, entonces es 1-pf

Pvalor.F=1-pf(F.test,2-1,n-2)
Pvalor.F #es menor a alfa = 0.05, entonces se rechaza la idea de que y NO depende de x
#osea que Y SI depende de X

#Predicciones del modelo
#queremos predecir el tiempo medio de corte de una lamina con grosor de 5 cm (no observado)
x0=5.0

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