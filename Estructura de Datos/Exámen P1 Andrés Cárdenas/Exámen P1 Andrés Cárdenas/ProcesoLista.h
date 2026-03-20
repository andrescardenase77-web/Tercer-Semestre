#pragma once
#include <iostream>
#include <list>
#include <string>

template <typename T>
class ProcesoLista {
private:
	list<T> listaLocal;
public:
	void agregarEelemento(T objeto) {
		listaLocal.push_back(objeto);
	}

	void mostrarLista() {
		for (auto objeto : listaLocal) {
			objeto.mostrar();
		}
		cout << endl;
	}

	void ordenar() {
		listaLocal.sort();
	}

	template <typename V>
	void ordenarPor(V orden) {
		listaLocal.sort(orden);
	}

};