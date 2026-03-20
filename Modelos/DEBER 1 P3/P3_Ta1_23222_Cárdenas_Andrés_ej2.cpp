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

vector<int> encontrarCicloEuler(vector<vector<int>> matriz) {
    int n = matriz.size();
    vector<int> ciclo;
    vector<vector<int>> copia = matriz;
    vector<int> pila;
    pila.push_back(0); // Empieza desde el vertice 1 (indice 0)
    while (!pila.empty()) {
        int v = pila.back();
        bool tieneArista = false;
        for (int u = 0; u < n; ++u) {
            if (copia[v][u] > 0) {
                copia[v][u]--;
                copia[u][v]--;
                pila.push_back(u);
                tieneArista = true;
                break;
            }
        }
        if (!tieneArista) {
            ciclo.push_back(v);
            pila.pop_back();
        }
    }
    // Invertir el ciclo manualmente
    for (int i = 0, j = ciclo.size() - 1; i < j; ++i, --j) {
        int temp = ciclo[i];
        ciclo[i] = ciclo[j];
        ciclo[j] = temp;
    }
    return ciclo;
}

int main() {
    vector<pair<int, int>> aristas;
    int numVertices;
    leerListaAristas(aristas, numVertices);
    vector<vector<int>> adyacencia = aristasAAdyacencia(aristas, numVertices);
    // Verificar que todos los grados sean pares
    bool gradosPares = true;
    for (int i = 0; i < adyacencia.size(); ++i) {
        int grado = 0;
        for (int j = 0; j < adyacencia.size(); ++j) {
            grado += adyacencia[i][j];
        }
        if (grado % 2 != 0) {
            gradosPares = false;
            break;
        }
    }
    if (!gradosPares) {
        cout << "No todos los vertices tienen grado par. No existe ciclo de Euler.\n";
        return 0;
    }
    // Encontrar ciclo de Euler
    vector<int> ciclo = encontrarCicloEuler(adyacencia);
    cout << "Ciclo de Euler encontrado:\n";
    for (int v : ciclo) {
        cout << (v + 1) << " ";
    }
    cout << endl;
    return 0;
}
