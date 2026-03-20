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

	int promedioEdades() {
		int suma=0;
		int dim = listaLocal.size();
		for (auto objeto : listaLocal) {
			suma+=objeto.getEdad();
		}
		return suma / dim;
	}

	void comprobarCedulas() {
		for (auto objeto : listaLocal) {
			if(objeto.validarCedulaPeru()) cout<<"El animal con cedula: "<<objeto.getCedula()<<" es peruano"<<endl;
			if (objeto.dniEcuador()) cout << "El animal con cedula: " << objeto.getCedula() << " es ecuatoriano"<<endl;
		}
	}

};