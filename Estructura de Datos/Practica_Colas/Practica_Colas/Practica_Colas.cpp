#include <iostream>
#include <string>
#include "Cola.h"
#include <conio.h>
//Andres Cardenas y Deivis Quispe
using namespace std;
int main()
{
    Cola colaPersona;
    int seleccion = 0;
    int tecla;
    string nombre;
    int edad;
    string cedula;
    string menu[] = { "Encolar", "Desencolar", "Mostrar", "Salir" };
    do {
        system("cls");
        for (int pos = 0; pos < 4; ++pos) {
            cout << (seleccion == pos ? " > " : "") << menu[pos] << endl;
        }

        tecla = _getch();

        if (tecla == 80 && seleccion < 3) seleccion++;
        if (tecla == 72 && seleccion > 0) seleccion--;
        if (tecla == 13) {
            system("cls");
            switch (seleccion)
            {
            case 0:
                cout << "Nombre: ";                    cin >> nombre;
                cout << "Edad: ";                    cin >> edad;
                cout << "Cedula: ";                    cin >> cedula;
                colaPersona.encolar(Persona(nombre, edad,cedula));
                break;
            case 1:
                colaPersona.desencolar();
                break;
            case 2:
                colaPersona.imprimir();
                tecla = _getch();
                break;
            case 3:
                seleccion = 4;
                break;
            }
        }
    } while (seleccion < 4);
}
