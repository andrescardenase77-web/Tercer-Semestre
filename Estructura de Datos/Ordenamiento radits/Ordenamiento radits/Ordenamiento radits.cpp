#include <iostream>
using namespace std;

void shellsort(int arreglo[]) {
    for (int separa = 7 / 2; separa > 0; separa/=2) {
        for (int pos = separa; pos < 7; ++pos) {
            int aux = arreglo[pos];
            int aux2 = pos;
            while (aux2 >= separa && arreglo[aux2-separa] > aux) {
                arreglo[aux2] = arreglo[aux2 - separa];
                aux2 -= separa;
            }
            arreglo[aux2] = aux;
        }
    }
}

void cantidadOrdenar(int arreglo[],int exponente) {
    int* salida = new int[7];
    int contador[10] = { 0 };
    for (int pos = 0; pos < 7; ++pos) {
        contador[(arreglo[pos] / exponente) % 10]++;
    }
    for (int pos = 1; pos < 10; ++pos) {
        contador[pos] += contador[pos - 1];
    }
    for (int pos = 7 - 1; pos >= 0; --pos) {
        int digito = (arreglo[pos] / exponente) % 10;
        salida[contador[digito] - 1] = arreglo[pos];
        contador[digito]--;
    }
    for (int i = 0;i < 7;i++) {
        arreglo[i] = salida[i];
    }
}

void radix(int arreglo[]) {
    int valorMax = arreglo[0];
    for (int pos = 1; pos < 7; ++pos)
        if (arreglo[pos] > valorMax)
            valorMax = arreglo[pos];
    for (int exponente = 1;valorMax / exponente > 0; exponente *= 10)
        cantidadOrdenar(arreglo, exponente);
}

void imprimir(int arreglo[]) {
    for (int pos = 0; pos < 7;++pos) {
        cout << arreglo[pos] << " ";
    }
    cout << endl;
}

int main()
{
    int arreglo[] = {7,6,5,4,3,2,1 };
    int arreglo2[] = { 7,6,5,4,3,2,1 };
    imprimir(arreglo);
    shellsort(arreglo);
    imprimir(arreglo);
    imprimir(arreglo2);
    radix(arreglo2);
    imprimir(arreglo2);
}
