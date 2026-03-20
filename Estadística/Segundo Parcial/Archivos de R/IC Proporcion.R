#DISTRIB MUESTRAL DE LA PROPORCION POBLACIONAL

#Supongamos que el 10% de la produccion de chips es defectuosa. Se toman muestras diarias de 100 chips
#si aisgnamos 1=defec, 0 = no defectuoso
#entonces este proceso corresponde a una distr binomial

?rbinom #genera M.A.S de una distr binomial

#generamos por simulacion 500 dias de muestreo
set.seed(1)
matriz.p=replicate(500,rbinom(100,1,0.1))
matriz.p
#cada columna es una muestra, tenemos 500 muestras
#el tamanio de cada muestra es 100

nro_defectos=colSums(matriz.p) #es la suma de cada columna, osea suma las filas de cada columna
head(nro_defectos) #aparecen solo los primeros

mean(nro_defectos)

p.estimado=nro_defectos/100
head(p.estimado)

mean(p.estimado)

hist(p.estimado,freq=FALSE)
curve(dnorm(x,0.1,err.tipico),0,0.2,col=2,add=TRUE)
#proporcion muestral = promedio de la v.a X de bernoulli
#como la muestra es grande, el promedio tiende a ser normal 

var(p.estimado) #var=p*(1-p)/n
0.1*0.9/100
err.tipico=sqrt(var(p.estimado))
err.tipico



###############################
#INTERVALO DE CONFIANZA PARA PROPORCIONES POBLACIONALES 
#EJERCICIO 9.54
n=100
sum.x=8
nc=0.98
alfa=1-nc
p.estimado=sum.x/n

z.alfa=qnorm(1-alfa/2)
z.alfa

err.est = z.alfa * sqrt(p.estimado * (1-p.estimado) / n)
err.est

LIC=p.estimado- err.est
LSC=p.estimado + err.est
LIC;LSC

#EJERCICIO 9.53
n=1000
sum.x=228
nc=0.99
alfa=1-nc
p.estimado=sum.x/n
p.estimado

z.alfa=qnorm(1-alfa/2)
z.alfa

err.est = z.alfa * sqrt(p.estimado * (1-p.estimado) / n)
err.est

LIC=p.estimado- err.est
LSC=p.estimado + err.est
LIC;LSC

#EJERCICIO 9.6
nc=0.99
alfa=1-nc
err.est=0.05

p=0.08 #tomamos el del anterior

z.alfa=qnorm(1-alfa/2)
z.alfa

n=z.alfa^2 * p * (1-p) / err.est^2
ceiling(n)