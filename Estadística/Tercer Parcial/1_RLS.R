#############################
# PRACTICA DE REGRESION LINEAL SIMPLE

# DATOS = pares ordenados (x,y)
x = c(4.6, 4.2, 4.8, 5.5, 6.2, 5.9, 5.7, 6.8, 6.2, 4.8) #grosor (cm)
y = c(8.1, 8.8, 8.4, 10.5, 11.8, 11.2, 10.9, 15.1, 14.2, 12)#tiempo corte (min)
n = length(x) # tamaño muestral = nro de pares ordenados

# MEDIDAS DESCRIPTIVAS BIDIMENSIONALES
vecmed = c(mean(x), mean(y))
vecmed
# en promedio el grosor es de 5.47 cm, y el tiempo de corte de 11.10 min

# GRAFICO DE DISPERSION
plot(x,y, main = "Grafico de dispersion Grosor vs Tiempo Corte")
abline(v = mean(x), col =2)
abline(h = mean(y), col =2)

# COVARIANZA
Sxy = sum((x - mean(x))*(y - mean(y)))/n
Sxy

cov(x,y)*(n-1)/n # ojo con la función "cov" - dividida para "n-1"

# como covarianza es POSITIVA, la relación entre X y Y es DP

##################################3
# MODELOS DE REGRESION:
# Suponiendo que se cumplen los 4 supuestos de la RLS
# Linealidad, Homocedasticidad, Normalidad e Independencia:
# Los betas se estiman por el metodo de minimos cuadrados Ordinarios MCO

Sxx = sum((x - mean(x))*(x - mean(x)))/n
Sxx

Beta_1 = Sxy / Sxx
Beta_1

Beta_0 = mean(y) - Beta_1 * mean(x)
Beta_0

# Modelo RLS estimado: Y = 1.675 + 2.336 X + E
plot(x,y)
abline(a = Beta_0, b = Beta_1, col = 2) # Modelo Y = a + bX

# Proyecciones del modelo
Proy = Beta_0 + Beta_1*x
Proy

points(x, Proy, col = 2) # añadir las proyecciones al grafico

resid = y - Proy
resid

# verificar el promedio nulo de los residuos
mean(resid)

# Calcular la suma cuadrada de residuos
SCR = sum(resid^2)
SCR #esta suma cuadrada de residuos es MINIMA (MCO)

# histograma de residuos
hist(resid)

# Estimacion de la varianza homocedastica de los errores
sigma2 = SCR/ (n - 2)
sigma2

# INFERENCIA SOBRE LOS BETAS
# Calcular los errores tipicos
# error tipico para Beta_0
err.tip.Beta0 = sqrt(sigma2)*sqrt(1/n + (mean(x)^2)/(n*Sxx))
err.tip.Beta0

#error tipico para Beta_1
err.tip.Beta1 = sqrt(sigma2)/ sqrt(Sxx * n)
err.tip.Beta1

#Estad. contraste Beta_0
Ttest.Beta0 = Beta_0 /err.tip.Beta0
Ttest.Beta0

#P-valor Beta_0 
Pvalor.Beta0 = 2*pt(Ttest.Beta0, n-2)
Pvalor.Beta0 # como es mayor al alfa, Beta cero se anula!!
# La intersección de la regresión es NULA

#Estad. contraste Beta_1
Ttest.Beta1 = Beta_1 /err.tip.Beta1
Ttest.Beta1

#P-valor Beta_1 
Pvalor.Beta1 = 2*(1 - pt(Ttest.Beta1, n-2))
Pvalor.Beta1 # como es menor al alfa, Beta 1 NO se anula!!
# La pendiente de la recta NO se anula (Y si es funcion de X)

########################
# COEFICIENTE DE DETERMINACION = R CUADRADO
SCT = sum((y - mean(y))^2)
SCT

R2 = 1 - SCR/SCT
R2

########################3
# PRUEBA F
SCReg = sum((Proy - mean(y))^2)
SCReg

SCReg + SCR
SCT # descomposicion de variabilidad: SCT = SCR + SCReg

Ftest = (SCReg/(2-1)) / (SCR/(n-2))
Ftest

Pvalor.F = 1 - pf(Ftest, 2-1, n-2)
Pvalor.F #muy bajo, se rechaza la H0 de independencia de Y
# Y si depende de X

#####################################
# FUNCION AUTOMATICA = lm = LINEAR MODEL
?lm
modelo = lm(y ~ x)
summary(modelo)

##########################3
# PREDICCIONES DEL MODELO
x
y
# queremos predecir el tiempo medio de corte de una
#lamina con grosor de 5.0 cm (no observado)
x0 = 5.0

?predict.lm
# quiero predecir el tiempo medio de corte (Ic para la recta)
new = data.frame(x = x0)
# estimacion de la media condicionada = IC (recta)
predict(modelo, newdata = new, interval = "confidence")

# estimacion de la prediccion puntual = IC(prediccion)
predict(modelo, newdata = new, interval = "prediction")

y0 = Beta_0 + Beta_1*x0
y0 # proyeccion del X0 en el modelo RLS

plot(x, y)
abline(modelo, col = 2)
points(x0, y0, col = 2)