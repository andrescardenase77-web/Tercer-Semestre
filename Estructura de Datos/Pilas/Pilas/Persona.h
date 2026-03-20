#pragma once

#include <iostream>
#include <string>

using namespace std;

class Persona {
private:
	string nombre;
public:
	Persona() {
		this->nombre = "";
	}
	Persona(string nombre) {
		this->nombre = nombre;
	}
	void mostrar() {
		cout << this->nombre << endl;
	}
};