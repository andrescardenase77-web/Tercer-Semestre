// Numero de Guardias.cpp : Este archivo contiene la función "main". La ejecución del programa comienza y termina ahí.
//

#include <iostream>

using namespace std;

int main()
{
    int salas=0,guardias;
    cout << "Ingresa salas: "; cin >> salas;
    int* posiciones = new int[salas];
    for (int i = 0;i < salas;i++) {
        posiciones[i] = 0;
    }
    if (salas == 1) {
        guardias = 1;
        posiciones[0] = 1;
    }
    else if (salas % 3 == 0) {
        guardias = salas / 3;
    }
    else {
        guardias = salas / 3 + 1;
        posiciones[salas - 1] = 1;
    }
    for (int i = 1;i < salas;i += 3) {
        posiciones[i] = 1;
    }
    for (int i = 0;i < salas;i++) {
        if (posiciones[i] == 1)
            cout << i + 1 << " ";
    }
    cout << endl << guardias;
}
