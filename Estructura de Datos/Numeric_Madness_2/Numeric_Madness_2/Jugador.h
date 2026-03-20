#pragma once

#include <string>
#include <vector>
#include "Ciudad.h"

using namespace std;

class Jugador {
public:
	string nombre;
	int dinero;
	vector <string> recorrido;
	vector <int> cartas;
	Ciudad ciudadActual;

	Jugador(string nombre, int dinero, Ciudad inicio) {
		this->nombre = nombre;
		this->dinero = dinero;
		this->ciudadActual = inicio;
	}

	string seleccionarDestino(string destinoF) {
		int seleccion = 0;
		int tecla;
		vector<string> menu = ciudadActual.destinos;
		menu.push_back("Mantenerme en donde estoy");
		vector<int> pesos = ciudadActual.pesosDestino;
		pesos.push_back(0);
		do {
			system("cls");
			cout << "Jugador: " << nombre << endl;
			cout << "Tu saldo actual es: " << dinero << endl;
			cout << "Actualmente te encuentras en la ciudad: " << ciudadActual.nombre<<endl;
			cout << "La ciudad objetivo es: " << destinoF << endl;
			cout << "\nSelecciona tu siguiente destino: " << endl;
			for (int i = 0;i < menu.size();++i) {
				cout << (seleccion == i ? ">" : "") << menu[i] << ": " << pesos[i] << " dolares" << endl;
			}
			tecla = _getch();

			if (tecla == 80 && seleccion < menu.size() - 1)seleccion++;
			if (tecla == 72 && seleccion > 0)seleccion--;
			if (tecla == 13) {
				system("cls");
				if (dinero < pesos[seleccion]) {
					cout << "No te alcanza el dinero, pulsa enter para seleccionar otra opcion" << endl;
					tecla = _getch();
				}
				else {
					dinero -= pesos[seleccion];
					if (menu[seleccion] == "Mantenerme en donde estoy") {
						recorrido.push_back(ciudadActual.nombre);
						return(ciudadActual.nombre);
					}
					dinero += 50;
					recorrido.push_back(menu[seleccion]);
					return (menu[seleccion]);
				}	
			}
		} while (seleccion < menu.size());
	}
};
