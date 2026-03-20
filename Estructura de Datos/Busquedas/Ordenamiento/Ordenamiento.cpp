#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include "Persona.h"
#include <unordered_map>
#include <fstream>
#include <sstream>


using namespace std;

void mostrar(vector<Persona> personas) {
    for (int pos = 0;pos < personas.size();++pos) {
        cout << personas[pos].getNombre() << " " << personas[pos].getEdad() << endl;
    }
}

void guardarEnArchivo(Persona nueva) {
    ofstream datos("persona.txt",ios::app);
    //eso del ios es para que continues escribiendo el archivo desde el final
    datos << nueva.getNombre() << " " << nueva.getEdad() << endl;
    datos.close();
}

vector<Persona> leer() {
    vector <Persona> conjunto;
    ifstream datos("persona.txt");
    string linea;

    while (getline(datos, linea)) {
        stringstream ss(linea);
        string nom;
        int edo;
        if (ss >> nom >> edo) {
            conjunto.push_back(Persona(nom, edo));
        }
    }
    datos.close();
    return conjunto;
}

int buscarSecuencial(vector<Persona> personas, string busqueda) {
    for (int pos = 0;pos < personas.size();++pos) {
        if (personas[pos].getNombre() == busqueda) {
            return pos;
        }
    }
    return -1;
}

int buscaBinario(vector<Persona> personas, int busqueda) {
    int inicio = 0;
    int fin = personas.size() - 1;

    while (inicio<=fin) {
        int mitad = (inicio + fin) / 2;
        if (personas[mitad].getEdad() == busqueda) {
            return mitad;
        }
        else if (personas[mitad].getEdad() < busqueda) {
            inicio = mitad + 1;
        }
        else {
            fin = mitad - 1;
        }
    }
    return -1;
}

int main()
{
    string nom;
    int edo;
    int pos=0;
    vector<Persona> conjunto{
        Persona("Ana",26),
        Persona("David",21),
        Persona("Andres",24),
        Persona("Deivis",38),
        Persona("Nathaly",32),
        Persona("Evelyn",20),
        Persona("Tania",17),
    };
    vector<Persona> conjunto1;


    cout << "Ingrese nombre a buscar: "; cin >> nom;
    cout << "Ingrese edad a buscar: "; cin >> edo;

    //Busqueda secuencial
    pos=buscarSecuencial(conjunto, nom);
    cout << "Persona encontrada: " << conjunto[pos].getNombre() << " " << conjunto[pos].getEdad() << endl;

    //Busqueda binaria
    sort(conjunto.begin(), conjunto.end());
    pos = buscaBinario(conjunto, edo);
    cout << "Persona encontrada: " << conjunto[pos].getNombre() << " " << conjunto[pos].getEdad() << endl;
    
    //Busqueda hashing
    unordered_map<string, Persona>hashMap;

    hashMap["David"] = Persona("David", 30);
    //esto es como los diccionarios de pyton, si encuentra el string David crea una persona, clave-valor
    hashMap["Hugo"] = Persona("Hugo", 15);
    hashMap["Ana"] = Persona("Ana", 28);
    hashMap["Pepa"] = Persona("Pepa", 25);

    if (hashMap.find(nom)!=hashMap.end()) {
        hashMap[nom].mostrar();
    }


    /* ACTIVIDAD EN CLASE
    for (int i = 0; i < 10;i++) {
        cout << "Ingrese nombre de la Persona " << i+1<< ": "; cin >> nom;
        cout << "Ingrese la edad de la Persona: "; cin >> edo;
        conjunto1.push_back(Persona(nom, edo));
    }
    cout << "Ingrese nombre a buscar: "; cin >> nom;
    cout << "Ingrese edad a buscar: "; cin >> edo;

    //Busqueda secuencial
    pos=buscarSecuencial(conjunto1, nom);
    cout << "Persona encontrada: " << conjunto1[pos].getNombre() << " " << conjunto1[pos].getEdad() << endl;

    //Busqueda binaria
    sort(conjunto1.begin(), conjunto1.end());
    pos = buscaBinario(conjunto1, edo);
    cout << "Persona encontrada: " << conjunto1[pos].getNombre() << " " << conjunto1[pos].getEdad() << endl;
    */

    //Actividad en Clase 2
    int seleccion = 0;
    cout << "1. INGRESAR" << endl;
    cout << "2. MOSTRAR" << endl;
    cin >> seleccion;
    if (seleccion == 1) {
        for (int i = 0; i < 3;i++) {
            cout << "Ingrese nombre de la Persona " << i + 1 << ": "; cin >> nom;
            cout << "Ingrese la edad de la Persona: "; cin >> edo;
            guardarEnArchivo(Persona(nom, edo));
        }
    }
    else if (seleccion == 2) {
        vector<Persona> personas = leer();
        mostrar(personas);
    }
}

