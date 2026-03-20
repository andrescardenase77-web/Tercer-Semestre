#include <iostream>
#include <string>
#include "Producto.h"
#include "ProcesoLista.h"
#define dim 4
using namespace std;
int main()
{
    ProcesoLista <Producto> lista;
    int seleccion = 0;
    int seleccionOrdenar = 0;
    int tecla;
    float costo;
    float precio;
    string nombre;
    string estado; //nuevo o usado
    string menu[] = { "Ingresar Producto", "Listar Productos", "Ordenar Productos", "Salir" };
    string menuOrdenar[] = { "Nombre", "Costo", "Precio", "Estado" };
    do {
        system("cls");
        for (int pos = 0; pos < dim; ++pos) {
            cout << (seleccion == pos ? " > " : "") << menu[pos] << endl;

        }

        tecla = _getch();

        if (tecla == 80 && seleccion < dim - 1) seleccion++;
        if (tecla == 72 && seleccion > 0) seleccion--;
        if (tecla == 13) {
            system("cls");
            switch (seleccion)
            {
            case 0:
                cout << "Ingresa el nombre del producto: ";     cin >> nombre;
                cout << "Ingresa el costo del producto: ";     cin >> costo;
                cout << "Ingresa el estado del producto: ";     cin >> estado;
                lista.agregarEelemento(Producto(costo, nombre, estado));
                break;
            case 1:
                lista.mostrarLista();
                cout << "Pulsa una tecla para regresar al menu";
                tecla = _getch();
                break;
            case 2:
                seleccionOrdenar = 0;
                do {
                    system("cls");
                    for (int posq = 0; posq < dim; ++posq) {
                        cout << (seleccionOrdenar == posq ? " > " : "") << menuOrdenar[posq] << endl;

                    }

                    tecla = _getch();

                    if (tecla == 80 && seleccionOrdenar < dim - 1) seleccionOrdenar++;
                    if (tecla == 72 && seleccionOrdenar > 0) seleccionOrdenar--;
                    if (tecla == 13) {
                        system("cls");
                        switch (seleccionOrdenar)
                        {
                        case 0:
                            seleccionOrdenar = -1;
                            lista.ordenar();
                            break;
                        case 1:
                            seleccionOrdenar = -1;
                            lista.ordenarPor([](Producto& a, Producto& b) {
                                return a.getCosto() < b.getCosto();
                                });
                            break;
                        
                        case 2:
                            seleccionOrdenar = -1;
                            lista.ordenarPor([](Producto& a, Producto& b) {
                                return a.getPrecio() < b.getPrecio();
                                });
                            break;
                        case 3:
                            seleccionOrdenar = -1;
                            lista.ordenarPor([](Producto& a, Producto& b) {
                                return a.getEstado() < b.getEstado();
                                });
                            break;
                        }
                    }
                } while (seleccionOrdenar != -1);
                break;
            case 3:
                seleccion = dim;
                break;
            }
        }
    } while (seleccion < dim);
}