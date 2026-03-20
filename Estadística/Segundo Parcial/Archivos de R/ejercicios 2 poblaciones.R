# EJERCICIOS DE INFERENCIA EN DOS POBLACIONES

# EJERCICIO 9.43

# DATOS
n1 = 12
n2 = 12
prom1 = 36300
prom2 = 38100
s1 = 5000
s2 = 6100
nc = 0.95
# IC dif medias pob normal, sigmas desconocidas distintas
# estadistico pivote = T de Welch

var.prom1 = s1^2 / n1
var.prom2 = s2^2 / n2
var.dif = var.prom1 + var.prom2

gl = (s1^2/n1 + s2^2/n2)^2 / (((s1^2/n1)^2)/(n1-1))+(((s2^2/n2)^2)/(n2-1))
gl = ceiling(gl) #pendiente

?qt
T.inf = qt(0.025, gl)
T.sup = qt(0.975, gl)

LIC = (prom1 - prom2) + T.inf*sqrt(var.dif)
LSC = (prom1 - prom2) + T.sup*sqrt(var.dif)

# EJERCICIO 10.35
pob1 = c(2.1, 5.3, 1.4, 4.6, 0.9)
pob2 = c(1.9, 0.5, 2.8, 3.1)

n1 = length(pob1) 
n2 = length(pob2)
prom1 = mean(pob1)
prom2 = mean(pob2)
s1 = sd(pob1)
s2 = sd(pob2)

n1; prom1; s1
n2; prom2; s2

var.c = ((n1-1)*s1^2 + (n2-1)*s2^2)/(n1+n2-2)
var.c
S.c = sqrt(var.c)

T.test = (prom1 - prom2) / (S.c*sqrt(1/n1 + 1/n2))
T.test

?pt
Pvalor = 1 - pt(T.test, n1+n2-2)
Pvalor

# EJERCICIO 10.32
n1 = 200 
n2 = 200
prom1 = 70750 
prom2 = 65200
s1 = 6000
s2 = 5000
d0 = 2000

T.test = ((prom1 - prom2) - d0)/sqrt((s1^2) /n1 + (s2^2) /n2)
T.test

gl = (s1^2/n1 + s2^2/n2)^2 / (((s1^2/n1)^2)/(n1-1))+(((s2^2/n2)^2)/(n2-1))
gl = ceiling(gl) 
gl

Pvalor = 2*(1 - pt(T.test, gl))
Pvalor

# EJERCICIO 10.63
n1 = 100
p1 = 63/100
n2 = 125
p2 = 59/125

Z.test = (p1 - p2) / sqrt((p1*(1-p1)/n1)+(p2*(1-p2)/n2))
Z.test

Pvalor = 2*(1-pnorm(Z.test))
Pvalor

# EJERCICIO 10.78
m1 = c(141, 359, 247, 940, 882, 494, 306, 210, 105, 880,
       200, 223, 188, 940, 241, 190, 300, 435, 241, 380)
m2 = c(140, 160, 20, 20, 223, 60, 20, 95, 360, 70,
       220, 400, 217, 58, 235, 380, 200, 175, 85, 65)

var1 = var(m1)
var2 = var(m2)

F.test = var1/var2
F.test

Pvalor = 2* (1 - pf(F.test, 19,19))
Pvalor

# EJERCICIO 10.110
pre = c(10.80, 12.90, 9.59, 8.81, 12, 6.07)
post = c(10.60, 16.60, 17.20, 14, 10.60, 8.60)
dif = pre - post
dif

prom.dif = mean(dif)
s.dif = sd(dif)
          
prom.dif; s.dif

T.test = (prom.dif - 0) /(s.dif/sqrt(6))
T.test


Pvalor = 2*pt(T.test, 6-1)
Pvalor