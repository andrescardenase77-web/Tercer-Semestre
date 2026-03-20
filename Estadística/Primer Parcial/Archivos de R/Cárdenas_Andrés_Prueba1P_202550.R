###########################################
# RESOLUCION PRUEBA PRIMER PARCIAL - ESTADISTICA A0501
# NOMBRES Y APELLIDOS COMPLETOS:Andrés Sebastián Cárdenas Erazo
# NRC:22117
# FECHA:14/05/2025
###########################################
# NOTA: # La prueba dura 1 hora (60 minutos) 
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
linea=c(10, 12, 15, 8, 9, 10, 13, 9)
cuartil_1=quantile(linea, p=0.25)
cuartil_1 #muestra el cuartil 1
rango=max(linea)-min(linea)
rango #muestra el rango
desviacion=sd(linea)
desviacion #muestra la desviacion estandar, luego se comparan visualmente los 3

###########################################
# RESOLUCION PREGUNTA 2
P_gasolina=0.65
P_diesel=1-0.65
P_falla_dado_gasolina=0.02
P_nofalla_dado_gasolina=0.98
P_falla_dado_diesel=0.03
P_nofalla_dado_diesel=0.97
#P_gasolina_dado_falla > P_diesel_dado_falla???

P_falla= P_gasolina*P_falla_dado_gasolina + P_diesel*P_falla_dado_diesel

P_gasolina_dado_falla = P_gasolina*P_falla_dado_gasolina / P_falla
P_diesel_dado_falla = P_diesel*P_falla_dado_diesel / P_falla

P_gasolina_dado_falla
P_diesel_dado_falla
#se muestran las probabilidades de que sea gasolina o diesel dado que falla
#y se compara cual es mayor

###########################################
# RESOLUCION PREGUNTA 3
P_norte=0.35
P_sur=1-0.35
P_credito_dado_norte=1-0.97
P_credito_dado_sur=1-0.98
#P_norte_dado_credito>P_sur_dado_credito ?????

P_credito= P_norte*P_credito_dado_norte + P_sur*P_credito_dado_sur
P_norte_dado_credito = P_norte*P_credito_dado_norte / P_credito
P_sur_dado_credito = P_sur*P_credito_dado_sur / P_credito
P_norte_dado_credito
P_sur_dado_credito
#se muestran las probabilidades de que sea norte o sur dado que es a credito
#y se compara cual es mayor

###########################################
# RESOLUCION PREGUNTA 4
registro=c(5, 4, 2, 3, 6, 10, 2, 2)
media=mean(registro)
desv_estandar=sd(registro)
sort(registro) #ordeno para ver cual es el que mas se repite
media #se muestra la media
desv_estandar #se muestra la desviacion estandar, luego se comparan los 3 visualmente


###########################################
# RESOLUCION PREGUNTA 5
P_extranjero=0.2
P_efectivo=0.5
P_extranjero_y_efectivo=0.05
#P_extranjero_dado_efectivo=???

P_extranjero_dado_efectivo = P_extranjero_y_efectivo / P_efectivo
P_extranjero_dado_efectivo
#se muestra la probabilidad de que sea extranjero dado que es efectivo