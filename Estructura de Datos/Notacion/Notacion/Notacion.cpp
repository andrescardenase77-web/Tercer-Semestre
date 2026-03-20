
#include <iostream>
#include <stack>
#include <string>
#include <conio.h>
using namespace std;
#define dim 4

int prioridad(char valor) {
    if (valor == '^') return 3;
    if (valor == '*' || valor == '/') return 2;
    if (valor == '+' || valor == '-') return 1;
    return -1;
}

bool operador(char valor) {
    return prioridad(valor) != -1;
}

string infijaAPostfija(string expresion) {
    stack <char> pila;
    string resultado;
    for (char caracter : expresion) {
        if (isalpha(caracter)) {  //isalpha comprueba si los caracteres son letras (alfabeto)
            resultado += caracter;
        }
        else if (caracter == '(') {
            pila.push(caracter);
        }
        else if (caracter == ')') {
            while (!pila.empty() && pila.top() != '(') {
                resultado += pila.top();
                pila.pop();
            }
            pila.pop(); //elimina un elemento de la pila
        }
        else if (operador(caracter)) {
            while (!pila.empty() && prioridad(pila.top()) >= prioridad(caracter) ) {
                resultado += pila.top();
                pila.pop();
            }
            pila.push(caracter);
        }
    }
    while (!pila.empty()) {
        resultado += pila.top();
        pila.pop();
    }
    return resultado;
}

string infijaAPrefija(string expresion) {
    stack<char> pila;
    string resultado;
    string expresionReves = expresion;
    reverse(expresionReves.begin(), expresionReves.end()); //ojo que aqui los parentesis te quedan )(
    for (char& caracter : expresionReves) {
        if (caracter == '(') caracter = ')';
        else if (caracter == ')') caracter = '(';
    }
    for (char caracter : expresionReves) {
        if (isalpha(caracter)) {  //isalpha comprueba si los caracteres son letras (alfabeto)
            resultado += caracter;
        }
        else if (caracter == '(') {
            pila.push(caracter);
        }
        else if (caracter == ')') {
            while (!pila.empty() && pila.top() != '(') {
                resultado += pila.top();
                pila.pop();
            }
            if (!pila.empty()) pila.pop(); // elimina '(' si está presente
        }
        else if (operador(caracter)) {
            while (!pila.empty() && prioridad(pila.top()) > prioridad(caracter)) { //aqui no puede ser igual
                resultado += pila.top();
                pila.pop();
            }
            pila.push(caracter);
        }
    }
    while (!pila.empty()) {
        resultado += pila.top();
        pila.pop();
    }
    reverse(resultado.begin(), resultado.end());
    return resultado;
}

int main()
{
    string expresionInfija;
    int seleccion = 0;
    int tecla;
    string menu[] = { "Ingresar Expresion", "Infija a Prefija", "Infija a Postfija", "Salir" };
    do {
        system("cls");
        for (int pos = 0; pos < dim; ++pos) {
            cout << (seleccion == pos ? " > " : "") << menu[pos] << endl;

        }

        tecla = _getch();

        if (tecla == 80 && seleccion < dim-1) seleccion++;
        if (tecla == 72 && seleccion > 0) seleccion--;
        if (tecla == 13) {
            system("cls");
            switch (seleccion)
            {
            case 0:
                cout << "Ingresa la expresion infija: ";
                cin >> expresionInfija;
                break;
            case 1:
                if (expresionInfija == "")
                    cout << "Todavia no has ingresado alguna expresion!" << endl;
                else {
                    cout << infijaAPrefija(expresionInfija) << endl;
                }
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 2:
                if (expresionInfija == "")
                    cout << "Todavia no has ingresado alguna expresion!" << endl;
                else {
                    cout << infijaAPostfija(expresionInfija) << endl;
                }
                cout << "Pusla una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 3:
                seleccion = dim;
                break;
            }
        }
    } while (seleccion < dim);
}