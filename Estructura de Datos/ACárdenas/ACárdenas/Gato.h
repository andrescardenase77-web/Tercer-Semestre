#include <iostream>
#include <string>
#include "Animal.h"
using namespace std;

class Gato:public Animal {
private:
	int numVecesDuerme[3]; //cuantas en el dia, cuantas en la tarde, cuantas de noche
	bool vacunaCidaFelino;
public:
	Gato(int edad, string cedula, string color, string clasificacion, int num[], bool vacuna) :Animal(edad, cedula, color, clasificacion) {
		for (int i = 0;i < 3;i++) {
			numVecesDuerme[i]=num[i];
		}
		vacunaCidaFelino = vacuna;
	}

	void imprimirVecesDuerme() {
		for (int i = 0;i < 3;i++) {
			cout << ""<<numVecesDuerme[i];
		}
		cout << endl;
	}

	void mostrar() {
		cout << getEdad() << " " << getCedula() << " " << getColor() << " " << getClasificacion() << " "<<vacunaCidaFelino;
		this->imprimirVecesDuerme();
	}


};