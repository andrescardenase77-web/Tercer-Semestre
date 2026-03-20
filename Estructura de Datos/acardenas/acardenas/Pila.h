#pragma once
#include <iostream>
#include <string>
#include "NodoPila.h"

using namespace std;

class Pila {
private:
	NodoPila* pilaNombre;

public:
	Pila() {
		this->pilaNombre = nullptr;
	}

	bool esVacia() {
		return this->pilaNombre == nullptr;
	}

	void apilar(string nuevo) {
		NodoPila* interna = new NodoPila(nuevo);
		interna->siguiente = pilaNombre;
		pilaNombre = interna;
	}
	void desapilar() {
		if (esVacia()) {
			cout << "No existen datos" << endl;
			return;
		}

		NodoPila* copia = pilaNombre;
		pilaNombre = copia->siguiente;
		delete copia;
	}

	void imprimirPila() {
		if (esVacia()) {
			cout << "No existen datos" << endl;
			return;
		}
		NodoPila* copia = pilaNombre;
		while (copia != nullptr) {
			cout << "Nombres: " << copia->nombre << endl;
			copia = copia->siguiente;
		}

	}

	void cima() {
		if (esVacia()) {
			cout << "No existen datos" << endl;
			return;
		}
		pilaNombre->nombre;
		cout << "Nombre: " << pilaNombre<< endl;
	}

};