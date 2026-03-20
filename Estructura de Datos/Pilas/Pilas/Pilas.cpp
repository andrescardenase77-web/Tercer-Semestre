#include <iostream>
#include<string>
#include<conio.h>
#include<stdlib.h>
#include"Pila.h"

using namespace std;
int main()
{
    Pila pilaPersona;

    int seleccion = 0;
    int tecla;
    string nombre;
    string menu[] = { "Apilar", "Desapilar", "Cima", "Mostrar", "Salir" };
    do {
        system("cls");
        for (int pos = 0; pos < 5; ++pos) {
            cout << (seleccion == pos ? " > " : "") << menu[pos] << endl;

        }

        tecla = _getch();

        if (tecla == 80 && seleccion < 4) seleccion++;
        if (tecla == 72 && seleccion > 0) seleccion--;
        if (tecla == 13) {
            system("cls");
            switch (seleccion)
            {
            case 0:
                cout << "Nombre: ";                    cin >> nombre;
                pilaPersona.apilar(Persona(nombre));
                break;
            case 1:
                pilaPersona.desapilar();
                break;
            case 2:
                pilaPersona.cima();
                break;
            case 3:
                pilaPersona.imprimir();
                tecla = _getch();
                break;
            case 4:
                seleccion = 5;
                break;
            }
        }


    } while (seleccion < 5);
}

