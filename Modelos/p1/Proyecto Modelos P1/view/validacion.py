def validar(mensaje):
    while True: #es un ciclo infinito hasta que el dato ingresado sea entero
        entrada = input(mensaje)
        try:
            numero_entero = int(entrada)
            break
        except ValueError:
            print("Error, solo se permiten numeros enteros")
    return numero_entero