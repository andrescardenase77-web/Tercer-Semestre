#DISTRIBUCION MUESTRAL DE LA VARIANZA
#supongamos que tenemos 200 muestras de tamano 50
# de una poblacion normal con media=1 y varianza =2
set.seed(123)
datos=replicate(200,rnorm(50,1,sqrt(2)))

#probamos la simulacion
hist(datos[,1],freq=FALSE) #primera muestra
curve(dnorm(x,1,sqrt(2))-3,4,col=2,add=TRUE)

#calculamos las varianzas muestrales
?apply #aplly, saplly, lappy

var.est=apply(datos,2,var) #calcula las varianzas por columnas
head(var.est) #varianzas muestrales simuladas en 200 muestras

#aproximacion muestral
mean(var.est)

hist(var.est)

#Distribucion Muestral
chi.est = (50-1) * var.est/2 #formula estadistico pivote

hist(chi.est,freq=FALSE)
curve(dchisq(x,50-1),20,80,col=2,add=TRUE)

##########################
#INTERVALO DE CONFIANZA PARA SIGMA
#EJERCICIO 9.72
n=20
s2=16
nc=0.98
alfa=1-0.98

chi.inf=qchisq(alfa/2,n-1)
chi.sup=qchisq(1-alfa/2,n-1)

chi.inf;chi.sup

LIC_sigma2= (n-1) * s2 / chi.sup #aqui es el chi.sup pq como es mayor al dividir da un resultado pequeno
LSC_sigma2= (n-1) * s2 / chi.inf #usas el inferior pq como es pequeno da resultado mas grande al dividir
LIC_sigma2;LSC_sigma2

#EJERCICIO 9.71
datos=c(1.9,2.4,3.0,3.5,4.2)
n=length(datos)
nc=0.95
s2=var(datos)
alfa=1-nc


chi.inf=qchisq(alfa/2,n-1)
chi.sup=qchisq(1-alfa/2,n-1)

chi.inf;chi.sup

LIC_sigma2= (n-1) * s2 / chi.sup #aqui es el chi.sup pq como es mayor al dividir da un resultado pequeno
LSC_sigma2= (n-1) * s2 / chi.inf #usas el inferior pq como es pequeno da resultado mas grande al dividir
LIC_sigma2;LSC_sigma2
#la conclusion es que sigma2 si puede ser 1 ya que esta dentro de los limites (es probable que sea 1)