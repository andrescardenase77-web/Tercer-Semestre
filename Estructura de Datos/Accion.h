#pragma once
#include <iostream>
#include <string>
#include <stdLib.h>
#include<conio.h>
#include <random>
#include "Ordenamiento.h"

using namespace std;

class Accion {
public:

    Accion() {

    }

    void imprimir(int arreglo[], int dim) {
        for (int pos = 0; pos < dim; ++pos) {
            cout << arreglo[pos] << " ";
        }
        cout << "\n";
    }

	void menu() {

        int seleccion = 0;
        int tecla;
        int num2;
        string menu[] = { "Ingresar dimension","Ordenar","Mostrar" };
        int dim = 0;
        int* arreglo = nullptr;
        int inicio=0;
        int fin,grupo;
      
        int seleccion2 = 0;
        int tecla2;
        string menu2[] = { "Burbuja","ShellSort","Radix"};
        Ordenamiento ordenamiento;

        do {

            system("cls");
            for (int i = 0; i < 3; ++i) {
                cout << (seleccion == i ? ">" : "") << menu[i] << endl;;
            }

            tecla = _getch();

            if (tecla == 80 && seleccion < 2)seleccion++;
            if (tecla == 72 && seleccion > 0)seleccion--;
            if (tecla == 13) {
                system("cls");

                switch (seleccion) {
                case 0:
                    cout << "Ingresar dimension del arreglo: ";
                    cin >> dim;

                    if (dim <= 0) {
                        cout << "La dimension debe ser mayor que cero.\n";
                        system("pause");
                        break;
                    }
                    delete[] arreglo;

                    arreglo = new int[dim];


                    {
                        random_device rd;
                        mt19937 gen(rd());
                        uniform_int_distribution<> distrib(1, 1000);

                        for (int i = 0; i < dim; ++i) {
                            arreglo[i] = distrib(gen);
                        }

                    }

                    cout << "Arreglo generado:\n";
                    imprimir(arreglo, dim);
                    system("pause");
                    cout << "Ingrese numero de grupos" << endl;
                    cin >> num2;
                    break;

                case 1:
                    inicio = 0;
                    seleccion2 = 0;
                    cout << "Que grupo desea ordenar" << endl;
                    cin >> grupo;
                    for (int i = 1; i < grupo; i++) {
                        inicio += num2;
                    }
                    fin = inicio + (num2-1);

                    do {
                        
                        system("cls");
                        for (int i = 0; i < 3; ++i) {
                            cout << (seleccion2 == i ? ">" : "") << menu2[i] << endl;;
                        }

                        tecla2 = _getch();

                        if (tecla2 == 80 && seleccion2 < 2)seleccion2++;
                        if (tecla2 == 72 && seleccion2 > 0)seleccion2--;
                        if (tecla2== 13) {
                            system("cls");

                            switch (seleccion2) {
                            case 0:
                                ordenamiento.burbuja(arreglo,inicio,fin);
                                seleccion2 = 4;
                                break;

                            case 1:
                                ordenamiento.shellsort(arreglo,inicio,fin);
                                seleccion2 = 4;

                                break;
                            case 2:
                                ordenamiento.radix(arreglo, inicio,fin);
                                seleccion2 = 4;
                                
                                break;
                            }

                        }
                    } while (seleccion2 < 3);

                    break;
                case 2:
                    imprimir(arreglo, dim);
                    tecla = _getch();
                    break;
                }

            }
        } while (seleccion < 4);
    }

	
};