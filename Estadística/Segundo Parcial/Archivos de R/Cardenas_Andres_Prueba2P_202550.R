###########################################
# RESOLUCION PRUEBA SEGUNDO PARCIAL - ESTADISTICA A0501
# NOMBRES Y APELLIDOS COMPLETOS:Andres Sebastian Cardenas Erazo
# NRC:22117
# FECHA:30-06-2025
###########################################
# NOTA: # La prueba dura 50 minutos
# y consta de 5 preguntas aleatorias
# Las preguntas de la prueba se encuentran en  aula virtual.
# Debe resolver en este archivo script y registrar sus respuestas
# en dicha prueba.
# Al finalizar su prueba, debe guardar el archivo script con sus 
# datos, de la siguiente manera: "Apellido_Nombre_Prueba1P.R"
# Luego debe subir este archivo al aula virtual, en un plazo 
# maximo de 10 minutos de finalizada la prueba. 
# Si no envia el archivo script, su nota sera de CERO.
# Si su respuesta no coincide con la resolucion en R, su nota 
# sera de CERO.
# No es necesario copiar los enunciados de los ejercicios.
# Debe interpretar todos los resultados y respuestas usando 
# comentarios.
# Trate en lo posible de NO REDONDEAR los calculos

###########################################
# RESOLUCION PREGUNTA 1
n=10
prom=5
s2=0.25

#como no hay mucha informacion fijo un nc=0.95
nc=0.95
alfa=1-nc
T.alfa=qt(1-alfa/2,n-1)
T.alfa #este valor coincide con el literal a

err.est=T.alfa * sqrt(s2/n)
err.est #no coincide
LIC=prom-err.est
LSC=prom+err.est
LIC;LSC #tampoco coinciden los intervalos
###########################################
# RESOLUCION PREGUNTA 2
n=9 #como son muestras pareadas, los gl son n-1=8
pre=c(38,23,35,41,44,29,37,31,38)
post=c(45,25,31,38,50,33,36,40,43)
Di=post-pre #establezco mi nueva v.a.
prom=mean(Di)
s=sd(Di)

#ya que no menciona un nc, lo fijo en 0.95
nc=0.95
alfa=1-nc

T.alfa=qt(1-alfa/2,n-1)
err.est=T.alfa * s/sqrt(n)

LIC=prom-err.est
LSC=prom+err.est
LIC;LSC #ya que 0 pertenece al intervalo podrian ser iguales
#el intervalo coincide con el del literal a

###########################################
# RESOLUCION PREGUNTA 3
n=200
sum.mujeres=n*20/100
p=20/100 #es una poblacion de bernoulli donde el exito es que sean mujeres
p
s2=p*(1-p)

#como no hay info, fijamos nc=0.95
nc=0.95
alfa=1-nc
z.alfa=qnorm(1-alfa/2)
z.alfa #coincide con z=1.96

err.est=z.alfa * sqrt(s2/n)
err.est #no coincide con 25%

LIC=p-err.est
LSC=p+err.est
LIC;LSC #no coincide con 15%,30%


###########################################
# RESOLUCION PREGUNTA 4
n1=100
p1=12/n1
n2=120
p2=8/n2
#es un caso de diferencia de proporciones entre el antivirus A y B
#una vez mas fijamos el nc=0.95
nc=0.95
alfa=1-nc
D=p1-p2 #nueva v.a.
s2=p1*(1-p1)/n1 + p2*(1-p2)/n2

z.alfa=qnorm(1-alfa/2)
z.alfa

err.est=z.alfa * sqrt(s2)
err.est #error muestral es diferente a 17%

LIC=D-err.est
LSC=D+err.est
LIC;LSC #el IC es muy similar pero va de negativo a positivo, no positivo a positivo como en el literal
#ya que 0 pertenece al intervalo podrian ser iguales p1 y p2

###########################################
# RESOLUCION PREGUNTA 5
n1=10
n2=10
prom1=7.2
prom2=5.4
s1=0.5
s2=0.4 #este s2 es la desv. 2, no la varianza
#Poblaciones normales, varianzas iguales
gl=n1+n2-2
sc=sqrt(((n1-1)*s1^2+(n2-1)*s2^2)/(n1+n2-2))
#una vez mas fijamos nc=0.95
nc=0.95
alfa=1-nc

D=prom1-prom2 #establezco la nueva v.a.

T.alfa=qt(1-alfa/2,gl)
T.alfa

err.est=T.alfa * sc * sqrt(1/n1+1/n2)
err.est #el error muestral coincide con 0.42

LIC=D-err.est
LSC=D+err.est
LIC;LSC #el IC es diferente al propuesto en el literal
#como 0 no pertenece al intervalo, no podemos considerar que los promedios sean iguales
