#include <iostream>
#include <vector>
#include <string>

using namespace std;

// Funcion para leer la lista de aristas


void leerListaAristas(vector<pair<int, int>> &aristas, int &numVertices) {
    int cantidadAristas;
    cout << "Ingrese el numero de vertices: ";
    cin >> numVertices;
    cout << "Ingrese el numero de aristas: ";
    cin >> cantidadAristas;
    cout << "Ingrese las aristas como pares de enteros (vertice1 vertice2):\n";
    for (int i = 0; i < cantidadAristas; ++i) {
        int v1, v2;
        cin >> v1 >> v2;
        aristas.push_back({v1, v2});
    }
}

void leerMatrizAdyacencia(vector<vector<int>> &matriz, int &numVertices) {
    cout << "Ingrese el numero de vertices: ";
    cin >> numVertices;
    matriz.resize(numVertices, vector<int>(numVertices));
    cout << "Ingrese la matriz de adyacencia (" << numVertices << "x" << numVertices << "):\n";
    for (int i = 0; i < numVertices; ++i) {
        for (int j = 0; j < numVertices; ++j) {
            cin >> matriz[i][j];
        }
    }
}

void leerMatrizIncidencia(vector<vector<int>> &matriz, int &numVertices, int &numAristas) {
    cout << "Ingrese el numero de vertices: ";
    cin >> numVertices;
    cout << "Ingrese el numero de aristas: ";
    cin >> numAristas;
    matriz.resize(numVertices, vector<int>(numAristas));
    cout << "Ingrese la matriz de incidencia (" << numVertices << "x" << numAristas << "):\n";
    for (int i = 0; i < numVertices; ++i) {
        for (int j = 0; j < numAristas; ++j) {
            cin >> matriz[i][j];
        }
    }
}

// Conversion: Lista de aristas a matriz de adyacencia
vector<vector<int>> aristasAAdyacencia(const vector<pair<int, int>> &aristas, int numVertices) {
    vector<vector<int>> matriz(numVertices, vector<int>(numVertices, 0));
    for (const auto &arista : aristas) {
        int v1 = arista.first - 1;
        int v2 = arista.second - 1;
        matriz[v1][v2] = 1;
        matriz[v2][v1] = 1; // Grafo no dirigido
    }
    return matriz;
}

// Conversion: Lista de aristas a matriz de incidencia
vector<vector<int>> aristasAIncidencia(const vector<pair<int, int>> &aristas, int numVertices) {
    int numAristas = aristas.size();
    vector<vector<int>> matriz(numVertices, vector<int>(numAristas, 0));
    for (int i = 0; i < numAristas; ++i) {
        int v1 = aristas[i].first - 1;
        int v2 = aristas[i].second - 1;
        matriz[v1][i] = 1;
        matriz[v2][i] = 1;
    }
    return matriz;
}

// Conversion: matriz de adyacencia a lista de aristas
vector<pair<int, int>> adyacenciaAAristas(const vector<vector<int>> &matriz) {
    int n = matriz.size();
    vector<pair<int, int>> aristas;
    for (int i = 0; i < n; ++i) {
        for (int j = i+1; j < n; ++j) {
            if (matriz[i][j]) {
                aristas.push_back({i+1, j+1});
            }
        }
    }
    return aristas;
}

// Conversion: matriz de adyacencia a matriz de incidencia
vector<vector<int>> adyacenciaAIncidencia(const vector<vector<int>> &matriz) {
    vector<pair<int, int>> aristas = adyacenciaAAristas(matriz);
    return aristasAIncidencia(aristas, matriz.size());
}

// Conversion: matriz de incidencia a lista de aristas
vector<pair<int, int>> incidenciaAAristas(const vector<vector<int>> &matriz) {
    int numVertices = matriz.size();
    int numAristas = matriz[0].size();
    vector<pair<int, int>> aristas;
    for (int j = 0; j < numAristas; ++j) {
        int v1 = -1, v2 = -1;
        for (int i = 0; i < numVertices; ++i) {
            if (matriz[i][j]) {
                if (v1 == -1) v1 = i+1;
                else v2 = i+1;
            }
        }
        if (v1 != -1 && v2 != -1)
            aristas.push_back({v1, v2});
    }
    return aristas;
}

// Conversion: matriz de incidencia a matriz de adyacencia
vector<vector<int>> incidenciaAAdyacencia(const vector<vector<int>> &matriz) {
    vector<pair<int, int>> aristas = incidenciaAAristas(matriz);
    return aristasAAdyacencia(aristas, matriz.size());
}

// Funciones de impresion
void imprimirMatriz(const vector<vector<int>> &matriz, const string &nombre) {
    cout << nombre << ":\n";
    for (const auto &fila : matriz) {
        for (int valor : fila) {
            cout << valor << " ";
        }
        cout << "\n";
    }
}

void imprimirAristas(const vector<pair<int, int>> &aristas) {
    cout << "Lista de aristas:\n";
    for (const auto &arista : aristas) {
        cout << arista.first << " " << arista.second << "\n";
    }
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
    reverse(ciclo.begin(), ciclo.end());
    return ciclo;
}

int main() {
    cout << "Seleccione el tipo de entrada:\n";
    cout << "1. Lista de aristas\n2. matriz de adyacencia\n3. matriz de incidencia\n4. Encontrar ciclo de Euler\nOpcion: ";
    int opcion;
    cin >> opcion;
    if (opcion == 1) {
        vector<pair<int, int>> aristas;
        int numVertices;
        leerListaAristas(aristas, numVertices);
        vector<vector<int>> adyacencia = aristasAAdyacencia(aristas, numVertices);
        vector<vector<int>> incidencia = aristasAIncidencia(aristas, numVertices);
        imprimirMatriz(adyacencia, "matriz de adyacencia");
        imprimirMatriz(incidencia, "matriz de incidencia");
    } else if (opcion == 2) {
        vector<vector<int>> adyacencia;
        int numVertices;
        leerMatrizAdyacencia(adyacencia, numVertices);
        vector<pair<int, int>> aristas = adyacenciaAAristas(adyacencia);
        vector<vector<int>> incidencia = adyacenciaAIncidencia(adyacencia);
        imprimirAristas(aristas);
        imprimirMatriz(incidencia, "matriz de incidencia");
    } else if (opcion == 3) {
        vector<vector<int>> incidencia;
        int numVertices, numAristas;
        leerMatrizIncidencia(incidencia, numVertices, numAristas);
        vector<pair<int, int>> aristas = incidenciaAAristas(incidencia);
        vector<vector<int>> adyacencia = incidenciaAAdyacencia(incidencia);
        imprimirAristas(aristas);
        imprimirMatriz(adyacencia, "matriz de adyacencia");
    } else if (opcion == 4) {
        cout << "Ingrese la grafica (puede ser lista de aristas, matriz de adyacencia o matriz de incidencia):\n";
        cout << "Seleccione el formato:\n1. Lista de aristas\n2. Matriz de adyacencia\n3. Matriz de incidencia\nOpcion: ";
        int subopcion;
        cin >> subopcion;
        vector<vector<int>> adyacencia;
        int numVertices;
        if (subopcion == 1) {
            vector<pair<int, int>> aristas;
            leerListaAristas(aristas, numVertices);
            adyacencia = aristasAAdyacencia(aristas, numVertices);
        } else if (subopcion == 2) {
            leerMatrizAdyacencia(adyacencia, numVertices);
        } else if (subopcion == 3) {
            vector<vector<int>> incidencia;
            int numAristas;
            leerMatrizIncidencia(incidencia, numVertices, numAristas);
            adyacencia = incidenciaAAdyacencia(incidencia);
        } else {
            cout << "Opcion no valida.\n";
            return 0;
        }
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
    } else {
        cout << "Opcion no valida.\n";
    }
    return 0;
}
