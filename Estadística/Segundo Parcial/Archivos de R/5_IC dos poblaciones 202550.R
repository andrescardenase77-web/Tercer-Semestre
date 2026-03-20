########################
# INTERVALOS DE CONFIANZA - DOS POBLACIONES

########################
# IC DIF MEDIAS INDEP. NORMALES Y SIGMAS CONOCIDAS
# Ejercicio 9.35

n1 = 25
prom1 = 80
sigma1 = 5
n2 = 36
prom2 = 75
sigma2 = 3
nc = 0.94
alfa = 1 - nc

Z.alfa = qnorm(1 - alfa/2)
Z.alfa

err.est = Z.alfa * sqrt((sigma1^2)/n1 + (sigma2^2)/n2)
err.est

dif.est = prom1 - prom2
dif.est

LIC = dif.est - err.est
LSC = dif.est + err.est
LIC; LSC

########################
# IC DIF MEDIAS INDEP. NORMALES, SIGMAS DESCONOCIDAS DISTINTAS
# Ejercicio 9.43 (welch)

n1 = 12
n2 = 12
prom1 = 36300
prom2 = 38100
s1 = 5000
s2 = 6100

nc = 0.95
alfa = 0.05

gl = ((s1^2)/n1 + (s2^2)/n2)^2 /
     ((((s1^2)/n1)^2/(n1-1))+(((s2^2)/n2)^2/(n2-1)))
gl = ceiling(gl)  # g.l. de Welch

T.alfa = qt(1 - alfa/2, gl)
T.alfa

err.est = T.alfa * sqrt((s1^2)/n1 + (s2^2)/n2)
err.est 

LIC = (prom1 - prom2) - err.est
LSC = (prom1 - prom2) + err.est
LIC; LSC

########################
# IC DIF MEDIAS INDEP. NORMALES, SIGMAS DESCONOCIDAS IGUALES
# Ejercicio 9.48 (varianza comun)

n1 = 20
n2 = 20
prom1 = 32.91
prom2 = 30.47
s1 = 1.57
s2 = 1.74

nc = 0.95
alfa = 0.05

gl = n1 + n2 - 2
gl

T.alfa = qt(1 - alfa/2, gl)
T.alfa


Sc = sqrt ((((n1-1)*s1^2)+ (n2-1)*s2^2)/gl)
Sc # desviación estandar comun

err.est = T.alfa * Sc * sqrt(1/n1 + 1/n2)
err.est

LIC = (prom1 - prom2) - err.est
LSC = (prom1 - prom2) + err.est
LIC; LSC

########################
# IC DIF MEDIAS PAREADAS
# Ejercicio 9.47 

pre = c(29.8, 27.9, 22.1, 44.5, 22.2, 43.8, 21.7, 21.9, 28.3, 11.8)
post = c(43.3, 25.4, 24, 88.3, 18.1, 131.2, 34, 32.1, 6.2, 20.3)

Di = post - pre
Di # diferencias individuales

# a partir de aqui, es lo mismo que el IC para la media de Di
prom = mean(Di)
S = sd(Di)
n = length(Di)
alfa = 0.05

n; prom; S

T.alfa = qt(1 - alfa/2, n - 1)
T.alfa

err.est = T.alfa*S/sqrt(n)
err.est

LIC = prom - err.est
LSC = prom + err.est
LIC; LSC

?t.test
t.test(Di, conf.level = 0.95) # IC para una media
t.test(post, pre, paired = TRUE, conf.level = 0.95) # IC muestras pareadas

#EJERCICIO 9.44
nc=0.99
alfa=1-nc
pre=c(34400,45500,36700,32000,48400,32800,38100,30100)
pos=c(36700,46800,37700,31100,47800,36400,38900,31500)
Di=pre-pos #nueva v.a.
prom=mean(Di)
s=sd(Di)
n=length(Di)
n

T.alfa=qt(1-alfa/2,n-1)
err.tipico=s/sqrt(n)
err.est=T.alfa * err.tipico

LIC=prom-err.est
LSC=prom+err.est
LIC;LSC

####################################
# IC PARA DIFERENCIA DE PROPORCIONES
# EJERCICIO 9.66

n1 = 250
p1 = 80/250 # % de mujeres ing. elec
n2 = 175
p2 = 40/175  # % de mujeres ing. quim 
nc = 0.90
alfa = 1 - nc

Z.alfa = qnorm(1 - alfa/2)
Z.alfa

err.est = Z.alfa * sqrt(p1*(1-p1)/n1 + p2*(1-p2)/n2)
err.est 

LIC = (p1 - p2) - err.est
LSC = (p1 - p2) + err.est
LIC; LSC

####################################
# IC PARA COCIENTE DE VARIANZAS
# EJERCICO 9.77

n1 = 12
n2 = 10
s1 = 1
s2 = 0.8
nc = 0.98
alfa = 1 - nc

?qf

F.inf = qf(alfa/2, n1 - 1, n2 - 1)
F.sup = qf(1 - alfa/2, n1 - 1, n2 - 1)
F.inf; F.sup

LIC = ((s1^2)/(s2^2))/F.sup
LSC = ((s1^2)/(s2^2))/F.inf
LIC; LSC
