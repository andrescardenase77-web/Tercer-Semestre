# Probabilidades
P_John <- 0.20
P_Tom <- 0.60
P_Jeff <- 0.15
P_Pat <- 0.05
P_falla_dado_John <- 0.005
P_nofalla_dado_John <- 0.995
P_falla_dado_Tom <- 0.01
P_nofalla_dado_Tom <- 0.99
P_falla_dado_Jeff <- 1/90
P_nofalla_dado_Jeff <- 89/90
P_falla_dado_Pat <- 0.005
P_nofalla_dado_Pat <- 0.995

# Probabilidad total de falla
P_falla <- P_falla_dado_John * P_John + P_falla_dado_Tom * P_Tom + P_falla_dado_Jeff * P_Jeff + P_falla_dado_Pat * P_Pat

# Bayes
RESULTADO_P_John_dado_falla <- (P_falla_dado_John * P_John) / P_falla

#ARBOL DE PROBABILIDADES

# Carga la librería
library(DiagrammeR)

grViz("
digraph arbol_probabilidad {
  graph [rankdir=LR]

  # Nodo inicial
  Inicio [label='Inicio', shape=circle]

  # Primera división: John, Tom, Jeff, Pat
  Inicio -> John [label='0.20']
  Inicio -> Tom [label='0.60']
  Inicio -> Jeff [label='0.15']
  Inicio -> Pat [label='0.05']

  # Segunda división desde John
  John -> FallaA [label='0.005']
  John -> NoFallaA [label='0.995']
  
  # Segunda división desde Tom
  Tom -> FallaB [label='0.01']
  Tom -> NoFallaB [label='0.99']

  # Segunda división desde Jeff
  Jeff -> FallaC [label='0.01111']
  Jeff -> NoFallaC [label='0.98889']
  
  # Segunda división desde Pat
  Pat -> FallaD [label='0.005']
  Pat -> NoFallaD [label='0.995']
  
  # Etiquetas de nodos finales
  FallaA     [label='Falla\n(John)\nP=0.001', shape=box]
  NoFallaA   [label='No Falla\n(John)\nP=0.199', shape=box]
  FallaB     [label='Falla\n(Tom)\nP=0.006', shape=box]
  NoFallaB   [label='No Falla\n(Tom)\nP=0.594', shape=box]
  FallaC     [label='Falla\n(Jeff)\nP=0.0017', shape=box]
  NoFallaC   [label='No Falla\n(Jeff)\nP=0.1483', shape=box]
  FallaD     [label='Falla\n(Pat)\nP=0.00025', shape=box]
  NoFallaD   [label='No Falla\n(Pat)\nP=0.04975', shape=box]
}

")
