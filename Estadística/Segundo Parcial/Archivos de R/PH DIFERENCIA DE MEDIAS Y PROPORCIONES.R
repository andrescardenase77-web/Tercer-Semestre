######################################
#Pruebas de hipotesis para 2 poblaciones

######################################DIFERENCIA DE MEDIAS

#EJERCICIO 10.39
c1=c(102, 86, 98, 109, 92)
c2=c(81, 165, 97, 134, 92, 87, 114)
alfa=0.1

D=-10

prom1=mean(c1)
prom2=mean(c2)
n1=length(c1)
n2=length(c2)

s1=sd(c1)
s2=sd(c2)

#H0: 	mu_1 – mu_2 = -10
#H1: 	mu_1 – mu_2 > -10

s.c=sqrt(((n1-1)*s1^2 + (n2-1)*s2^2)/(n1+n2-2))

T.test=((prom1-prom2)-D)/(s.c * sqrt(1/n1 + 1/n2))
T.test #es negativo

p.valor=1-pt(T.test,n1+n2-2) ##CORRIGE LO DE ANTES, COMO ES COLA DERECHA ES 1-
p.valor

p.valor>alfa

#Como el p.valor es mayor que alfa la H0 no se rechaza
#La duracion media de las peliculas de la compania 2 duran 10 min mas que de la compania 1

###funcion t.test

t.test(c1,c2,mu=-10,alternative="greater",var.equal=TRUE)



#############################
#Ejercicio 10.31
#H0: mu_1 >= mu_2 + 12
#H1: mu_2 < mu_2 + 12

#H0: mu_1-mu_2 = 12
#H1: mu_1 - mu_2 < 12

D=12

alfa = 0.05

#Asumiremos normalidad y varianzas diferentes

n1=50
n2=50
prom1=86.7
s1=6.28
prom2=77.8
s2=5.61

alfa=0.05

T.test=(prom1-prom2-D) / sqrt(s1^2/n1 + s2^2/n2)
T.test

num=(s1^2/n1 + s2^2/n2)^2
denom=(s1^2/n1)^2/(n1-1) + (s2^2/n2)^2/(n2-1)
gl=ceiling(num/denom)

p.valor= pt(T.test,gl)  #es pq la alternativa esta a la izquierda
p.valor

p.valor>alfa

#Como p.valor es menor que alfa la H0 se rechaza
#El hilo A no excede al hilo B


#############################
#EJERCICIO 10.63
p1.est=63/100
p2.est=59/125
n1=100
n2=125
alfa=0.05

#H0: p1=p2
#H1: p1 diferente p2

D=0

Z.test= (p1.est-p2.est - D) / sqrt(p1.est*(1-p1.est)/n1 + p2.est*(1-p2.est)/n2)
Z.test

p.valor=2*(1-pnorm(Z.test))
p.valor

p.valor>alfa

#SE RECHAZA H0


#####
#Ejercicio 10.43
radial=c(4.2,4.7,6.6,7,6.7,4.5,5.7,6,7.4,4.9,6.1,5.2)
centuradas=c(4.1,4.9,6.2,6.9,6.8,4.4,5.7,5.8,6.9,4.7,6.0,4.9)

alfa=0.05

#H0: mu_radial = mu_centuradas
#H1: mu_radial > mu_centiurada

dif=radial-centuradas #nueva v.a.
prom=mean(dif)
s=sd(dif)
n=length(dif)
D=0

T.test=(prom-D)/(s/sqrt(n))
T.test

p.valor=1-pt(T.test,n-1)
p.valor

p.valor>alfa

#SE RECHAZA LA H0
