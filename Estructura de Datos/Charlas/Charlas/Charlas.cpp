#include <iostream>
#include <vector>
#include <string>
#include <algorithm>

using namespace std;

class Charla {
public:
    string nombre;
    int inicio;
    int fin;
    int duracion;
    int salaAsignada = -1;
    Charla(string n, int i, int f, int d) {
        nombre = n;
        inicio = i;
        fin = f;
        duracion = d;
    }
};

class Sala {
public:
    string nombre;
    int limiteHoras;
    int usado = 0;
    vector<pair<int, int>> horarioUsado;
    Sala(string n, int l) {
        nombre = n;
        limiteHoras = l;
    }
};

bool estaLibre(const Sala& sala, int inicio, int fin) {
    for (auto& horario : sala.horarioUsado) {
        if (max(inicio, horario.first)<min(fin,horario.second)) {
            return true;
        }
    }
    return false;
}

bool asignarCharla(int pos, vector<Sala>& salas, vector<Charla>& charlas) {
    if (pos == charlas.size()) return true;
    for (int posi = 0;posi < salas.size();++posi) {
        if (!estaLibre(salas[posi], charlas[pos].inicio, charlas[pos].fin)
            && salas[posi].usado+charlas[pos].duracion <= salas[posi].limiteHoras)
        {
            salas[posi].usado += charlas[pos].duracion;
            salas[posi].horarioUsado.push_back({ charlas[pos].inicio, charlas[pos].fin });
            charlas[pos].salaAsignada = posi;

            if (asignarCharla(pos + 1, salas, charlas)) {
                return true;
            }

            salas[posi].usado -= charlas[pos].duracion;
            salas[posi].horarioUsado.pop_back();
            charlas[pos].salaAsignada = -1;
        }
    }
    return false;
}

int convertirHoras(const string& horas ) {
    int hora = stoi(horas.substr(0, 2)); // substr(donde incia, longitud)
    int minutos = stoi(horas.substr(3, 2));

    return (hora*60 + minutos);
}

void imprimir(vector<Charla> charlas) {
    for (int i = 0;i < charlas.size();i++) {
        cout << "Charla: " << charlas[i].nombre << " en sala: " << charlas[i].salaAsignada << endl;
    }
}

int main()
{
    vector<Sala> salas;
    vector<Charla> charlas;

    charlas.push_back(Charla("Estructura", convertirHoras("10:30"), convertirHoras("12:30"),
        convertirHoras("12:30") - convertirHoras("10:30")));
    charlas.push_back(Charla("Modelos", convertirHoras("12:30"), convertirHoras("14:30"),
        convertirHoras("14:30") - convertirHoras("12:30")));
    charlas.push_back(Charla("Estadistica", convertirHoras("11:30"), convertirHoras("12:30"),
        convertirHoras("12:30") - convertirHoras("11:30")));

    salas.push_back(Sala("S 1", 6));
    salas.push_back(Sala("S 2", 8));
    salas.push_back(Sala("S 3", 5));

    bool a = asignarCharla(0, salas, charlas);

    imprimir(charlas);
}
