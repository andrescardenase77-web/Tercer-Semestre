#include <iostream>

using namespace std;

int main()
{
    int guardias = 0, salas = 0, posSalas = 2;
    cout << "Ingresa el numero de salas: ";
    cin >> salas;
    guardias = (salas + 2) / 3;
    cout << "Tenemos en total " << guardias << " guardias" << endl;
    while (guardias > 0) {
        if (posSalas > salas) {
            posSalas--;
        }
        guardias--;
        cout << "Hay un guardia en la sala: " << posSalas << endl;
        posSalas += 3;
    }
}
