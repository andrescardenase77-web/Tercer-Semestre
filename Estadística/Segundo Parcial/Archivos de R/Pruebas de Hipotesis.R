#PRUEBAS DE HIPOTESIS
#EJERCICIO 10.19

mu.0=800
sigma=40
n=30
prom=788
alfa=0.05

D=prom-mu.0 #discrepancia
D

#asumiendo normalidad, el modelo H0 es el siguiente:
curve(dnorm(x,mu.0,sigma),700,900,main="Modelo H0")
abline(v=prom, col=2)
abline(v=mu.0,col=3) #la distancia entre esas 2 lineas es la discrepancia

#Estadistico de contraste
z.test=D/(sigma/sqrt(n))
z.test


curve(dnorm(x),-3,3,main="Modelo H0 estandarizado")
abline(v=0, col=2)
abline(v=z.test,col=3) #la distancia entre esas 2 lineas es la discrepancia estandarizada

#Calculo del P-Valor
p.cola=pnorm(z.test)
p.cola
p.val=2*p.cola #esto haces pq es una prueba bilateral
p.val

#Decision:
p.val < alfa
#H0 no se rechaza!!!


#########################
#Ejercicio 10.25
datos=c(10.2,9.7,10.1,10.3,10.1,9.8,9.9,10.4,10.3,9.8)
n=length(datos)
prom=mean(datos)
s=sd(datos)
mu.0=10

#si esto fuera IC, usarias el estadistico pivote T
#pues dist normal, no conoces sigma y poblacion pequena

alfa=0.01
T.test=(prom-mu.0)/(s/sqrt(n))
T.test

P.valor=2*(1-pt(T.test,n-1))
#ese es con el 1- pt porque el T.test es mayor a 0 
P.valor

#P. valor es 0.46, lo cual es mayor que el alfa = 0.01, por tanto
#No se rechaza H0


################################
#Ejercicio 10.20
n=64
prom=5.23
s=0.24

mu.0=5.5
alfa=0.05
#No dice que sea normal, pero n es grande

#H0: mu=5.5
#H1: mu<5.5 es unilateral izquierda

alfa=0.05

Z.test=(prom-mu.0)/(s/sqrt(n))
Z.test

P.valor=pnorm(Z.test) #no haces lo del 1 - pnorm pq Z.test es negativo
P.valor

P.valor>alfa
#Rechazo el H0 pq el P.valor es menor que alfa
#Osea la media del contenido de palomitas es menor a 5.5 oz con un nivel de significancia de 5%


#########################################################
#PRUEBAS DE HIPOTESIS CON PROPORCIONES
#EJERCICIO 10.56
p.0=40/100

#H0: p=40
#H1: p>40

n=15
p.est=8/n

alfa=0.05

#SI ERES PURISTA, NO PODRIAS RESOLVERLO PQ N=15, ES PEQUENO, OSEA NO PUEDES USAR Z
#de todos modos lo haremos xD

Z.test=(p.est-p.0)/ sqrt(p.0 * (1-p.0) / n)
#recuerda que para pruebas de hipotesis cambias p por p.0, no te confundas con cambiarlo por el
#estimador que hacias en IC, aqui el p que pones no es p techo sino p_0
Z.test

P.valor = 1-pnorm(Z.test)
P.valor

P.valor>alfa
#Como es verdadero no se rechaza H0
#osea que no, la proporcion de adultos que creen eso no aumento


###########################################
#Ejercicio 10.60
p.0=25/100
n=90
p.est=28/n

#H0: p<=25/100
#H1: p > de 25/100

alfa=0.05

Z.test=(p.est-p.0)/sqrt(p.0*(1-p.0)/n)
Z.test

P.valor =(1-pnorm(Z.test))
P.valor

P.valor>alfa
#Como es verdadero, no se rechaza H0
#Osea que como maximo (a lo mas) el 25% va en bici con un nivel de significacion del 5%

