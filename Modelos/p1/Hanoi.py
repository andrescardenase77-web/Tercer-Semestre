from collections import deque
import time
def mover(A,C):
    C.append(A[-1])  #Segun poner A[-1] me da el tope de la pila, osea ir con negativos es como ir de arriba a abajo
    A.pop()
    
def hanoi(n, A, B, C):
    if (n==1):
        mover(A,C)
    else:
        hanoi(n-1,A,C,B)
        mover(A,C)
        hanoi(n-1,B,A,C)

def imprimir(A,letra):
    print("Imprimiendo la pila ",letra,":", end=" ")
    for elemento in reversed(A):
        print(elemento, end=" ")
    print("")

#Programa principal
inicio = time.time()
A=deque()
B=deque()
C=deque()
n=int(input("Ingresa el numero de discos que quieres: "))
for elemento in range(n,0,-1):
    A.append(elemento)
imprimir(A,"A")
imprimir(C,"C")
print("\nRealizando la transferencia de datos\n")
hanoi(n,A,B,C)
imprimir(A,"A")
imprimir(C,"C")
# Marca el tiempo de finalización
fin = time.time()
# Calcula e imprime el tiempo transcurrido
tiempo_ejecucion = fin - inicio
print(f"Tiempo de ejecución: {tiempo_ejecucion:.6f} segundos")