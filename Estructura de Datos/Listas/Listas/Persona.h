#pragma once
#ifndef PERSONA_H
#define PERSONA_H


#include <iostream>
#include <string>

using namespace std;


class Persona
{
private:
	string cedula;
	string nombre;

private:

public:
	Persona(string cedula, string nombre) {
		this->cedula = cedula;
		this->nombre = nombre;
	}

	bool operator<(Persona otra) {
		return this->nombre < otra.getNombre();
	}

	string getCedula() {
		return this->cedula;
	}

	void setCedula(string cedula) {
		this->cedula = cedula;
	}
	string getNombre() {
		return this->nombre;
	}

	void setNombre(string nombre) {
		this->nombre = nombre;
	}

	void mostrar() {
		cout << this->cedula << " " << this->nombre << endl;
	}
};

#endif
