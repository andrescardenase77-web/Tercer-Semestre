#include <iostream>
#include <string>
#include <cstdlib>
#include <ctime>
using namespace std;

int main()
{
    int matAdya[4][4] = { 0 };
    string letras[4] = { "A","B","C","D" };

    matAdya[0][1] = 1; //A -> B
    matAdya[1][0] = 1; //B -> A

    matAdya[2][3] = 1; //C -> D
    matAdya[3][2] = 1; //D -> C

    cout << "    ";
    for (int pos = 0; pos < 4; pos++) {
        cout << letras[pos] << "    ";
    }
    cout << endl;
    for (int fil = 0;fil < 4;fil++) {
        cout << letras[fil]<<"   " ;
        for (int col = 0;col < 4;col++) {
            cout << matAdya[fil][col]<<"    ";
        }
        cout << endl;
    }

    int i = 0;
    string abecedario[26];
    for (char letra = 'A';letra <= 'Z';letra++,i++) {
        abecedario[i] = letra;
    }

    int n;
    cout << "Ingrese el numero de elementos de la matriz: "; 
    cin >> n;
    std::srand(std::time(0));
    int** matriz = new int*[n];
    for (int i = 0; i < n; ++i) {
        matriz[i] = new int[n];
    }

    for (int i = 0; i <n; ++i) {
        for (int j = 0; j < n; ++j) {
            matriz[i][j] = 0;
        }
    }

    // Llenar la matriz (diagonal = 0, resto aleatorio 0 o 1)
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            if (i == j) {
                matriz[i][j] = 0;  // Diagonal principal
            }
            else if (i < j) {  // Solo llenamos la mitad superior
                matriz[i][j] = rand() % 2;  // 0 o 1 aleatorio
            }
            else {
                matriz[i][j] = matriz[j][i];  // Hacemos simétrica la matriz
            }
        }
    }

    // Imprimir la matriz
    cout << "    ";
    for (int pos = 0; pos < n; pos++) {
        cout << abecedario[pos] << "    ";
    }

    cout << endl;
    for (int fil = 0;fil < n;fil++) {
        cout << abecedario[fil] << "   ";
        for (int col = 0;col < n;col++) {
            cout << matriz[fil][col] << "    ";
        }
        cout << endl;
    }
}