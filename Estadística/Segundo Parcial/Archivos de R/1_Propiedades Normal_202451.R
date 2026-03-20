################################
# PROPIEDADES DE LA DISTRIB. NORMAL

###################################
# PROPIEDAD REPRODUCTIVA DE LA DISTRIBUCION NORMAL

# generamos tres m.a.s normales con parametros distintos, con n = 1000
set.seed(1234) #fijamos semillas

m1 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m2 <- rnorm(1000, mean =2, sd = sqrt(3)) # N(2, raiz(3)) - Var2 = 3
m3 <- rnorm(1000, mean =3, sd = sqrt(4)) # N(3, raiz(4)) - Var3 = 4

# sumamos las muestras
m.sum <- m1+m2+m3

# estadisticos descriptivos
mean(m.sum) # media de la suma es suma de las medias
var(m.sum) #varianza de la suma es la suma de varianzas

# histograma de la suma 
hist(m.sum, freq = FALSE, ylim = c(0, 0.15)) 
curve(dnorm(x, 6, sqrt(9)), -3, 18, add = TRUE, col = 2)


###################################
# FORMULA DE ESTANDARIZACION APLICADA A LA NORMAL
# tomamos la m.a.s m3 -> N(3, raiz(4))

hist(m3, freq = FALSE) 
mu <- mean(m3)
sigma <- sd(m3)
curve(dnorm(x, 3, sqrt(4)), -3, 18, add = TRUE, col = 2)

z <- (m3 - mu)/sigma
hist(z, freq = FALSE)
curve(dnorm(x, 0, sqrt(1)), -4, 4, add = TRUE, col = 3)
mean(z)
sd(z)

curve(dnorm(x, 3, sqrt(4)), -4, 10, col = 2, ylim = c(0, 0.4))
curve(dnorm(x, 0, sqrt(1)), -4, 10, add = TRUE, col = 3)

###################################
# DISTRIBUCION CHI CUADRADA
# generamos una matriz con 30 m.a.s. de v.a. Z con n = 1000 cada una
set.seed(1)
matriz.z <- replicate(1000, rnorm(30)) # 30 filas, 1000 columnas
hist(matriz.z[1,])

matriz.z2 <- matriz.z^2 #elevamos al cuadrado cada v.a. Z

# generamos 1000 v.a. chi cuadrada sumando cada columna
datos.chi <- colSums(matriz.z2)

# histograma de los datos simulados
hist(datos.chi, freq = FALSE)
curve(dchisq(x, 30), 0, 60, col = 2, add = TRUE)
# observe que la distribucion chi cuadrada tiene 30 grados de libertad

# media teorica = n
mean(datos.chi) # promedio muestral simulado

# varianza = 2n
var(datos.chi)# varianza muestral simulada

###################################
# DISTRIBUCION T DE STUDENT

# generamos una m.a.s. de 1000 v.a. Z
datos.z <- rnorm(1000)

# Construimos 1000 variables T utilizando la v.a. chi anterior
# ojo: g.l.(chi cuadrada) = 30
datos.t <- datos.z/(sqrt(datos.chi/30))

# histograma de los datos simulados
hist(datos.t, freq = FALSE, ylim =c(0, 0.4))
curve(dt(x, 30), -3, 3, col = 2, add = TRUE)

# media teorica = 0
mean(datos.t) #promedio muestral simulado

# varianza = n/(n-2)
30/28 # sigma cuadrada teorica
var(datos.t) # varianza muestral

###################################
# DISTRIBUCION F DE SNEDECOR

# Simularemos 1000 v.a. chi cuadrada, con 20 grados de libertad
set.seed(1)
matriz.z <- replicate(1000, rnorm(20))
matriz.z2 <- matriz.z^2 #elevamos al cuadrado cada v.a. Z
datos.chi2 <- colSums(matriz.z2)

# Construimos la v.a. F
datos.f <- (datos.chi/30)/(datos.chi2/20)

# histograma de los datos simulados
hist(datos.f, freq = FALSE, ylim = c(0, 1.1))
curve(df(x, 30, 20), 0, 4, col = 2, add = TRUE)

# media = n/(n-2)
mean(datos.f)
30/28


# histograma de los datos simulados
hist(datos.chi, freq = FALSE)
curve(dchisq(x, 30), 0, 60, col = 2, add = TRUE)
curve(dnorm(x,30,sqrt(60)), 0, 60, col = 3, add = TRUE)

#################################################################################
#################################################################################
# INTERVALO DE CONFIANZA PARA LA MEDIA
#EJERCICIO 9.7
#datos
prom=23500
n=100
desv=3900
nc=-0.99

#condiciones: Normalidad, muestra grande y sigma desconocido
#estadistico pivote z
alfa=1+nc
z.alfa=qnorm(1-alfa/2)
z.alfa

#esto es para ver si usando t vale 
qt(1-alfa/2,n-1)
#como puedes ver se asemeja, pero no es igual pq n aun es muy pequeno (100)

#error estimado
err=z.alfa*desv/sqrt(n)
err

#limites de confianza
LIC=prom-err
LSC=prom+err
LIC;LSC


##############################################
#Distribucion muestral del promedio bajo
#T de STUDENT

#Condiciones: poblacion es normal, muestra es pequeña

set.seed(123) #fijamos semillas

m1 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m2 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m3 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2
m4 <- rnorm(1000, mean =1, sd = sqrt(2)) # N(1, raiz(2)) - Var1 = 2

prom=(m1+m2+m3+m4)/4 #promedio de x1,x2,x3,x4

#asumiremos que la varianza poblacional (sigma2=2) es desconocida
#usaremos la varianza muestral

S2=var(prom) #varianza muestral

#error tipico
err.est=sqrt(S2/4)
err.est

sqrt(2/4) #hay mucha diferencia entre las varianzas teoricas y estimadas

hist((prom-1)/sqrt(2/4),freq=FALSE)
curve(dnorm(x),-6,6,col=2,add=TRUE)
curve(dt(x,4-1),-6,6,col=3,add=TRUE) #recuerda que los grados de libertad es n-1




###################################
#EJERCICIO 9.15

n=12
prom=48.5
S=1.5
nc=0.9
alfa=0.1

T.alfa = qt(1-alfa/2,n-1)
T.alfa

error_estimacion=T.alfa * S / sqrt(n)

LIC=prom-error_estimacion
LSC=prom+error_estimacion

LIC;LSC

###################################
#EJERCICIO 9.13
datos=c(1.01,0.97,1.03,1.04,0.99,0.98,0.99,1.01,1.03)
n=length(datos)
n
s2=var(datos)
S=sd(datos)
prom=mean(datos)

nc=0.99
alfa=1-0.99

T.alfa = qt(1-alfa/2,n-1)
T.alfa

error_estimacion=T.alfa * S / sqrt(n)

LIC=prom-error_estimacion
LSC=prom+error_estimacion
LIC;LSC

t.test(datos, conf.level=0.99)

#############################
#Convergencia entre la distr. T y la distr Z
curve(dnorm(x),-3,3) #distribucion z normal
curve(dt(x,3),-3,3,col=2,add=TRUE) #distribucion t con 3 grados de libertad
curve(dt(x,15),-3,3,col=4,add=TRUE) #distribucion t con 15 grados de libertad


#################################################
#TAMAÑO MUESTRAL
#EJERCICIO 9.4
sigma=40 #desviacion estandar poblacional
n=30
x_prom=780
nc=0.96
alfa=1-nc
alfa

Z.alfa=qnorm(1-alfa/2)
Z.alfa

error_estimacion=Z.alfa * sigma / sqrt(n)

LIC=x_prom-error_estimacion
LSC=x_prom+error_estimacion
LIC;LSC

#EJERCICIO 9.8
sigma=40
nc=0.96
alfa=1-nc
alfa

error=10

Z.alfa=qnorm(1-alfa/2)
Z.alfa


n=(Z.alfa * sigma / error)^2
n
#PARA EL CALCULO DE N, EL VALOR NO SE TRUNCA SINO QUE SE APROXIMA AL ENTERO SUPERIOR 
#"ceilling"
ceiling(n)