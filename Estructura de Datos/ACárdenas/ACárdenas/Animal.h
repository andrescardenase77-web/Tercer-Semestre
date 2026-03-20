#ifndef ANIMAL_H
#define ANIMAL_H
#include <iostream>
#include <string>

using namespace std;
class Animal{
private: 
	int edad;
	string cedula;
	string color;
	string clasificacion; //carnivoro, hervivoro u omnivoro

public:
	Animal(int edad, string cedula, string color, string clasificacion) {
		this-> edad=edad ;
		this-> cedula= cedula;
		this-> color=color ;
		this-> clasificacion=clasificacion ; 
	}

	int getEdad() {
		return edad;
	}
	string getCedula() {
		return cedula;
	}
	string getColor() {
		return color;
	}
	string getClasificacion(){
        return clasificacion;
	}

    bool operator <(Animal otro) {
        return this->cedula < otra.getCedula();
    }

    bool validarCedulaPeru() {
        int suma = 0;
        for (int i = 0; i < 8;i++) {
            switch (i) {
            case 0:
                suma += stoi(string(1, cedula[i])) * 3;
                break;
            case 1:
                suma += stoi(string(1, cedula[i])) * 2;
                break;
            case 2:
                suma += stoi(string(1, cedula[i])) * 7;
                break;
            case 3:
                suma += stoi(string(1, cedula[i])) * 6;
                break;
            case 4:
                suma += stoi(string(1, cedula[i])) * 5;
                break;
            case 5:
                suma += stoi(string(1, cedula[i])) * 4;
                break;
            case 6:
                suma += stoi(string(1, cedula[i])) * 3;
                break;
            case 7:
                suma += stoi(string(1, cedula[i])) * 2;
                break;
            }
        }
        int clave = 11 - (suma % 11);
        if (clave == 11)
            clave = 0;
        switch (clave) {
        case 0:
            return 6 == stoi(string(1, cedula[8]));
            break;
        case 1:
            return 7 == stoi(string(1, cedula[8]));
            break;
        case 2:
            return 8 == stoi(string(1, cedula[8]));
            break;
        case 3:
            return 9 == stoi(string(1, cedula[8]));
            break;
        case 4:
            return 0 == stoi(string(1, cedula[8]));
            break;
        case 5:
            return 1 == stoi(string(1, cedula[8]));
            break;
        case 6:
            return 1 == stoi(string(1, cedula[8]));
            break;
        case 7:
            return 2 == stoi(string(1, cedula[8]));
            break;
        case 8:
            return 3 == stoi(string(1, cedula[8]));
            break;
        case 9:
            return 4 == stoi(string(1, cedula[8]));
            break;
        case 10:
            return 5 == stoi(string(1, cedula[8]));
            break;
        default:
            return false;
        }
    }

    bool dniEcuador() {
        int suma = 0;
        int ultimoDigito = stoi(string(1, this->cedula[9]));
        for (int pos = 0; pos < 9;++pos) {
            int digito = stoi(string(1, this->cedula[pos]));
            if (pos % 2 == 0) {
                digito *= 2;
                if (digito > 9)digito -= 9;
            }
            suma += digito;
        }

        int verificador = (10 - (suma % 10)) % 10;
        return verificador == ultimoDigito;
    }

    void mostrar() {
        cout << edad << " " << cedula << " " << color << " " << clasificacion << endl;
    }

};
#endif
