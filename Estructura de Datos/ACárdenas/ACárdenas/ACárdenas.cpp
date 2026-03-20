#include <iostream>
#include<string>
#include "Animal.h"
#include "Gato.h"
#include "Perro.h"
#include "ProcesoLista.h"
int main()
{
    int opcion;
    int edad;
    string cedula;
    string color;
    string clasificacion;
    int numVecesDuerme[3];
    int opvacuna;
    bool vacuna;
    string origen;
    string raza;
    ProcesoLista<Animal> ListaAnimal;
    do {
        cout << "Selecciona una opcion" << endl;
        cout << "1. Ingresar Animal" << endl;
        cout << "2. Ingresar Gato" << endl;
        cout << "3. Ingresar Perro" << endl;
        cout << "4. Enlistar Animales" << endl;
        cout << "5. Obtener Promedio edades" << endl;
        cout << "6. Comprobar Cedulas" << endl;
        cout << "7. Salir" << endl;
        cin >> opcion;
        switch (opcion) {
        case 1:
            cout << "Ingresa la cedula: ";
            cin >> cedula;
            cout << "\nIngresa la edad: ";
            cin >> edad;
            cout << "\nIngresa el color: ";
            cin >> color;
            cout << "\nIngresa la clasificacion: ";
            cin >> clasificacion;
            listaAnimal.agregarEelemento(Animal(edad, cedula, color, clasificacion));
            break;
        case 2:
            cout << "Ingresa la cedula: ";
            cin >> cedula;
            cout << "\nIngresa la edad: ";
            cin >> edad;
            cout << "\nIngresa el color: ";
            cin >> color;
            cout << "\nIngresa la clasificacion: ";
            cin >> clasificacion;
            for (int i = 0;i < 3;i++) {
                cout << "Ingresa las veces que duerme: ";
                cin >> numVecesDuerme[i];
            }
            cout << "Escribe 1 si esta vacunado contra el sida felino: ";
            vacuna = (opvacuna == 1);
            listaAnimal.agregarEelemento(Gato(edad, cedula, color, clasificacion, numVecesDuerme, vacuna));
            break;
        case 3:
            cout << "Ingresa la cedula: ";
            cin >> cedula;
            cout << "\nIngresa la edad: ";
            cin >> edad;
            cout << "\nIngresa el color: ";
            cin >> color;
            cout << "\nIngresa la clasificacion: ";
            cin >> clasificacion;
            cout << "\nIngresa la raza: ";
            cin >> raza;
            cout << "\nIngresa el origen: ";
            cin >> origen;
            listaAnimal.agregarEelemento(Perro(edad, cedula, color, clasificacion, origen, raza));
            break;
        case 4:
            listaAnimal.mostrarLista();
            break;
        case 5:
            cout << "Promedio: " << listaAnimal.promedioEdades() << endl;
            break;
        case 6:
            listaAnimal.comprobarCedulas();
            break;
        }

    } while (opcion != 7);
}

