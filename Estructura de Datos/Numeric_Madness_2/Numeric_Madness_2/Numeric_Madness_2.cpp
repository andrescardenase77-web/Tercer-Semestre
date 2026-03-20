#include <iostream>
#include <cstdlib>
#include <ctime>
#include <vector>
#include <conio.h>
#include "Jugador.h"
#include "Ciudad.h"

using namespace std;

vector<Ciudad> iniciar() {
	Ciudad	c1 = Ciudad("Manta", { 400, 200 }, { "Santo_Domingo", "Portoviejo" });
	Ciudad	c2 = Ciudad("Portoviejo", { 200, 100, 200 }, { "Manta", "Santo_Domingo", "Guayaquil" });
	Ciudad	c3 = Ciudad("Guayaquil", { 200, 100, 200, 300, 200 }, { "Portoviejo", "Santo_Domingo", "Ambato", "Riobamba", "Cuenca"});
	Ciudad	c4 = Ciudad("Santo_Domingo", { 400, 100, 100, 200, 300 }, { "Manta", "Portoviejo", "Guayaquil", "Ambato", "Quito"});
	Ciudad	c5 = Ciudad("Cuenca", { 200, 100 }, { "Guayaquil", "Riobamba" });
	Ciudad	c6 = Ciudad("Riobamba", { 100, 300, 100 }, { "Ambato", "Guayaquil", "Cuenca" });
	Ciudad	c7 = Ciudad("Ambato", { 150, 200, 200, 100 }, { "Quito", "Santo_Domingo", "Guayaquil", "Riobamba"});
	Ciudad	c8 = Ciudad("Quito", { 300, 150 }, { "Santo_Domingo", "Ambato" });

	return { c1, c2, c3, c4, c5, c6, c7, c8 };
}

Ciudad moverseEnElMapa(string nombre, vector<Ciudad> ciudades) {
	
	for (Ciudad ciudad : ciudades) {
		if (nombre == ciudad.nombre)
			return ciudad;
	}
	cout << "No se encontro la ciudad"<<endl;
}

vector<int> crearBaraja(int cantidad, int min, int max) {
	vector<int> resultado;
	while (resultado.size() < cantidad) {
		int num = rand() % (max - min + 1) + min;
		bool repetido = false;

		for (int i = 0; i < resultado.size(); i++) {
			if (resultado[i] == num) {
				repetido = true;
				break;
			}
		}

		if (!repetido) {
			resultado.push_back(num);
		}
	}
	return resultado;
}

int seleccionaOpcion(vector<int> cartas, string nombre, string mensaje) {
	int seleccion = 0;
	int tecla;
	do {
		system("cls");
		cout << "Jugador: " << nombre << endl;
		cout<< mensaje << endl;
		cout << "Selecciona tu carta: "<<endl;
		for (int i = 0;i < cartas.size();++i) {
			cout << (seleccion == i ? ">" : "") << cartas[i] << endl;
		}

		tecla = _getch();

		if (tecla == 80 && seleccion < cartas.size()-1)seleccion++;
		if (tecla == 72 && seleccion > 0)seleccion--;
		if (tecla == 13) {
			system("cls");
			switch (seleccion) {
			case 0:
				return 0;
			case 1:
				return 1;
			}
		}
	} while (seleccion < cartas.size());
}

vector <int> repartir(vector<int>& baraja) {
	int posiciones = baraja.size();
	int aux = rand() % (posiciones);
	int aux2 = rand() % (posiciones);
	while (aux2 == aux) {
		aux2 = rand() % (posiciones);
	}
	vector<int> resultado = { baraja[aux],baraja[aux2] };
	if (aux > aux2) {
		baraja.erase(baraja.begin() + aux);
		baraja.erase(baraja.begin() + aux2);
	}
	else {
		baraja.erase(baraja.begin() + aux2);
		baraja.erase(baraja.begin() + aux);
	}
	return resultado;
}

void minijuego(Jugador& j1, Jugador& j2, bool& turno){
	vector <int> baraja1 = crearBaraja(6, 1, 10);
	vector <int> baraja2 = crearBaraja(6, 1, 10);
	int poscarta1, poscarta2, puntos1 = 0, puntos2 = 0, ronda = 1;
	int tecla;
	srand(time(NULL));
	system("cls");
	cout << "********** INICIA EL MINIJUEGO **********" << endl;
	
	for(int i=0; i<6; i++){
		if (j1.cartas.empty()) {
			j1.cartas = repartir(baraja1);
			j2.cartas = repartir(baraja2);
			cout << "RONDA NUMERO: " << ronda << endl;
			cout << "El puntaje actual de "<< j1.nombre << " es: " << puntos1 << endl;
			cout << "El puntaje actual de " << j2.nombre << " es: " << puntos2 << endl;
			ronda++;
			cout << "Presiona enter para continuar";
			tecla = _getch();
		}
		if (turno) {
			poscarta1=seleccionaOpcion(j1.cartas,j1.nombre, "Esta ronda te afecta a ti");
			system("cls");

			poscarta2= seleccionaOpcion(j2.cartas, j2.nombre, "Esta ronda afecta al otro jugador");

			puntos1 += j1.cartas[poscarta1] - j2.cartas[poscarta2];
			j1.cartas.erase(j1.cartas.begin() + (poscarta1));
			j2.cartas.erase(j2.cartas.begin() + (poscarta2));

			system("cls");
		}
		else {
			poscarta2= seleccionaOpcion(j2.cartas, j2.nombre, "Esta ronda te afecta a ti");
			
			system("cls");

			poscarta1 = seleccionaOpcion(j1.cartas, j1.nombre, "Esta ronda afecta al otro jugador");
			
			puntos2 += j2.cartas[poscarta2] - j1.cartas[poscarta1];
			j2.cartas.erase(j2.cartas.begin() + (poscarta2));
			j1.cartas.erase(j1.cartas.begin() + (poscarta1));

			system("cls");
		}
		turno = !turno;
	}
	if (puntos1 > puntos2) {
		cout << "El jugador " << j1.nombre << " ha ganado" << endl;
		j1.dinero += 100;
	}
	else if (puntos2 > puntos1) {
		cout << "El jugador " << j2.nombre << " ha ganado" << endl;
		j2.dinero += 100;
	}
	else {
		cout << "Es un empate, ambos ganan la mitad de dinero jajjaa mancos"<< endl;
		j1.dinero += 50;
		j2.dinero += 50;
	}
	cout << "El puntaje de " << j1.nombre << " fue: " << puntos1 << " puntos" << endl;
	cout << "El puntaje de " << j2.nombre << " fue: " << puntos2 << " puntos\n" << endl;
	cout << "El jugador " << j1.nombre << " tiene: " << j1.dinero << " dolares" << endl;
	cout << "El jugador " << j2.nombre << " tiene: " << j2.dinero << " dolares" << endl;
	cout << "Pulsa enter para continuar" << endl;
	tecla = _getch();
	turno = !turno;
}

int main()
{
	vector<Ciudad> ciudades = iniciar();
	string inicio = "Manta";
	string destino = "Riobamba";
	string nombre;

	cout << "Bienvenido a Numeric Madness 2!!" << endl;
	cout << "Jugador 1 ingresa tu nombre: "; cin >> nombre;
	Jugador j1 = Jugador(nombre, 100, moverseEnElMapa(inicio, ciudades));
	cout << "Jugador 2 ingresa tu nombre: "; cin >> nombre;
	Jugador j2 = Jugador(nombre, 100, moverseEnElMapa(inicio, ciudades));
	bool turno = true;

	while (j1.ciudadActual.nombre != destino && j2.ciudadActual.nombre != destino) {
		minijuego(j1, j2, turno);
		//mapa
		j1.ciudadActual = moverseEnElMapa(j1.seleccionarDestino(destino), ciudades);
		system("cls");
		//mapa
		j2.ciudadActual = moverseEnElMapa(j2.seleccionarDestino(destino), ciudades);
	}

	if (j1.ciudadActual.nombre == destino && j2.ciudadActual.nombre == destino) {
		if (j1.dinero > j2.dinero) {
			cout << "Felicitaciones " << j1.nombre << ", ganaste con mas dinero que "<<j2.nombre<<". El recorrido que realizaste fue : " << endl;
			cout << inicio << endl;
			for (string ciudad : j1.recorrido)
				cout << ciudad << endl;
		}
		else {
			cout << "Felicitaciones " << j2.nombre << ", ganaste con mas dinero que " << j1.nombre << ". El recorrido que realizaste fue : " << endl;
			cout << inicio << endl;
			for (string ciudad : j2.recorrido)
				cout << ciudad << endl;
		}

	}

	else if (j1.ciudadActual.nombre == destino) {
		cout << "Felicitaciones " << j1.nombre << ", ganaste! El recorrido que realizaste fue: " << endl;
		cout << inicio << endl;
		for (string ciudad : j1.recorrido)
			cout << ciudad << endl;
	}
	else {
		cout << "Felicitaciones " << j2.nombre << ", ganaste! El recorrido que realizaste fue: " << endl;
		cout << inicio << endl;
		for (string ciudad : j2.recorrido)
			cout << ciudad << endl;
	}
}




