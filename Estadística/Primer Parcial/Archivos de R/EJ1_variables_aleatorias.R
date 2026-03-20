#variables aleatorias
#Ejemplo 1: monedas EJ1
#S={cc,sc,cs,ss}
#X= nro de caras obtenidas = {0,1,2}

x=c(0,1,2)
fx=c(1/4,1/2,1/4)
#grafico f.d.p
plot(x,fx, ylim=c(0,1), type ="h",main="f.d.p.(X)") 
#ese type h es para que salgan las lineas
#ese main es para ponerle titulo

Fx=c(1/4,3/4,1)
#Fx=cumsum(fx)
#grafico f.d.a

#media p esperanza de x
mu=sum(x*fx)
mu
sigma2=sum((x-mu)^2*fx)
sigma2
sigma=sqrt(sigma2)
sigma



#############################################################
x=c(0,1,2,3,4)
fx=c(0.41,0.37,0.16)
###############################################
#Distribucion Binomial
?dbinom #funcion de distribucion f.d.p = f(x)
?pbinom #funcion acumulada = F(x)

#Ejercicio 5.12
n=9 #total de aitos
p=0.25 #probab autos de otro estado
#P(X<4) = 
p0=dbinom(0,n,p) #P(X=0) = f(0) = f(0)
p1=dbinom(1,n,p) #P(X=1) = f(1) = f(1)
p2=dbinom(2,n,p) #P(X=2) = f(2) = f(2)
p3=dbinom(3,n,p) #P(X=3) = f(3) = f(3)
probab=p0+p1+p2+p3
probab
#media de la v.a binomial
mu=n*p
mu

#varianza de la v.a binomial
sigma2=n*p*(1-p)
sigma2

#des. estamdar
sigma=sqrt(sigma2)
sigma

#grafico de la v.a binomial
plot(0:9, dbinom(0:9,n,p),type="h", 
  main="f.d.p. Binom(n=9, p=0.25)")
abline(v=mu,col=2)

#func. distribucion acumulada binomial
F3=pbinom(3,n,p) #F(3) = f(0) + f(1) + f(2) + f(3)
F3


##########################
#Ejercicio 5.10
n=12
p=0.7

p7=dbinom(7,n,p)
p8=dbinom(8,n,p)
p9=dbinom(9,n,p)

probab1=p7+p8+p9
probab1

#literal b
probab2=pbinom(5,n,p)
probab2

# literal c

P8_12 = pbinom(12,n,p) - pbinom(7,n,p)
P8_12
plot(0:12, dbinom(0:12,n,p), type = "h")
#plot(0:12, pbinom(0:12,n,p), type = "h")

mu = n*p
abline(v = mu, col = 2)
mu
sigma2 = n*p*(1-p)
sigma = sqrt(sigma2)
sigma
