#BATERIA 2
#METODO PIVOTAL
#EJERCICIO 3 PORTAFOLIO PARTE INFORMATICA
#X e Y son normales
mu_x=3
mu_y=2
sigma2_x=3
sigma2_y=5

set.seed(1)
mx=rnorm(50,mu_x,sqrt(sigma2_x))
my=rnorm(50,mu_y,sqrt(sigma2_y))

#construimos la variable aleatoria 3x+2t

m.v.a=3*mx+2*my
m.v.a

#aporximacion esperanza
mean(m.v.a)

#aproximacion varianza
var(m.v.a)

#Aproximacion error muestral
mean(m.v.a) - 12

#Aproximacion f.d.p 3X+2Y
hist(m.v.a,freq=FALSE)
curve(dnorm(x,12,sqrt(47)),col=2,add=TRUE)

#EJERCICIO 4
#X e Y son normales
mu_x=2
mu_y=3
sigma2_x=3
sigma2_y=5

set.seed(1)
mx=rnorm(50,mu_x,sqrt(sigma2_x))
my=rnorm(50,mu_y,sqrt(sigma2_y))

#construimos la variable aleatoria X-Y

m.v.a=mx-my
m.v.a

#aporximacion esperanza
mean(m.v.a)

#aproximacion varianza
var(m.v.a)

#Aproximacion error muestral
mean(m.v.a) + 1

#Aproximacion f.d.p X-Y
hist(m.v.a,freq=FALSE)
curve(dnorm(x,-1,sqrt(8/50)),col=2,add=TRUE)


##################################################
#Ejercicio 5
#generamos las 1000 muestras de X e Y
set.seed(1)
mx2=replicate(1000,rnorm(50,2,sqrt(3)))
my2=replicate(1000,rnorm(50,3,sqrt(5)))

#calculamos el estimador 3*promX + 2*promY
promX=apply(mx2,2,mean)
promY=apply(my2,2,mean) #ese 2 es para que calcule el promedio por columnas

estim= 3*promX + 2*promY
#recordemos que el estimador es una v.a.

#Aproximacion de la esperanza del estimador, teoricamente es 12
mean(estim)

#Aproximacion varianza del estimador, teoricamente es 47/50=0.94
var(estim)

#Aproximacion error tipico estimador, teoricamente es sqrt(0.94)=0.969536
sd(estim)

#Aproximacion de la f.d.p
hist(estim,freq=FALSE)
curve(dnorm(x,12,sqrt(0.94)),col=2,add=TRUE)


#Ejercicio 6
#generamos las 1000 muestras de X e Y
set.seed(1)
mx2=replicate(1000,rnorm(50,2,sqrt(3)))
my2=replicate(1000,rnorm(50,3,sqrt(5)))

#calculamos el estimador promX - promY
promX=apply(mx2,2,mean)
promY=apply(my2,2,mean) #ese 2 es para que calcule el promedio por columnas

estim= promX - promY
#recordemos que el estimador es una v.a.

#Aproximacion de la esperanza del estimador, teoricamente es 12
mean(estim)

#Aproximacion varianza del estimador, teoricamente es 47/50=0.94
var(estim)

#Aproximacion error tipico estimador, teoricamente es sqrt(0.94)=0.969536
sd(estim)

#Aproximacion de la f.d.p
hist(estim,freq=FALSE)
curve(dnorm(x,-1,sqrt(8/50)),col=2,add=TRUE)

