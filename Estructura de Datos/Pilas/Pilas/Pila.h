#include<iostream>
#include<string>
#include"Persona.h"
#include "Nodo.h"
using namespace std;
class Pila {
private:
	Nodo* pilaPersona;
public:
	Pila() {
		pilaPersona = nullptr;
	}

	bool esVacia() {
		return this->pilaPersona == nullptr;
	}

	void apilar(Persona nuevo) {
		Nodo* interna = new Nodo(nuevo);
		interna->siguiente = pilaPersona; //aqui dices que interna debe apuntar a siguiente, [q un puntero tiene como tal un elemento vacio
		pilaPersona = interna;
	}

	void desapilar() {
		if (esVacia()) {
			cout << "La pila esta vacia xD" << endl;
			return;
		}
		Nodo* copia = pilaPersona;
		pilaPersona = copia->siguiente;
		delete copia; //esto haces pues el puntero consrrvaria en memoria a copia
	}
	void imprimir() {
		if (esVacia()) {
			cout << "La pila esta vacia xD" << endl;
			return;
		}
		Nodo* copia = pilaPersona;
		while (copia != nullptr) {
			copia->persona.mostrar();
			copia = copia->siguiente;
		}
	}

	void cima() {
		if (esVacia()) {
			cout << "La pila esta vacia xD" << endl;
			return;
		}
		pilaPersona->persona.mostrar();
	}

};