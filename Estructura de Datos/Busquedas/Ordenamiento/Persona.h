#pragma once
#include <string>
#include <iostream>

using namespace std;

class Persona {
private:
	string nombre;
	int edad;

public:

	Persona(const string& nombre, int edad)
		: nombre(nombre), edad(edad)
	{
	}

	int getEdad() {
		return this->edad;
	}

	string getNombre() {
		return this->nombre;
	}

	void setEdad(int edad) {
		this->edad = edad;
	}

	void setNombre(string nombre) {
		this->nombre = nombre;
	}

	bool operator<(const Persona& otra) {
		return this->edad < otra.edad;
	}

	void mostrar() {
		cout << nombre << " " << edad << endl;
	}

};
