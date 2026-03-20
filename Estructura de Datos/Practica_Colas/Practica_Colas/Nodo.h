#pragma once
#include <iostream>
#include <string>
#include "Persona.h"

using namespace std;

class Nodo {
public:
	Persona persona;
	Nodo* siguiente;

	Nodo(Persona nueva) {
		this->persona = nueva;
		this->siguiente = nullptr;
	}
};