#pragma once
#include <iostream>
#include <string>
#include <conio.h>
using namespace std;
class Producto {
private:
	float costo;
	float precio;
	string nombre;
	string estado; //nuevo o usado
public:


	Producto(float costo, string nombre, string estado)
	{
		this->costo = costo;
		this->nombre = nombre;
		this->estado = estado;
		setPrecio(costo);
	}
	void setCosto(float costo) {
		this->costo = costo;
	}
	void setPrecio(float costo) {
		this->precio = costo * 1.2;
	}
	void setNombre(string nombre) {
		this->nombre = nombre;
	}
	void setEstado(string estado) {
		this->estado = estado;
	}
	float getCosto() {
		return this->costo;
	}
	float getPrecio() {
		return this->precio;
	}
	string getNombre() {
		return this->nombre;
	}
	string getEstado() {
		return this->estado;
	}
	bool operator<(Producto otra) {
		return this->nombre < otra.getNombre();
	}
	void mostrar() {
		cout << "Nombre:"<<this->nombre << "  Estado:" << this->estado << "  Costo:" << this->costo << "  Precio:" << this->precio << endl;
	}
};