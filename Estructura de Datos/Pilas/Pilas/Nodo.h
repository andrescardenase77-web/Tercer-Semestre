#include<iostream>
#include<string>
#include"Persona.h"
using namespace std;
class Nodo {
public:
	Persona persona;
	Nodo* siguiente;

	Nodo(Persona nueva) {
		persona = nueva;
		siguiente = nullptr;
	}
};