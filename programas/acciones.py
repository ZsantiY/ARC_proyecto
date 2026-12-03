import programas.registro_calificado as modelo
import datetime

class Acciones:

    def agregar(self, usuario):
        print("\n--- AGREGAR UN REGISTRO CALIFICADO ---")

        registro = modelo.RegistroCalificado(usuario[0], None, None, usuario[11], None, None)
        programas = registro.listar_programas()

        if programas:
            print("\nProgramas disponibles:")

            for programa in programas:
                print(f"{programa[0]}. {programa[1]}")

            id_programa = input("\nSelecciona el programa: ")

            if any(str(p[0]) == id_programa for p in programas):
                codigo_registro = input("\n Codigo de registro calificado: ")

                if codigo_registro == "":
                    print("El número de registro no puede estar vacío")
                    return

                fecha_inicio = input("Fecha de inicio (DD/MM/AAAA): ")

                try:
                    fecha_inicio = datetime.datetime.strptime(fecha_inicio, "%d/%m/%Y").date()
                    fecha_fin = fecha_inicio.replace(year=fecha_inicio.year + 7)
                    fecha_renovacion = fecha_inicio.replace(year=fecha_inicio.year - 1)
                    fecha_1erAutoEva = fecha_inicio.replace(year=fecha_inicio.year + 2)
                    fecha_2doAutoEva = fecha_inicio.replace(year=fecha_inicio.year + 5)

                    registro = modelo.RegistroCalificado(
                        usuario[0], int(id_programa), codigo_registro,
                        usuario[11], fecha_inicio, fecha_fin, fecha_renovacion, fecha_1erAutoEva, fecha_2doAutoEva
                    )

                    resultado = registro.guardar()

                    if resultado[0] >= 1:
                        print("\nRegistro calificado agregado correctamente")
                    else:
                        print("\nNo se pudo agregar el registro calificado")

                except ValueError:
                    print("\nLa fecha ingresada no es válida")
            else:
                print("\nEl programa seleccionado no existe")
        else:
            print("\nNo tienes programas de formación registrados")

    def consultar(self, usuario):
        print("\n--- CONSULTAR UN REGISTRO CALIFICADO ---")

        registro = modelo.RegistroCalificado(usuario[0], None, None, usuario[11], None, None, None, None, None)
        registros = registro.consultar()

        if registros:
            for r in registros:
                print(f"\n{r[0]}. {r[1]}")
                print(f"Número de registro: {r[2]}")
                print(f"Fecha de inicio: {r[3]}")
                print(f"Fecha de finalización: {r[4]}")
                print(f"Fecha de renovación: {r[5]}")
                print(f"Fecha de primera autoevaluación: {r[6]}")
                print(f"Fecha de segunda autoevaluación: {r[7]}")
                print("\n----------------------------------------")
        else:
            print("\nTodavía no tienes registros calificados")
    
    def ver_programas(self, usuario):
        print("\n--- PROGRAMAS DE FORMACIÓN ---")

        registro = modelo.Programas()
        programas = registro.listar()

        if programas:
            for p in programas:
                print(f"\nCódigo: {p[1]}")
                print(f"Nombre del programa: {p[2]}")
        else:
            print("\nNo hay programas registrados")
