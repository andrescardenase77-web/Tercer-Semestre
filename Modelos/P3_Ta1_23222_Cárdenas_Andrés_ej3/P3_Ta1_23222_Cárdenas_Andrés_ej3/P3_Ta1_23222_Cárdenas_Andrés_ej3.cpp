#include <iostream>
#include <vector>
#include <queue>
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

bool esBipartito(const vector<vector<int>>& matriz, vector<int>& conjuntoA, vector<int>& conjuntoB) {
    int n = matriz.size();
    vector<int> color(n, -1); // -1: no visitado, 0: conjunto A, 1: conjunto B
    queue<int> cola; // Creamos una cola para recorrer los vertices por niveles (BFS)
    for (int inicio = 0; inicio < n; ++inicio) {
        if (color[inicio] == -1) {
            color[inicio] = 0; // Asignamos el primer color
            cola.push(inicio); // Metemos el primer vertice a la cola
            while (!cola.empty()) { // Mientras haya elementos en la cola
                int v = cola.front(); cola.pop(); // Sacamos el primero de la cola
                for (int u = 0; u < n; ++u) {
                    if (matriz[v][u]) {
                        if (color[u] == -1) {
                            color[u] = 1 - color[v]; // Asignamos el color opuesto
                            cola.push(u); // Metemos el vecino a la cola para seguir explorando
                        }
                        else if (color[u] == color[v]) {
                            // Si encontramos dos vecinos con el mismo color, no es bipartito
                            return false;
                        }
                    }
                }
            }
        }
    }
    // Llenamos los conjuntos segun el color asignado
    for (int i = 0; i < n; ++i) {
        if (color[i] == 0) conjuntoA.push_back(i + 1);
        else conjuntoB.push_back(i + 1);
    }
    return true;
}

int main() {
    vector<pair<int, int>> aristas;
    int numVertices;
    leerListaAristas(aristas, numVertices);
    vector<vector<int>> adyacencia = aristasAAdyacencia(aristas, numVertices);
    vector<int> conjuntoA, conjuntoB;
    if (esBipartito(adyacencia, conjuntoA, conjuntoB)) {
        cout << "La grafica es bipartita.\n";
        cout << "Conjunto A: ";
        for (int v : conjuntoA) cout << v << " ";
        cout << "\nConjunto B: ";
        for (int v : conjuntoB) cout << v << " ";
        cout << endl;
    }
    else {
        cout << "La grafica NO es bipartita.\n";
    }
    return 0;
}
