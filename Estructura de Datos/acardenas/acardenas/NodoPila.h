#pragma once
#include <string>
#include <iostream>
#include "Cliente.h"

using namespace std;

class NodoPila {
public:
	string nombre;
	NodoPila* siguiente;

	NodoPila(string nueva) {
		this->nombre = nueva;
		this->siguiente = nullptr;
	}
};