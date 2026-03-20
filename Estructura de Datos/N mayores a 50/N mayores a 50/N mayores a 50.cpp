#include <iostream>
#include <chrono>

using namespace std;

using namespace std::chrono;

int main()
{
    int* numeros;
    int n=0;
    int contMayores=0;
    cout << "Ingresa n: ";
    cin >> n;
    numeros = new int[n];
    for (int i = 0;i < n;i++) {
        numeros[i] = i*20;
    } 

    auto inicio = high_resolution_clock::now();

    for (int i = 0;i < n;i++) {
        cout << numeros[i]<<" ";
        if (numeros[i] > 50)   contMayores++;
    }
    cout << "\nEl total de numeros mayores a 50 es: " << contMayores;
    auto fin = high_resolution_clock::now();
    auto duracion = duration_cast<milliseconds>(fin - inicio);
    cout << "\nTiempo de ejecucion: " << duracion.count() << " ms" << endl;
}
