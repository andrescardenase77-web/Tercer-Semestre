###########################
# PRACTICA DE VARIABLES ALEATORIAS

############################
# V.A. DISCRETA

# Ejercicio de cursos matriculados (apuntes)
x = 1:7
fx = c(0.01, 0.03, 0.13, 0.25, 0.39, 0.17, 0.02)

sum(fx) # comprobar suma f(x) = 1

plot(x, fx, type = "h") # f.d.p. (funcion masa)

Fx = cumsum(fx) # funcion de distr. acumulada F(X) 
Fx

plot(x, Fx, type = "l") # F.D.A (acumulada)

# Calculo de probabilidad
# Probab de tome dos cursos
fx[2] # el valor de la función en la 2da posicion del vector
# Ojo: x coincide con las posiciones del vector

# Probab que tome entre 3 y 5 cursos
fx[3] + fx[4] + fx[5] # usando f.d.p.
Fx[5] - Fx[2] # usando la F.D.A

# Media o Esperanza Matematica
mu = sum(x*fx)
mu # valor mas probable de X

# Varianza de x 
var.x = sum((x - mu)^2 * fx) # definicion de varianza
var.x

sum(x^2 *fx) - mu^2  # propiedad de varianza

# Media y varianza de una funcion de una v.a.
y = 60*x + 10 # Y = función de X

sum(y*fx) # esperanza de una funcion de X

60 * mu + 10 # propiedades de la esperanza matematica
 
############################
# V.A. CONTINUA

# Ejercicio venta de grava semanal

# Construir la f.d.p.
y = function(x) {
  y = (3/2)*(1 - x^2)
  y[x<0 | x>1] = 0
  return(y)
}

curve(y, -1, 2) #graficar funciones

# Comprobar la propiedad del area total = 1
fx = function(x) {(3/2)*(1 - x^2)}

integrate(fx, 0, 1) #integral de fx entre 0 y 1
integrate(fx, 0, 1)$value #devuelve solo la integral

# calcule la probab de vender entre 0.3 y 05 toneladas de grava a la semana
integrate(fx, 0.3, 0.5)$value # P(0.3 < X < 0.5) = 0.251 (25.1%)

# Media o esperanza matematica de X
fx.mu = function(x) {x*(3/2)*(1 - x^2)}
mu = integrate(fx.mu, 0, 1)$value 
mu 

# Varianza de X
fx.2 = function(x) {(x^2)*(3/2)*(1 - x^2)}
Ex2 = integrate(fx.2, 0, 1)$value
sigma2 = Ex2 - mu^2
sigma2 

# Desviacion estandar de X
sigma = sqrt(sigma2)
sigma

###############################
# TECNICAS DE CONTEO
?factorial

# Permutaciones

# Combinaciones

