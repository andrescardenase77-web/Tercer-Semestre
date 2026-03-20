#pragma once
#include <iostream>
#include <string>
#include "Cliente.h"

using namespace std;

class NodoCola {
public:
	Cliente cliente;
	NodoCola* siguiente;

	NodoCola(Cliente nueva) {
		this->cliente = nueva;
		this->siguiente = nullptr;
	}
};
