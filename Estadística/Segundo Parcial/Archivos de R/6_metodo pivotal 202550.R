##########################3
# METODO PIVOTAL

# EJERCICIO 3 PORTAFOLIO (INFORMATICA)
# X = normal, media = 2, varianza = 3
# Y = normal, media = 3, varianza = 5
?rnorm
set.seed(1)
mX = rnorm(50, mean = 2, sd = sqrt(3)) # m.a.s (X) n = 50
mY = rnorm(50, mean = 3, sd = sqrt(5)) # m.a.s (Y) n = 50

# construimos la v.a. 3X+2Y
m.v.a. = 3 * mX + 2 * mY
m.v.a.

# aprox. esperanza
mean(m.v.a.) # E[3X+2Y] = 12

# aprox. error muestral para la media
mean(m.v.a.) - 12

# aprox. varianza
var(m.v.a.) # V[3X+2Y] = 47

# aprox. f.d.p (3X+2Y)
hist(m.v.a., freq = FALSE) # aprox f.d.p (v.a.)
curve(dnorm(x, 12, sqrt(47)), col = 2, add = TRUE) #distr. teo (prop. reprod. normal)

###########################
# EJERCICIO 5 - PORTAFOLIO (INFORMATICA)

# generamos las 1000 m.a.s. para X y para Y
set.seed(1)
mx2 = replicate(1000, rnorm(50, mean = 2, sd = sqrt(3)))
my2 = replicate(1000, rnorm(50, mean = 3, sd = sqrt(5))) 

# calculamos el estimador 3*promX + 2*promY 
# ?colMeans, ?apply, ?lapply, ?sapply
promx = apply(mx2, 2 ,mean)
promy = apply(my2, 2 ,mean)

estim = 3*promx + 2*promy # v.a. = estimador 3*promX + 2*promY 

# aprox esperanza de 3*promX + 2*promY 
mean(estim) # E[3*promX + 2*promY] = 12

# aprox varianza de 3*promX + 2*promY 
var(estim) # V[3*promX + 2*promY] = 47/450 = 0.94

# aprox error tipico de 3*promX + 2*promY 
sd(estim) # EE[3*promX + 2*promY] = sqrt(47/450)
sqrt(47/50)

# aprox f.d.p. de 3*promX + 2*promY (distrib. muestral)
hist(estim, freq = FALSE)
curve(dnorm(x, 12, sqrt(47/50)), col = 2, add = TRUE) #distr.muestral

