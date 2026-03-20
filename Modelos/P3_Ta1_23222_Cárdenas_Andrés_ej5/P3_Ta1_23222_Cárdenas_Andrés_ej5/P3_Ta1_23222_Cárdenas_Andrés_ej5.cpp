#include <iostream>
#include <vector>
using namespace std;

void leerMatrizAdyacencia(vector<vector<int>>& matriz, int& numVertices) {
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

int main() {
    vector<vector<int>> matrizA, matrizB;
    int nA, nB;
    cout << "Grafo A:\n";
    leerMatrizAdyacencia(matrizA, nA);
    cout << "Grafo B:\n";
    leerMatrizAdyacencia(matrizB, nB);
    if (nA != nB) {
        cout << "Los grafos tienen diferente cantidad de vertices. No son isomorfos.\n";
        return 0;
    }
    vector<int> f(nA);
    cout << "Ingrese el isomorfismo propuesto como una lista de " << nA << " numeros separados por espacio.\n";
    cout << "El i-esimo numero indica a que vertice de B corresponde el vertice i de A.\n";
    cout << "Por ejemplo, si ingresa: 2 4 1 3\n";
    cout << "Significa: el vertice 1 de A va al 2 de B, el 2 de A al 4 de B, el 3 de A al 1 de B y el 4 de A al 3 de B.\n";
    cout << "Ingrese la lista:\n";
    for (int i = 0; i < nA; ++i) {
        cin >> f[i];
        --f[i];
    }
    // Verificamos el isomorfismo
    bool esIsomorfismo = true;
    for (int i = 0; i < nA; ++i) {
        for (int j = 0; j < nA; ++j) {
            if (matrizA[i][j] != matrizB[f[i]][f[j]]) {
                esIsomorfismo = false;
                break;
            }
        }
        if (!esIsomorfismo) break;
    }
    if (esIsomorfismo) {
        cout << "La funcion propuesta SI es un isomorfismo.\n";
    }
    else {
        cout << "La funcion propuesta NO es un isomorfismo.\n";
    }
    return 0;
}
