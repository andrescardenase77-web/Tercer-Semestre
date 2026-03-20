#pragma once

#include <string>
#include <iostream>
#include <vector>
#include <conio.h>

using namespace std;

class Ciudad {
public:
	string nombre;
	vector<int> pesosDestino;
	vector<string> destinos;

	Ciudad() {}

	Ciudad(string nombre, vector<int> pesosDestino, vector<string> destinos) {
		this ->nombre = nombre;
		this->pesosDestino = pesosDestino;
		this->destinos = destinos;
	}
};