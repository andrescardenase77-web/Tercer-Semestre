#pragma once
#include <iostream>

using namespace std;

class Ordenamiento {

public:

    void cantidadOrdenar(int arreglo[], int exponente, int inicio,int dim) {
        int* salida = new int[dim];
        int contador[10] = { 0 };
        for (int pos = inicio; pos < dim; ++pos) {
            contador[(arreglo[pos] / exponente) % 10]++;
        }
        for (int pos = 1; pos < 10; ++pos) {
            contador[pos] += contador[pos - 1];
        }
        for (int pos = dim - 1; pos >= inicio; --pos) {
            int digito = (arreglo[pos] / exponente) % 10;
            salida[contador[digito] - 1] = arreglo[pos];
            contador[digito]--;
        }

        for (int pos = inicio; pos < dim; ++pos) {
            arreglo[pos] = salida[pos];
        }
    }

    void radix(int arreglo[], int inicio,int dim) {
        int valorMax = arreglo[inicio];
        for (int pos = inicio+1; pos < dim; ++pos) {
            if (arreglo[pos] > valorMax) {
                valorMax = arreglo[pos];
            }
        }

        for (int exponente = 1; valorMax / exponente > 0; exponente *= 10) {
            cantidadOrdenar(arreglo, exponente,inicio ,dim);
        }
    }

    void burbuja(int arreglo[],int inicio ,int dim) {
        for (int pose = inicio; pose < dim - 1; ++pose) {
            for (int posi = inicio; posi < dim - (pose + 1); ++posi) {
                if (arreglo[posi] > arreglo[posi + 1]) {
                    int aux = arreglo[posi];
                    arreglo[posi] = arreglo[posi + 1];
                    arreglo[posi + 1] = aux;
                }
            }
        }
    }

    void shellsort(int arreglo3[], int inicio,int dim) {
        for (int separa = (dim-inicio) / 2; separa > 0; separa /= 2) {
            for (int pos = separa; pos < dim; ++pos) {
                int aux = arreglo3[pos];
                int aux2 = pos;
                while (aux2 >= separa && arreglo3[aux2 - separa] > aux) {
                    arreglo3[aux2] = arreglo3[aux2 - separa];
                    aux2 -= separa;
                }
                arreglo3[aux2] = aux;
            }
        }
    }



	
};
