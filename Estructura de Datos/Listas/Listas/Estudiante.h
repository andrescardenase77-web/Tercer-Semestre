#include <iostream>
#include <list>
#include "Persona.h"

using namespace std;
class Estudiante : public Persona {
private:
	float nota;
public:
	Estudiante(float nota, string cedula, string nombre):Persona(cedula,nombre) {
		this->nota = nota;
	}

	float getNota() {
		return this->nota;
	}

	void setNota(float nota) {
		this->nota = nota;
	}

	void mostrar() {
		cout << this->getCedula() <<" "<< this->getNombre() << " " << this->nota << endl;
	}
};
