###########################################
# RESOLUCION PRUEBA TERCER PARCIAL - ESTADISTICA A0501
# NOMBRES Y APELLIDOS COMPLETOS: Andrés Sebastián Cárdenas Erazo
# NRC:22117
# FECHA: 06-08-2025
###########################################
# NOTA: # La prueba dura 50 minutos y consta de 5 preguntas 
# aleatorias relacionadas a un caso base que se les entregará.
# Las preguntas de la prueba se encuentran en  aula virtual.
# Debe resolver en este archivo script y registrar sus respuestas
# en dicha prueba.
# Al finalizar su prueba, debe guardar el archivo script con sus 
# datos, de la siguiente manera: "Apellido_Nombre_Prueba3P.R"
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
SCT=180000
SCR=13200
Betas=c(75.3,50.2,28.4,12.7)
cov=matrix(c(122.5, -4.8, -3.2, 0.4,
           -4.8, 2.6, 0.3, -0.1,
           -3.2, 0.3, 1.8, 0.2,
           -3.2, 0.3, 1.8, 0.2,
           0.4, -0.1, 0.2, 0.9), nrow = 4, ncol = 4)
cov
err.tip.Betas=sqrt(diag(cov))
err.tip.Betas
#el error tipico del procesador (x_1) es el del b_1: 1.61


#err.tipico.beta = ??
###########################################
# RESOLUCION PREGUNTA 2
n=10
SCT=180000
SCR=13200
Betas=c(75.3,50.2,28.4,12.7)

#R cuadrado es??

R2=1-SCR/SCT
R2

###########################################
# RESOLUCION PREGUNTA 3
n=10
SCT=180000
SCR=13200
Betas=c(75.3,50.2,28.4,12.7)

#varianza estimada del error es?
sigma2=SCR/(n-4)
sigma2
###########################################
# RESOLUCION PREGUNTA 4
#V.categoricas A,B,C
k=3 
n=15
SCInter=144
SCT=276

#la interpretacion del p valor de la prueba F es?
glInter=k-1
MCInter=SCInter/glInter

glIntra=n-k
SCIntra=SCT-SCInter
MCIntra=SCIntra/glIntra

F.test=MCInter/MCIntra
F.test
P.valor=1-pf(F.test,glInter,glIntra)
P.valor #menor a 0.05, la hipotesis nula se rechaza, almenos una es distinta

###########################################
# RESOLUCION PREGUNTA 5
#V.categoricas A,B,C
k=3 
n=15
SCInter=144
SCT=276

#gl intermuestral es?
glInter=k-1
glInter