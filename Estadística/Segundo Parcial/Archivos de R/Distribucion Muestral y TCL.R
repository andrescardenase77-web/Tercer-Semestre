##############
#DISTRIUCIONES MUESTRALES

set.seed(1)
#genero 4 muestras de una misma poblacion con mu =1 y sgima2=2
m1 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m2 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m3 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m4 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2

prom=(m1+m2+m3+m4)/4 #promedio de x1,x2,x3,x4

#aproximando por simulacion la media y la varianza del promedio
mean(prom)
var(prom)

hist(prom, freq = FALSE, ylim=c(0,1)) 
curve(dnorm(x, 1,sqrt(0.5)), -2, 4, add = TRUE, col = 2)

#TEOREMA CENTRAL DEL LIMITE


set.seed(1)
#genero 4 muestras de una misma poblacion con mu =1 y sgima2=2
m1 <- runif(1000, 0, 1) 
m2 <- runif(1000, 0, 1) 
m3 <- runif(1000, 0, 1)
m4 <- runif(1000, 0, 1) 
?runif

prom=(m1+m2+m3+m4)/4 #promedio de x1,x2,x3,x4
#aproximando por simulacion la media y la varianza del promedio
mean(prom)
var(prom)
hist(prom, freq = FALSE, ylim=c(0,4)) 
curve(dnorm(x, 0.5,sqrt(1/12)),add = TRUE, col = 2)

#la aproximacion no es buena pq se ocupan como minimo 30 datos
set.seed(1)
matriz.unif <- replicate(1000,runif(30)) #30 filas, 1000 columnas
View(matriz.unif)
?colMeans
prom=colMeans(matriz.unif) #promedio de las 30 variables uniformes


(1/12)/30 #varianza teorica del promedio usando TCL

#ANALIZANDO LA PRIMERA MUESTRA
x1=matriz.unif[1,]
mean(x1)
var(x1)
hist(x1,freq=FALSE)
curve(dunif(x,0,1),col=2,add=TRUE)

#ANALIZANDO LOS PROMEDIOS DE LAS 30 V.A UNIFORMES
mean(prom) #igual a la media de la U(0,1)=0.5
var(prom) #igual a la varianza de U(0,1) dividido para n = (1/12)/30
hist(prom, freq = FALSE, ylim=c(0,8)) 
curve(dnorm(x, 0.5,sqrt(1/(12*30))), 0.3, 0.7, add = TRUE, col = 2)


#APLICACION DEL TCL
#NORMA DE PRODUCCION: MEDIA DE LONGITUD 1m
#DESVIACION ESTANDAR: 0.1m
#TOMAMPS UNA M.A.S DE N=50 TABLONES
#P(PROMEDIO DE LA MUESTRA ESTE ENTRE 0.99 Y 1.01)

mu.prom=1
sigma2.prom=(0.1^2)/50 #varianza prom=varianza pob/.n

#error tipico del promedio
sigma.prom=0.1/sqrt(50)

curve(dnorm(x,mu.prom,sigma.prom),0.9,1.1,main="Distr. normal promedio")


respuesta=pnorm(1.01,mu.prom,sigma.prom)-pnorm(0.99,mu.prom,sigma.prom)
respuesta

#notas: en este ejercicio x es un tablon,