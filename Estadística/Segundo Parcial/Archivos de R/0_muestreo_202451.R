#################################
# PRACTICA DE MUESTREO EN R

##############################
# funciones b?sicas en R
?sample #realiza muestreo aleatorio simple
?set.seed #fija la semilla del algoritmo de generacion aleatorio

##############################
# MUESTREO ALEATORIO SIMPLE - sin reemplazamiento
# las probabilidades de seleccion de cada individuo son EQUIPROBABLES
poblacion = 1:6 #lanzamiento de un dado
sample(poblacion) 
sample(poblacion) 

set.seed(1) 
sample(poblacion) 

sample(poblacion, size = 3)
sample(poblacion, size = 3)

set.seed(12) 
poblacion = c("a","b","c","d","e") 
sample(poblacion) 
sample(poblacion, size = 3)
sample(poblacion, size = 3)

#del listado de 32 estudiantes seleccionar una muestra alteatoria simple de tamanio 5
set.seed(1)
poblacion=1:32
sample(poblacion,size=5)

##############################
# MUESTREO ALEATORIO SIMPLE - con reemplazamiento
set.seed(1)
poblacion = 1:6 #lanzamiento de un dado

sample(poblacion, size = 7) # error!!
sample(poblacion, size = 7, replace = TRUE) #osea que hay reposicion, salen repetidos
# probab de seleccion son equiprobables y CONSTANTES

##############################
# MUESTREO SISTEMATICO
set.seed(1)
poblacion = 1:30 #listado de estudiantes
n = 5  # tamanio muestral

k = length(poblacion)/n # nro de subgrupos = salto
inicio = sample(1:k,1) #semilla del 1er grupo
inicio

muestra = poblacion[seq(from= inicio, to =length(poblacion),  by = k)]
muestra # seleccion secuencial con saltos k a partir de la semilla
# Condicion: tener un listado ordenado de la poblacion
##############################
# MUESTREO ESTRATIFICADO: poblacion esta agrupada en estratos:
# ESTRATO: Homogeneidad interna, Heterogeneidad externa
set.seed(123)
poblacion <- data.frame(ID = 1:100, 
                        Estrato = sample(c("A", "B", "C"), 
                                         100, replace = TRUE))
poblacion

table(poblacion$Estrato)

# Seleccionar una muestra de 5 por estrato
muestra <- do.call(rbind, 
                   lapply(split(poblacion, poblacion$Estrato), 
                          function(estrato) {
  estrato[sample(1:nrow(estrato), 5), ]
}))

muestra

##############################
# MUESTREO POR CONGLOMERADOS: Poblacion esta agrupada por conglomerados
# Conglomerado: Heterogeneo interno, Homogeneo externo.
set.seed(123)
poblacion <- data.frame(ID = 1:100, 
                        Conglomerado = sample(1:10, 
                                              100, replace = TRUE))

poblacion

# Seleccionar 3 conglomerados
conglomerados <- sample(unique(poblacion$Conglomerado), 3)
conglomerados

# Filtrar los elementos seleccionados
muestra<- poblacion[poblacion$Conglomerado %in% 
                      conglomerados, ]

muestra
# MAS de conglomerados + minicenso en cada conglomerado seleccionado
#############################
#PRINCIPIOS DE SIMULACION ESTADISTICA
# 1. fijar una semilla
# 2. generar muestras aleatorias
# 3. Calcular estadisticos o estimadores muestrales
# 4. Obtener los valores teoricos
# 5. Analizar los errores de simulacion

# Ejemplos: simulacion de probabilidades

set.seed(123) #paso 1

lanzamientos <- sample(c("Cara", "Cruz"), 10, 
                       replace = TRUE)
lanzamientos # paso 2

table(lanzamientos)
prop.table(table(lanzamientos)) 
resul.sim = c(0.6, 0.4) #paso 3

dbinom(1,1,0.5) # modelo de probab. teorico
resul.teor = c(0.5, 0.5) # paso 4
  
error.sim = resul.sim - resul.teor
error.sim # error de simulacion
mean(error.sim)

error.abs = abs(error.sim)
error.abs # error absoluto
mean(error.abs)

error.rel = resul.sim / resul.teor
error.rel #error relativo
mean(error.rel)

error.cuad = error.sim^2
error.cuad #error cuadratico
mean(error.cuad)

#################################
# MAS para v.a. usando distribuciones de probabilidad
?rbinom
?rhyper
?rnorm
?rexp
?runif

# MAS de v.a. Z de tama?o 100
set.seed(1)
muestra.Z = rnorm(100)
muestra.Z

hist(muestra.Z)

prom=mean(muestra.Z)
desv=sd(muestra.Z)
prom;desv

# MAS de v.a. X con distr normal, media 5 y sigma 2, tama?o 500
set.seed(1)
muestra.norm = rnorm(500, mean = 5, sd = 2)
muestra.norm

hist(muestra.norm)

# MAS de v.a. uniforme U(10, 30), con n = 100
set.seed(1)
?runif
muestra.unif = runif(100, 10, 30)
muestra.unif

hist(muestra.unif, freq = FALSE)

curve(dunif(x,10,30), 10, 30, col =2, add = TRUE)