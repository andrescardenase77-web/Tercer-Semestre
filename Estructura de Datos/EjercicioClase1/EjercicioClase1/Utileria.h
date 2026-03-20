#include <iostream>
#include <string>
#include <vector>

using namespace std;

class Utileria {
private:
	vector<int> dividos;

private:
	std::string esPrimo(int numero) {
		int contador = 0;
		for (int pos = 1;pos <= numero;pos++) {
			contador += (numero % pos == 0 ? 1 : 0);
			if (numero % pos == 0) dividos.push_back(pos);
		}
		return (contador > 2 ? "No es primo" : "Es primo");
	}

	bool esBisiesto(int numero) {
		return (numero % 4 == 0 ? true : false);
	}

public:
	void comprobar(int numero) {
		cout << (esBisiesto(numero) ? "Es bisiesto" : "No es bisiesto") << endl;
		cout << esPrimo(numero) << endl;
	}

	void mostrarVector() {
		for (int numero : dividos) {
			cout << numero << endl;
		}
	}

	void variable(string nombre1, string& nombre2) {
		nombre1 = "Ismael";
		nombre2 = "Sandoval";

		cout << "Valores modificados: " << nombre1 << " " << nombre2 << endl;
	}
	void limpiarVector() {
		dividos.clear();
	}
};

