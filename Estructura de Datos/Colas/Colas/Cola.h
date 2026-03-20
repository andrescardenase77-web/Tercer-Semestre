#include <iostream>
#include <string>
#include "Nodo.h"
#include "Persona.h"

using namespace std;

class Cola {
private:
	Nodo* inicioPersona;
	Nodo* finPersona;
public:
	Cola() {
		this->inicioPersona = nullptr;
		this->finPersona = nullptr;
	}

	bool esVacia() {
		return this->inicioPersona == nullptr;
	}

	void encolar(Persona nueva) {
		Nodo* interna = new Nodo(nueva);
		if (esVacia()) {
			this->inicioPersona = interna;
			this->finPersona = interna;
		}
		else {
			finPersona->siguiente = interna; //este apunta
			finPersona = interna; //este asigna
		}
	}

	void desencolar() {
		if (esVacia()) {
			cout << "No hay datos XD" << endl;
			return;
		}
		Nodo* copia = inicioPersona;
		inicioPersona = copia->siguiente;
		delete copia;
	}

	void imprimir() {
		if (esVacia()) {
			cout << "No hay datos XD" << endl;
			return;
		}
		Nodo* copia = inicioPersona;
		while (copia != nullptr) {
			copia->persona.mostrar();
			copia = copia->siguiente;
		}
	}
};