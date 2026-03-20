#include <iostream>
#include <ctype.h>
#include <stdlib.h>
#include "Utileria.h"

using namespace std;

int main()
{
	Utileria utileria;

	int numero;
	char respuesta;
	int numeroArray[3];

	do {
		for (int pos = 0;pos < 3;++pos) {
			cout << "Ingrese numero: ";
			cin >> numeroArray[pos];
		}
		utileria.limpiarVector();
		for (int pos = 0; pos < 3;++pos) {
			cout << "Analizando el numero: " << numeroArray[pos] << endl;
			utileria.comprobar(numeroArray[pos]);
		}
		cout << "Deseas ver los numeros divisibles? (Y/N)";
		cin >> respuesta;
		if (toupper(respuesta) == 'Y')
			utileria.mostrarVector();
		cout << "Desea ingresar otro numero (Y/N)";
		cin >> respuesta;

		system("cls");
	} while (toupper(respuesta) == 'Y');



}