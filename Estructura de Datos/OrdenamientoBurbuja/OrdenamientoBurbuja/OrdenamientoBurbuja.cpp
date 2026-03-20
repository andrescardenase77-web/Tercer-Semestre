#include <iostream>
#include <random>
#include <conio.h>
using namespace std;
#define dim 5
//para realizar un intercambio con funcion: swap(arreglo[i],arreglo[j]);

void ingresar(int*& arreglo,int cantNum) {
    int a = 0;
    int b = 0;
    
    int numero = 0;
    b = cantNum * 2;
    delete[] arreglo;
    arreglo = new int[cantNum];
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> distrib(a, b);
    for (int i = 0;i < cantNum;i++)
        arreglo[i] = distrib(gen);
}

void burbuja(int arreglo[]) {
    int aux = 0;
    for (int pose = 0;pose< 5-1;++pose) { 
        /*aqui no llega al ultimo elemento porque se supone que
        el ultimo ya estara ordenado, osea que ya sera el mayor*/
        for (int posi = 0;posi<5-(pose+1);++posi) {
            if (arreglo[posi]>arreglo[posi + 1]) {
                aux = arreglo[posi];
                arreglo[posi] = arreglo[posi+1];
                arreglo[posi+1]=aux;
            }
        }
    }
}

int pivotar(int arreglo[],int inicio,int fin) {
    int pivot = arreglo[fin];
    int i = inicio - 1;
    int aux=0;
    for (int j = inicio;j < fin;++j) {
        if (arreglo[j] < pivot) {
            i++;
            aux = arreglo[i];
            arreglo[i] = arreglo[j];
            arreglo[j] = aux;
        }
    }
    aux = arreglo[i+1];
    arreglo[i + 1] = arreglo[fin];
    arreglo[fin] = aux;
    return (i + 1);
}

void quicksort(int arreglo[],int inicio,int fin) {
    if (inicio < fin) {
        int pivote = pivotar(arreglo, inicio, fin);
        quicksort(arreglo, inicio, pivote-1);
        quicksort(arreglo, pivote + 1, fin);
    }
}

void burbujaCambiado(int arreglo[], int cantNum) {
    // el cambio es que no usas un auxiliar para intercambiar
    int aux = 0;
    for (int pose = 0;pose < cantNum - 1;++pose) {
        for (int posi = 0;posi < cantNum - (pose + 1);++posi) {
            if (arreglo[posi] > arreglo[posi + 1]) {
                arreglo[posi] = arreglo[posi] - arreglo[posi + 1];
                arreglo[posi+1] = arreglo[posi + 1]+arreglo[posi];
                arreglo[posi] = arreglo[posi+1]-arreglo[posi];
            }
        }
    }
}

void imprimir(int arreglo[]) {
    for (int pos = 0;pos < 5;++pos) {
        cout << arreglo[pos]<<" ";
    }
}

void imprimirCambiado(int arreglo[],int cantNum) {
    for (int pos = 0;pos < cantNum;++pos) {
        cout << arreglo[pos] << " ";
    }
}

int main()
{
    /*
    int arreglo1[] = {25,12,45,8,32};
    int arreglo2[] = { 25,12,45,8,32 };
    int cantidadBytes = sizeof(arreglo1);
    int cantidadPorPosicion = sizeof(arreglo1[0]);
    int cantidadElementos = cantidadBytes / cantidadPorPosicion;
    cout << "Original: ";
    imprimir(arreglo1);
    cout << "Burbuja: ";
    burburja(arreglo1);
    imprimir(arreglo1);

    cout << "\nOriginal: ";
    imprimir(arreglo2);
    cout << "Quicksort: ";
    quicksort(arreglo2, 0, 4);
    imprimir(arreglo1);

    cout << "\nNumero elementos: "<<cantidadElementos;
   
   1. Cantidad num (enrealidad pones el doble)
   2. Ordenar Burbuja
   3. Ordenar Quicksort
   4. Mostrar
   */
    int cantNum = 0;
    int* arreglo = nullptr;
    int* copia = nullptr;
    int seleccion = 0;
    int tecla;
    string menu[] = { "Cantidad de Numeros", "Ordenar Burbuja", "Ordenar Quicksort", "Mostrar Original", "Redimensionar"};
    do {
        system("cls");
        for (int pos = 0; pos < dim; ++pos) {
            cout << (seleccion == pos ? " > " : "") << menu[pos] << endl;

        }

        tecla = _getch();

        if (tecla == 80 && seleccion < dim - 1) seleccion++;
        if (tecla == 72 && seleccion > 0) seleccion--;
        if (tecla == 13) {
            system("cls");
            switch (seleccion)
            {
            case 0:
                cout << "Ingresa la cantidad de numeros: ";
                cin >> cantNum;
                ingresar(arreglo,cantNum);
                copia = new int[cantNum];
                for (int i = 0; i < cantNum; ++i) {
                    copia[i] = arreglo[i];
                }
                break;
            case 1:
                burbujaCambiado(arreglo,cantNum);
                imprimirCambiado(arreglo,cantNum);
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 2:
                quicksort(arreglo, 0, cantNum - 1);
                imprimirCambiado(arreglo,cantNum);
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 3:
                imprimirCambiado(copia, cantNum);
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 4:
                cout << "Ingresa la cantidad de numeros: ";
                cin >> cantNum;
                ingresar(arreglo, cantNum);
                copia = new int[cantNum];
                for (int i = 0; i < cantNum; ++i) {
                    copia[i] = arreglo[i];
                }
                break;
            }

        }
    } while (seleccion < dim);
}
