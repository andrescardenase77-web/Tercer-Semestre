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
		for (auto objeto : listaLocal) { /*auto es para que ese objeto sea capaz de adaptarse a los cambios
			y funcione bien con lo que pongas*/
			objeto.mostrar();
		}
		cout << endl;
	}

	void ordenar() {
		listaLocal.sort(); //el sort va a buscar ek operador < que hiciste en Persona
	}

	template <typename V>
	void ordenarPor(V orden) {
		listaLocal.sort(orden);
	}

};