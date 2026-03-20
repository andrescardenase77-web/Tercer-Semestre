// Listas.cpp : Este archivo contiene la función "main". La ejecución del programa comienza y termina ahí.
//

#include <iostream>
#include <list>
#include "Persona.h"
#include "ProcesoLista.h"
#include "Estudiante.h"
#include "Docente.h"
using namespace std;

int main()
{
    /*list<Persona> listaPersona;
    listaPersona.push_back(Persona("1727417857", "Andres"));
    listaPersona.push_back(Persona("1750365510", "Alex"));
    listaPersona.push_back(Persona("0602050312", "Lilian"));
    //con push back tienes que agregar un objeto, con emplace back solo los atributos ya que la lista
    //ya tiene definida que recibe personas
    listaPersona.emplace_back("1710257294", "Frank");
    

    ProcesoLista<Persona> listaPersona;
    listaPersona.agregarEelemento(Persona("1727417857", "Andres"));
    listaPersona.agregarEelemento(Persona("1750365510", "Alex"));
    listaPersona.agregarEelemento(Persona("0602050312", "Lilian"));
    listaPersona.agregarEelemento(Persona("1710257294", "Frank"));

    listaPersona.mostrarLista();
    listaPersona.ordenar();
    listaPersona.mostrarLista();

    
    int opcion = 0;
    string cedula;
    string nombre;
    do {
        cout << "Selecciona una opcion" << endl;
        cout << "1. Ingresar" << endl;
        cout << "2. Enlistar" << endl;
        cout << "3. Salir" << endl;
        cin >> opcion;
        switch (opcion) {
        case 1:
            cout << "Ingresa la cedula: ";
            cin >> cedula;
            cout << "\nIngresa el nombre: ";
            cin >> nombre;
            listaPersona.agregarEelemento(Persona(cedula, nombre));
            break;
        case 2:
            listaPersona.mostrarLista();
            break;
        }
    } while (opcion != 3);  HASTA AQUI FUE UNA CLASE, DE AHI ES NUEVA CLASE*/ 


    /*ProcesoLista <Estudiante> listaEstudiante; //en esta linea ya esta definiendo a las personas
    listaEstudiante.agregarEelemento(Estudiante(10.5, "1727417857", "Andres"));//en esta intenta definirla denuevo, pero como hiciste lo del #ifndef ya no lo hace
    listaEstudiante.agregarEelemento(Estudiante(18.5, "1710257294", "Frank"));
    listaEstudiante.agregarEelemento(Estudiante(15.5, "0602050312", "Lilian"));

    listaEstudiante.mostrarLista();
    listaEstudiante.ordenar();
    listaEstudiante.mostrarLista();

    listaEstudiante.ordenarPor([]( Persona& a, Persona& b) {
        return a.getCedula() < b.getCedula();
    });/* esta vaina lo que esta haciendo es que: las plantillas trabajan con objetos, entonces no le puedes mandar atributos
    asi que lo que hace es mandar esa funcion (que se interpreta como objeto)
    y que sea la funcion la que trabaje con los atributos

    listaEstudiante.mostrarLista();

    listaEstudiante.ordenarPor([](Estudiante& a, Estudiante& b) {
        return a.getNota() < b.getNota();
        });

    listaEstudiante.mostrarLista();*/

    //tarea en clase
    int opcion = 0;
    string cedula;
    string nombre;
    string titulo;
    string materia;
    ProcesoLista<Docente> listaDocente;
    do {
        cout << "Selecciona una opcion" << endl;
        cout << "1. Ingresar" << endl;
        cout << "2. Enlistar" << endl;
        cout << "3. Salir" << endl;
        cin >> opcion;
        switch (opcion) {
        case 1:
            cout << "Ingresa la cedula: ";
            cin >> cedula;
            cout << "\nIngresa el nombre: ";
            cin >> nombre;
            cout << "\nIngresa el titulo: ";
            cin >> titulo;
            cout << "\nIngresa la materia: ";
            cin >> materia;
            listaDocente.agregarEelemento(Docente(titulo, materia, cedula, nombre));
            break;
        case 2:
            listaDocente.mostrarLista();
            break;
        }
    } while (opcion != 3);
}
    