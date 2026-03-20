#pragma once
#include <iostream>
#include <string>

using namespace std;

class Persona {
private:
	string nombre;
	int edad;
	string cedula;
	bool esPrimo;
public:
	Persona() {
		this->nombre = "";
		this->edad = 0;
		this->cedula = "";
		this->esPrimo = false;
	}
	Persona(string nombre, int edad,string cedula) {
		this->nombre = nombre;
		this->edad = edad;
		this->cedula = cedula;
		this->esPrimo=determinarEsPrimo();
	}
	void mostrar() {
		string mensaje = this->esPrimo ? "La edad es un numero primo" : "La edad no es un numero primo";
		cout << this->nombre << " " << this->edad << " " << this->cedula<< " "<< mensaje << endl;
	}

	bool determinarEsPrimo() {
		if (edad <= 1) return false;
		if (edad == 2) return true;
		if (edad % 2 == 0) return false;
		for (int i = 3; i * i <= edad; i += 2) {
			if (edad % i == 0) return false;
		}
		return true;
	}
};