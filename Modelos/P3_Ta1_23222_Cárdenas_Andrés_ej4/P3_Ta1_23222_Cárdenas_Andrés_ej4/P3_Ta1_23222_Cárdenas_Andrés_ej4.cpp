#include <iostream>
#include <vector>
using namespace std;

void leerListaAristas(vector<pair<int, int>>& aristas, int& numVertices) {
    int cantidadAristas;
    cout << "Ingrese el numero de vertices: ";
    cin >> numVertices;
    cout << "Ingrese el numero de aristas: ";
    cin >> cantidadAristas;
    cout << "Ingrese las aristas como pares de enteros (vertice1 vertice2):\n";
    for (int i = 0; i < cantidadAristas; ++i) {
        int v1, v2;
        cin >> v1 >> v2;
        aristas.push_back({ v1, v2 });
    }
}

vector<vector<int>> aristasAAdyacencia(const vector<pair<int, int>>& aristas, int numVertices) {
    vector<vector<int>> matriz(numVertices, vector<int>(numVertices, 0));
    for (const auto& arista : aristas) {
        int v1 = arista.first - 1;
        int v2 = arista.second - 1;
        matriz[v1][v2]++;
        matriz[v2][v1]++;
    }
    return matriz;
}

void buscarTrayectorias(int actual, int destino, vector<vector<int>>& matriz, vector<bool>& visitado, vector<int>& camino, vector<vector<int>>& trayectorias) {
    visitado[actual] = true;
    camino.push_back(actual);
    if (actual == destino) {
        trayectorias.push_back(camino);
    }
    else {
        for (int i = 0; i < matriz.size(); ++i) {
            if (matriz[actual][i] > 0 && !visitado[i]) {
                buscarTrayectorias(i, destino, matriz, visitado, camino, trayectorias);
            }
        }
    }
    camino.pop_back();
    visitado[actual] = false;
}

int main() {
    vector<pair<int, int>> aristas;
    int numVertices;
    leerListaAristas(aristas, numVertices);
    vector<vector<int>> adyacencia = aristasAAdyacencia(aristas, numVertices);
    int inicio, fin;
    cout << "Ingrese el vertice de inicio: ";
    cin >> inicio;
    cout << "Ingrese el vertice de fin: ";
    cin >> fin;
    vector<bool> visitado(numVertices, false);
    vector<int> camino;
    vector<vector<int>> trayectorias;
    buscarTrayectorias(inicio - 1, fin - 1, adyacencia, visitado, camino, trayectorias);
    cout << "Trayectorias simples entre " << inicio << " y " << fin << ":\n";
    for (const auto& tray : trayectorias) {
        for (int v : tray) cout << (v + 1) << " ";
        cout << endl;
    }
    if (trayectorias.empty()) cout << "No existe trayectoria simple entre esos vertices.\n";
    return 0;
}

