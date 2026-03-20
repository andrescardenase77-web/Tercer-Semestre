
#include <iostream>
#include <conio.h>
#include "Pila.h"
#include "ColaCliente.h"
using namespace std;
#define dim 6
// Andrés Cárdenas y Quispe Deivis
int main()
{
    Pila pilaCliente;
    string nombre;
    ColaCliente colaCliente;
    string cedula;
    string producto;
    string domicilio;
    int seleccion = 0;
    int tecla;
    string menu[] = { "Encolar", "Desencolar", "Apilar", "Desapilar", "Mostrar","Salir"};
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
                cout << "Nombre" << endl;
                cin >> nombre;
                pilaCliente.apilar(nombre);
                cout << "Cedula" << endl;
                cin >> cedula;
                cout << "Producto" << endl;
                cin >> producto;
                cout << "Domicilio" << endl;
                cin >> domicilio;
                colaCliente.encolar(Cliente(pilaCliente, cedula, producto, domicilio));


                break;
            case 1:
                
                colaCliente.desencolar();
                break;
            case 2:
                cout << "Nombre" << endl;
                cin >> nombre;
                pilaCliente.apilar(nombre);
                
                break;
            case 3:
                pilaCliente.desapilar();
                break;
            case 4:
                colaCliente.imprimir();
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 5:
                seleccion = dim;
                break;
            }

        }
    } while (seleccion < dim);
}
