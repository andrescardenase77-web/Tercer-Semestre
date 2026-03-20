#ifndef DOCENTE_H
#define DOCENTE_H

#include <iostream>
#include <list>
#include "Persona.h"

using namespace std;
class Docente : public Persona {
private:
	string titulo;
	string materia;

public:
	Docente(string titulo, string materia, string cedula, string nombre) :Persona(cedula, nombre) {
		this->titulo = titulo;
		this->materia = materia;
	}

	string getTitulo() {
		return this->titulo;
	}

	void setTitulo(string titulo) {
		this->titulo = titulo;
	}

	string getMateria() {
		return this->materia;
	}

	void setMateria(string materia) {
		this->materia = materia;
	}

	void mostrar() {
		cout << this->getCedula() << " " << this->getNombre() << " " << this->titulo << " "<< this->materia << endl;
	}
};
#endif