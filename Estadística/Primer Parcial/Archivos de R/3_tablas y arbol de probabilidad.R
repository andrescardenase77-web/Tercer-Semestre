# EJERCICIOS DE PROBABILIDADES

# EJER. 2.80
datos = matrix(c(21,48,36,26,30,19), nrow = 2)
rownames(datos) = c("H", "NH")
colnames(datos) = c("NF", "FM", "FE")
datos

tabla = as.table(datos)
tabla

addmargins(tabla) # tabla de contingencia

addmargins(prop.table(tabla)) # tabla de probabilidades

# literal a. P(H | FE)
0.1666667 /  0.2722222 
addmargins(prop.table(tabla, 2)) # condicional de columna

# literal b. P(NF | NH)
0.2666667 / 0.5166667
addmargins(prop.table(tabla, 1)) # condicional de fila

###############################
# arboles de probabilidad
# Una empresa de ingeniería analiza el siguiente sistema:
# El 10% de los sensores instalados están defectuosos.
# Un sensor defectuoso emite una alarma en el 95% de los casos.
# Un sensor no defectuoso también puede emitir una falsa alarma, en el 2% de los casos.

# Probabilidades
P_def <- 0.10
P_alarma_dado_def <- 0.95
P_alarma_dado_buen <- 0.02
P_buen <- 0.90

# Probabilidad total de alarma
P_alarma <- P_alarma_dado_def * P_def + P_alarma_dado_buen * P_buen

# Bayes
P_def_dado_alarma <- (P_alarma_dado_def * P_def) / P_alarma
P_def_dado_alarma

#ARBOL DE PROBABILIDADES
install.packages("DiagrammeR")  # Solo la primera vez
library(DiagrammeR)

# Carga la librería
library(DiagrammeR)

grViz("
digraph arbol_probabilidad {
  graph [rankdir=LR]

  # Nodo inicial
  Inicio [label='Inicio', shape=circle]

  # Primera división: Defectuoso o Bueno
  Inicio -> Defectuoso [label='0.10']
  Inicio -> Bueno [label='0.90']

  # Segunda división desde Defectuoso
  Defectuoso -> AlarmaD [label='0.95']
  Defectuoso -> NoAlarmaD [label='0.05']

  # Segunda división desde Bueno
  Bueno -> AlarmaB [label='0.02']
  Bueno -> NoAlarmaB [label='0.98']

  # Etiquetas de nodos finales
  AlarmaD     [label='Alarma\n(Defectuoso)\nP=0.095', shape=box]
  NoAlarmaD   [label='No Alarma\n(Defectuoso)\nP=0.005', shape=box]
  AlarmaB     [label='Alarma\n(Bueno)\nP=0.018', shape=box]
  NoAlarmaB   [label='No Alarma\n(Bueno)\nP=0.882', shape=box]
}
")

