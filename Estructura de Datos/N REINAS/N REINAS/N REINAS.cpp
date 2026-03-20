#include <iostream>
#include <vector>
#include <cmath>

using namespace std;

const int N = 4;

// Crea un tablero de NxN lleno de ceros
vector<vector<int>> crearTablero(int n) {
    vector<vector<int>> tablero;
    for (int i = 0; i < n; i++) {
        vector<int> fila(n, 0); // crea un vector fila de dimension n relleno de 0, es un constructor
        tablero.push_back(fila);
    }
    //en este caso el vector mas grande representa las filas (fila 1, 2, 3, 4) y una vez que accedes en
    //alguna posicion entras al vector interno que son las columnas.
    return tablero;
}


// Inicializa el vector de posiciones de las reinas con valores inválidos (-1, -1)
vector<pair<int, int>> inicializarReinas(int n) {
    vector<pair<int, int>> reinas(n, { -1, -1 });
    //pair es una estructura que contiene 2 valores y accedes a ellos con .first o .second
    return reinas;
}

// Verifica si la reina actual puede colocarse en (fila, columna)
bool estadoValido(int fila, int columna, int reinaActual, const vector<pair<int, int>>& reinas) {
    /*Eso del const vector...& es segun para eficiencia, el const hace que no pueda ser modificada la
variable (si lo intentas mostraria un error) y el & es para que se pase por referencia, osea que
no se crea una copia del vector sino que se trabaja directamente con el original. Podrias eliminarlos
en este caso y no pasaria nada
*/
    for (int i = 0; i < reinaActual; i++) {
        int filaReina = reinas[i].first;
        int columnaReina = reinas[i].second;

        // Verificar conflicto en fila, columna o diagonal
        if (fila == filaReina ||
            columna == columnaReina ||
            abs(filaReina - fila) == abs(columnaReina - columna)) {
            //esa ultima es para ver si esta en la diagonal
            return false;
        }
    }
    return true;
}

// Algoritmo principal de backtracking para colocar las reinas
bool resolverNReinas(int reinaActual, int columnaActual,
    vector<pair<int, int>>& reinas,
    vector<vector<int>>& tablero) {
    cout << "\nIntentando colocar la reina " << reinaActual
        << " en la columna " << columnaActual << endl;

    // Caso base: todas las reinas han sido colocadas
    if (reinaActual >= N) {
        cout << "Todas las reinas han sido colocadas correctamente." << endl;
        return true;
    }

    // Probar cada fila en la columna actual
    for (int fila = 0; fila < N; fila++) {
        cout << "Probando fila " << fila << " y columna " << columnaActual << endl;

        if (estadoValido(fila, columnaActual, reinaActual, reinas)) {
            // Colocar la reina
            reinas[reinaActual] = { fila, columnaActual };
            tablero[fila][columnaActual] = 1;

            // Llamada recursiva para la siguiente reina
            if (resolverNReinas(reinaActual + 1, columnaActual + 1, reinas, tablero)) {
                return true;
            }

            // Si no se pudo colocar la siguiente reina, retroceder
            cout << "Posicion (" << fila << ", " << columnaActual << ") no funciono. Retrocediendo..." << endl;
            tablero[fila][columnaActual] = 0;
            reinas[reinaActual] = { -1, -1 };
        }
        else {
            cout << "No se puede colocar reina en (" << fila << ", " << columnaActual << ")" << endl;
        }
    }

    // No se encontro solución para esta configuración
    return false;
}

int main() {
    // Inicialización del tablero y las reinas
    vector<vector<int>> tablero = crearTablero(N);
    vector<pair<int, int>> reinas = inicializarReinas(N);

    cout << "Iniciando el algoritmo para resolver el problema de las " << N << " reinas." << endl;

    if (resolverNReinas(0, 0, reinas, tablero)) {
        cout << "\nSolucion encontrada:\n";
        for (const auto& fila : tablero) {
            for (int valor : fila) {
                cout << valor << " ";
            }
            cout << endl;
        }
    }
    else {
        cout << "No se encontró ninguna solución." << endl;
    }

    return 0;
}

