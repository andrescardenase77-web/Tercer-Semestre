#include <iostream>
#include <fstream> //permite trabajar con archivos txt
#include <climits> //ayuda a establecer limites en una variable

using namespace std;

void crearArchivo() {
    ofstream datos("datos.txt"); //esto escribe datos en un archivo
    for (int cantidad = 1;cantidad <= 100;++cantidad) {
        datos << rand() % ((15000*2)-1)+1<<" ";
    }
    datos.close();
}

bool estaOrdenado(string direccion) {
    ifstream archivo(direccion);
    int actual, anterior;

    if (!(archivo >> anterior)) return false;

    while (archivo >> actual) {
        if (anterior > actual) return false;
        anterior = actual;
    }
    archivo.close();
    return true;
}

void distribuir(string origen, string archivo1, string archivo2) {
    ifstream archiOrigen(origen); //ifstream es para sacar datos del archivo
    ofstream archi1(archivo1); //ofstream es para escribir datos en un archivo
    ofstream archi2(archivo2);

    int actual, anterior;
    bool direccion = true; //true representa que empieza en izquierda en este caso

    archiOrigen >> anterior;
    while (archiOrigen >> actual) {
        if (direccion) {
            archi1 << anterior << " ";
        }
        else {
            archi2 << anterior << " ";
        }
        if (actual < anterior) 
            direccion = !direccion;
        anterior = actual;
    }
    //como la ultima posicion no la guardo la guardas
    if (direccion) {
        archi1 << anterior << " ";
    }
    else {
        archi2 << anterior << " ";
    }
    archiOrigen.close();
    archi1.close();
    archi2.close();
}

void mezclaDirecta(string archiIzq, string archiDer, string archiFin) {
    ifstream archi1(archiIzq);
    ifstream archi2(archiDer);
    ofstream destinoFinal(archiFin);

    int comIzq, comDer;
    bool hayIzq = bool(archi1 >> comIzq);
    bool hayDer = bool(archi2 >> comDer);
    bool finalIzq = false;
    bool finalDer = false;
    int anteriorIzq = INT_MIN, anteriorDer = INT_MIN; //Es el valor mas pequeno que puede almacenar un int

    while (hayIzq || hayDer) {
        while (hayIzq && hayDer && !finalIzq && !finalDer) {
            if (comIzq <= comDer) {
                destinoFinal << comIzq << " ";
                anteriorIzq = comIzq;
                hayIzq = bool(archi1 >> comIzq);
                finalIzq = hayIzq && (comIzq < anteriorIzq);
            }
            else {
                destinoFinal << comDer <<" ";
                anteriorDer = comDer;
                hayDer = bool(archi2 >> comDer);
                finalDer = hayDer && (comDer < anteriorDer);
            }
        }
        while (hayIzq && !finalIzq) {
            destinoFinal << comIzq << " ";
            anteriorIzq = comIzq;
            hayIzq = bool(archi1 >> comIzq);
            finalIzq = hayIzq && (comIzq < anteriorIzq);
        }
        while (hayDer && !finalIzq) {
            destinoFinal << comDer << " ";
            anteriorDer = comDer;
            hayDer = bool(archi2 >> comDer);
            finalDer = hayDer && (comDer < anteriorDer);
        }
        finalIzq = false;
        finalDer = false;
        anteriorIzq = INT_MIN;
        anteriorDer = INT_MIN;
    }
    archi1.close();
    archi2.close();
    destinoFinal.close();
}

int main()
{
    string origen = "datos.txt";
    string archi1 = "aux1.txt";
    string archi2 = "aux2.txt";
    string salida = "final.txt";

    crearArchivo();
    cout << "Archivo creado con exito"<<endl;

    cout << "Iniciando proceso de ordenamiento" << endl;
    while (!estaOrdenado(origen)) {
        distribuir(origen, archi1, archi2);
        mezclaDirecta(archi1, archi2, salida);
        origen = salida;
    }
    cout << "Ordenamiento finalizado" << endl;
}