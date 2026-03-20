#include <iostream>
#include <string>
using namespace std;

bool validarCedulaNumerica(string cedula) {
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

bool validarCedulaLetra(string cedula){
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
        return cedula[8] == 'K';
        break;
    case 1:
        return cedula[8] == 'A';
        break;
    case 2:
        return cedula[8] == 'B';
        break;
    case 3:
        return cedula[8] == 'C';
        break;
    case 4:
        return cedula[8] == 'D';
        break;
    case 5:
        return cedula[8] == 'E';
        break;
    case 6:
        return cedula[8] == 'F';
        break;
    case 7:
        return cedula[8] == 'G';
        break;
    case 8:
        return cedula[8] == 'H';
        break;
    case 9:
        return cedula[8] == 'I';
        break;
    case 10:
        return cedula[8] == 'J';
        break;
    default:
        return false;
    }

}

void esCedulaPeruana(string cedula) {
    if (cedula.size() == 9) {
        int num;
        bool valor;
        cout << "Tu cedula termina en un numero o una letra?" << endl;
        cout << "1. Numero" << endl;
        cout << "2. Letra" << endl;
        cin >> num;
        num == 1 ? valor = validarCedulaNumerica(cedula) : valor = validarCedulaLetra(cedula);
        valor ? cout << "Tu cedula es valida" << endl : cout << "Tu cedula no es valida" << endl;
    }
    else
        cout << "La cedula debe tener 9 caracteres" << endl;
}


int main()
{
    string cedula;
    int num;
    do {
        cout << "Ingresa la cedula: " << endl;
        cin >> cedula;
        esCedulaPeruana(cedula);
        cout << "Deseas ingresar otra cedula? Pulsa 1: ";
        cin >> num;
        cout << endl;
    } while (num==1); 
}

