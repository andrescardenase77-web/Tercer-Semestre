// DIVIDIR NUMEROS.cpp : Este archivo contiene la función "main". La ejecución del programa comienza y termina ahí.
//

#include <iostream>

using namespace std;

int main()
{
    int numero;
    int arreglo[5] = { 0 };
    string nombres[5] = { "Unidades","Decenas","Centenas","Unidades de mil", "Decenas de mil" };
    cout << "Ingresa numero: ";
    cin >> numero;
    for (int i = 0;i <= 4;i++) {
        arreglo[i] = numero % 10;
        numero /= 10;
    }
    for (int i = 0;i <= 4;i++) {
        cout << nombres[i] << ": " << arreglo[i]<<endl;
    }
}

