// EJERCICIO 2.cpp : Este archivo contiene la función "main". La ejecución del programa comienza y termina ahí.
//
#include <iostream>
#include "Persona.h"
#include <string>

using namespace std;

int main()
{
	Persona<int> esposo(200,"Juan","1727417857");
	Persona<int> esposa(400,"Ana","1802158921");
	//Persona <int> matrimonio=esposo+esposa;
	int sueldoMayor = esposo > esposa;

	cout << "Nombre esposo: " << esposo.mostrarNombre() << endl;
	cout << "Nombre esposa: " << esposa.mostrarNombre() << endl;
	cout << "Sueldo del esposo: " << esposo.mostrarSueldo() << endl;
	cout << "Sueldo de la esposa: " << esposa.mostrarSueldo() << endl;
	cout << "Cedula del esposo: " << esposo.mostrarCedula() << endl;
	cout << "Cedula de la esposa: " << esposa.mostrarCedula() << endl;

	esposo.intercambiar(esposa);

	cout << "\nNombre esposo: " << esposo.mostrarNombre() << endl;
	cout << "Nombre esposa: " << esposa.mostrarNombre() << endl;
	cout << "El sueldo mayor es: " << sueldoMayor;

	if (esposo.dniEcuadorRecursivo())
		cout << "\nEs una cedula" << endl;
	else
		cout << "\nNo es una cedula" << endl;
	
	



	/*Persona <string> esposo2("Juan");
	Persona <string> esposa2("Juana");
	Persona <string> matrimonio2= esposo2+esposa2;

	cout << "Nombre esposo: " << esposo2.mostrarSueldo() << endl;
	cout << "Nombre esposa: " << esposa2.mostrarSueldo() << endl;
	cout << "Nombre matrimonio: " << matrimonio2.mostrarSueldo() << endl;

	Persona <string> aux(" ");
	aux.setsueldo(esposo2);
	esposo2.setsueldo(esposa2);
	esposa2.setsueldo(aux);

	cout << "Nombre esposo: " << esposo2.mostrarSueldo() << endl;
	cout << "Nombre esposa: " << esposa2.mostrarSueldo() << endl;

	Persona <int> menor = esposo < esposa;
	
	if (menor.mostrarSueldo() == 1)
		cout << "El sueldo de la esposa es mayor " << endl;
	else{
		cout << "El sueldo del esposo es mayor" << endl;
	}



}*/

}