#include <iostream>
#include <string>
#include "Animal.h"
using namespace std;

class Perro :public Animal {
private:
	string origen;
	string raza;
public:
	Perro(int edad, string cedula, string color, string clasificacion, string o, string r) :Animal(edad, cedula, color, clasificacion) {
		origen = o;
		raza = r;
	}

	void mostrar() {
		cout << getEdad() << " " << getCedula() << " " << getColor() << " " << getClasificacion() << " " << origen<<" " << raza << endl;
	}
};