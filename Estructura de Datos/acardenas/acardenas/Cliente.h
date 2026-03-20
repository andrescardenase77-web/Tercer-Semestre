#pragma once

#include <string>
#include <iostream>
#include "Pila.h"

using namespace std;

class Cliente {
private:
	Pila nombre;
	string cedula;
	string producto;
	string domicilio;


public:
	Cliente(Pila nombre, string cedula, string producto, string domicilio) {
		this->nombre = nombre;
		this->cedula = cedula;
		this->producto = producto;
		this->domicilio = domicilio;
	}

	Cliente() {

	}

	string getCedula() {
		return this->cedula;
	}

	string getProducto() {
		return this->producto;
	}

	string getDomicilio() {
		return this->domicilio;
	}

	void mostrar() {

		this->nombre.imprimirPila();
		cout << " " << this->cedula << " " << this->domicilio << " " << this->producto<< endl;
	}

};