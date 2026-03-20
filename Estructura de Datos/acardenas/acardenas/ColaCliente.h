#pragma once
#include <iostream>
#include <string>
#include "NodoCola.h"
#include "Cliente.h"

using namespace std;

class ColaCliente {
private:
	NodoCola* inicioCliente;
	NodoCola* finCliente;
public:
	ColaCliente() {
		this->inicioCliente = nullptr;
		this->finCliente = nullptr;
	}

	bool esVacia() {
		return this->inicioCliente == nullptr;
	}

	void encolar(Cliente nueva) {
		NodoCola* interna = new NodoCola(nueva);
		if (esVacia()) {
			this->inicioCliente = interna;
			this->finCliente = interna;
		}
		else {
			finCliente->siguiente = interna; //este apunta
			finCliente = interna; //este asigna
		}
	}

	void desencolar() {
		if (esVacia()) {
			cout << "No hay datos XD" << endl;
			return;
		}
		NodoCola* copia = inicioCliente;
		inicioCliente = copia->siguiente;
		delete copia;
	}

	void imprimir() {
		if (esVacia()) {
			cout << "No hay datos XD" << endl;
			return;
		}
		NodoCola* copia = inicioCliente;
		while (copia != nullptr) {
			copia->cliente.mostrar();
			copia = copia->siguiente;
		}
	}
};