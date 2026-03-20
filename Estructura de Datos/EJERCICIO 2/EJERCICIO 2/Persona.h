#include <iostream>
#include <string>
using namespace std;

template <typename T>
class Persona {
private:
	T sueldo;
	string nombre;
	string cedula;

private:
	int sumaRecursiva(string cedula, int pos) {
		if (pos == 9) return 0;

		int digito = stoi(string(1, cedula[pos]));
		if (pos % 2 == 0) {
			digito *= 2;
			if (digito > 9) digito -= 9;
		}

		return digito + sumaRecursiva(cedula, pos+1);
	}
public:

	//primera forma de hacer el constructor
	//Persona(T valor): sueldo(valor){}

	//segunda forma de hacer el contructor

	Persona(T valor, string nombre, string cedula) {
		this->sueldo = valor;
		this->nombre = nombre;
		this->cedula = cedula;
	}

	Persona(T valor, string nombre) {
		this->sueldo = valor;
		this->nombre = nombre;
	}


	Persona operator+(Persona& otra) {
		return Persona(this->sueldo + otra.sueldo,this->nombre.append(otra.nombre));
	}

	T mostrarSueldo() {
		return this->sueldo;
	}

	void setsueldo(Persona& otra) {
		sueldo = otra.sueldo;
	}

	
	T operator> (Persona& otra) {
		return this->sueldo> otra.sueldo ? this->sueldo: otra.sueldo;
	}

	string mostrarNombre() {
		return this->nombre;
	}

	void intercambiar(Persona& otra) {
		string aux = otra.nombre;
		otra.nombre = this->nombre;
		this->nombre = aux;
	}


	string mostrarCedula(){
		return this->cedula;
	}

	bool dniEcuador() {
		int suma = 0;
		int ultimoDigito = stoi(string(1, this->cedula[9]));
		for (int pos = 0; pos < 9;++pos) {
			int digito = stoi(string(1, this->cedula[pos]));
			if (pos % 2 == 0) {
				digito *= 2;
				if (digito > 9)digito -= 9;
			}
			suma += digito;
		}

		int verificador = (10 - (suma % 10)) % 10;
		return verificador == ultimoDigito;
	}

	bool dniEcuadorRecursivo() {
		int suma = sumaRecursiva(this->cedula, 0);
		int ultimoDigito = stoi(string(1, this->cedula[9]));
		int verificador = (10 - (suma % 10)) % 10;
		return verificador == ultimoDigito;
	}
};
