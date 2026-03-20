#PRACTICA DE VARIABLES ALEATORIAS CONTINUAS
fx=function(x) {x^4*(1-x)^3}
fx(0.5)
fx(0.5)
fx(1)

?curve
curve(fx,0,1,main='funcion x')
#LITERAL A
fy=function(y) {280*y^4*(1-y)^3}
curve(fy,0,1,main='funcion de densidad')
?integrate
integrate(fy,0,1)$value
integrate(fy,0,1)$value
#LITERAL B
integrate(fy,0.5,1)$value
#LITERAL C
integrate(fy,0.8,1)$value

#Esperanza y Varianza
f=function(y){280*y^5*(1-y)^3}
mu=integrate(f,0,1)$value
mu
f2=function(y){280*(y-mu)^2*y^4*(1-y)^3}
sigma2=integrate(f2,0,1)$value
sigma2

#EJERCICIO 3.36
fx=function(x){2-2*x}
curve(fx,0,1)
#LITERAL A
p_menorA=integrate(fx,0,1/3)$value
p_menorA
#LITERAL B
p_mayorA=integrate(fx,0.5,1)$value
p_mayorA
#LITERAL C
p_x_mayor=integrate(fx,0.5,1)$value
p_x_menor=integrate(fx,0,0.75)$value
p_x_interseccion=integrate(fx,0.5,0.75)$value
solicitado=p_x_interseccion/p_x_mayor
solicitado
#ESPERANZA Y VARIANZA DE X
f=function(x){2*x-2*x*x}
mu=integrate(f,0,1)$value
mu
f2=function(x){(x-mu)^2*2*(1-x)}
sigma2=integrate(f2,0,1)$value
sigma2
#ESPERANZA Y VARIANZA DE Y=5X-3
muY=5*mu-3
muY
sigma2Y=25*sigma2
sigma2Y

?dunif #funcion de densidad de X v.a.c uniforme

######### Ejercicio 6.21
A=7
B=10
fx=function(x) {(x/x)/(B-A)}
#Literal A: P(X<8.8)
p=integrate(fx,7,8.8)$value
p

dunif(8.8,7,10) #f.d.p = f(x=8.8)
punif(8.8,7,10) #funcion de distribucion acumulada de una v.a. uniforme

#Literal B: P(X>7.4 && X<9.5)
p=integrate(fx,7.4,9.5)$value
p

#F(9.5)-F(7.4)
punif(9.5,7,10)-punif(7.4,7,10)

#Literal C: P(X>8.5)
p=integrate(fx,8.5,10)$value
p

1-punif(8.5,7,10)

#media
mu=(A+B)/2
mu #en esta ocasion mu es igual a la mediana

#varianza
sigma2=1/12 * (B-A)^2
sigma2

sigma=sqrt(sigma2)
sigma


##### EJERCICIO 6.22
A=0
B=10
#Literal A P(X>7)
punif(10,0,10)-punif(7,0,10)

#Literal B P(X>2 && x<7)
punif(7,0,10)-punif(2,0,10)


######################### 
#DISTRIBUCION NORMAL

#EJERCICIO 6.8
mu=30
sigma=2

#LITERAL A P(X>31.7)
curve(dnorm(x,mean=mu,sd=sigma),20,40)
abline(v=31.7,col=2)
x=31.7
z=(x-mu)/sigma
curve(dnorm(x,mean=0,sd=1),-4,4)
abline(v=0.85,col=2)
#para no integrar, se utilioza la funcion pnorm()=f(x)
#pnorm es la tabla z
probab=1-pnorm(z)
probab
1-pnorm(x,mu,sigma)

#Literal B P(X>29.3 y X<33.5)
pnorm(33.5,mu,sigma)-pnorm(29.3,mu,sigma)

#Literal C P(X<25.5)
pnorm(25.5,mu,sigma)


#EJERCICIO 6.15
mu=15.9
sigma=1.5
curve(dnorm(x,mean=mu,sd=sigma),12,20)
abline(v=0.85,col=2)

#LITERAL A
pnorm(16.22,mu,sigma)-pnorm(13.75,mu,sigma)
#LITERAL B
?qnorm
qnorm(1-0.05,mu,sigma)


#EJERCICIO 6.10
mu=10
sigma=0.03
curve(dnorm(x,mean=mu,sd=sigma),mu-4*sigma,mu+4*sigma)

#LITERAL A
1-pnorm(10.075,mu,sigma)
#LITERAL B
pnorm(10.03,mu,sigma)-pnorm(9.97,mu,sigma)
#LITERAL C
qnorm(0.15,mu,sigma)
