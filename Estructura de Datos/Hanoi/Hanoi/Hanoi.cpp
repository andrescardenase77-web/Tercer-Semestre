#include <iostream>
#include <stack>
#include <chrono>
using namespace std;
using namespace std::chrono;

void mover(stack <int>& A, stack <int>& C) {
    int aux = 0;
    aux = A.top();
    A.pop();
    C.push(aux);
}

void hanoi(int n, stack <int>& A, stack <int>& B, stack <int>& C) {
    if (n == 1) {
        mover(A, C);
    }
    else {
        hanoi(n - 1, A, C, B);
        mover(A, C);
        hanoi(n - 1, B, A, C);
    }
}

void imprimir(stack <int> A,string letra) {
    cout << "Imprimiendo la pila " << letra << ": ";
    while (!A.empty()) {
        cout << A.top() << " ";
        A.pop();
    }
    cout << endl;
}

int main()
{
    auto inicio = high_resolution_clock::now();
    stack <int> A;
    stack <int> B;
    stack <int> C;
    int n = 0;
    int num = 0;
    cout << "Ingresa el numero de discos que quieres: ";
    cin >> num;
    for (int i = num; i > 0;i--, n++)
        A.push(i);
    imprimir(A, "A");
    imprimir(C, "C");
    cout << "\nRealizando la transferencia de datos\n" << endl;
    hanoi(n, A, B, C);
    imprimir(A, "A");
    imprimir(C, "C");
    auto fin = high_resolution_clock::now();
    auto duracion = duration_cast<milliseconds>(fin - inicio);
    cout << "Tiempo de ejecucion: " << duracion.count() << " ms" << endl;
}
