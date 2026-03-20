###########################################
# RESOLUCION EXAMEN FINAL PRIMER PARCIAL - ESTADISTICA A0501
# NOMBRES Y APELLIDOS COMPLETOS:Andrés Sebastián Cárdenas Erazo
# NRC:22117
# FECHA:30/05/2025
###########################################
# NOTA: # La prueba dura 1 hora (60 minutos) 
# y consta de 7 preguntas aleatorias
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
x=c(0,1,2,3,4)
fx=c(0.10,0.3,0.35,0.15,0.10)
u=100 * x / 4 #utilidad de cada monitor
mu= sum(u * fx) #calculo la esperanza de u, uso fx porque u depende de x y tienen la misma f.d.p.
mu #imprimo la utilidad media esperada
###########################################
# RESOLUCION PREGUNTA 2
p=0.3 #probab exitos, falla el operador
n=20 #total de fallas
#P(X<=4)??
p_solicitada=pbinom(4,n,p) #calculo la acumulacion de f(0) + f(1) + f(2) + f(3) + f(4)
p_solicitada
###########################################
# RESOLUCION PREGUNTA 3
p=0.25 #probab exitos, son de otro estado
n=9 #total de autos que pasan
#P(X<4)??
p_solicitada=pbinom(3,n,p) #calculo la acumulacion de f(0) + f(1) + f(2) + f(3)
p_solicitada
###########################################
# RESOLUCION PREGUNTA 4
k=6 #muestra de chips vendidos
x=2 #numero de chips defectuosos esperados
m=4 #total de chips defectuosos
n=5 #total de chips buenos
p2=dhyper(x,m,n,k) #calculo la probabilidad de que de los chips vendidos, 2 sean defectuosos
p2
###########################################
# RESOLUCION PREGUNTA 5
k=4 #num proyectiles lanzados
x=2
m=3 #total de proyectiles defectuosos
n=7 #total de proyectiles buenos
p0=dhyper(0,m,n,k) #calculo las probabilidades de que de los 4 proyectiles vendidos
p1=dhyper(1,m,n,k) #0,1,2 proyectiles sean defectuosos
p2=dhyper(2,m,n,k)
p_solicitada=p0+p1+p2 #sumo las probabilidades para encontrar P(X<=2)
p_solicitada
29/30 #veo como es la fraccion en decimal para seleccionar la respuesta
###########################################
# RESOLUCION PREGUNTA 6
lambda=4 #el promedio de visitas que tiene la pagina en una hora
p6=dpois(6,lambda) #calculo la probabilidad de que se tengan 6 visitas en una hora
p6
###########################################
# RESOLUCION PREGUNTA 7
lambda=10 #promedio de barcos que llegan en un dia
p_acumulada=ppois(15,lambda) #probabilidad de que hasta 15 barcos lleguen
p_solicitada=1-p_acumulada #probabilidad de que se pasen de los 15 barcos
p_solicitada