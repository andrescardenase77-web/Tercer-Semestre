#pragma once
#include <iostream>
#include <string>

using namespace std;

class Persona {
private:
	string nombre;
	int edad;
public:
	Persona() {
		this->nombre = "";
		this->edad = 0;
	}
	Persona(string nombre, int edad) {
		this->nombre = nombre;
		this->edad = edad;
	}
	void mostrar() {
		cout << this->nombre << " "<< this->edad << " " << 2025-edad << endl;
	}
};
