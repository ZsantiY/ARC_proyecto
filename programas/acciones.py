import programas.registro_calificado as modelo
import datetime
import calendar

def fecha_sumar_meses(fecha,meses):
    mes = fecha.month + meses
    año = fecha.year + (mes - 1) // 12
    mes = (mes - 1) % 12 + 1

    dia = min(fecha.day, calendar.monthrange(año, mes)[1])
    return fecha.replace(year=año, month=mes, day=dia)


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
                    fecha_fin = fecha_sumar_meses(fecha_inicio, 84)
                    fecha_renovacion = fecha_inicio - datetime.timedelta(day=367)
                    fecha_1erAutoEva = fecha_sumar_meses(fecha_inicio, 30)
                    fecha_2doAutoEva = fecha_sumar_meses(fecha_inicio, 60)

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
            print("\nREGISTROS CALIFICADOS DISPONIBLES:")

            contador = 1
            for r in registros:
                print(f"\n{contador}. {r[1]}")
                print(f"   Codigo del programa: {r[2]}")
                contador += 1
            opcion = input("\nSelecciona el registro que deseas consultar: ")

            try:
                opcion = int(opcion)

                if opcion >= 1 and opcion <= len(registros):
                    r = registros[opcion - 1]

                    print("\n--- INFORMACION DEL REGISTRO CALIFICADO ---")
                    print(f"\nPROGRAMA: {r[1]}")
                    print(f"CODIGO DEL PROGRAMA: {r[2]}")
                    print(f"CODIGO DEL RC: {r[3]}")

                    print(f"\nFecha de inicio: {r[4]}")
                    print(f"Fecha de finalizacion: {r[5]}")
                    print(f"Fecha de renovacion: {r[6]}")
                    print(f"Fecha de primera autoevaluacion: {r[7]}")
                    print(f"Fecha de segunda autoevaluacion: {r[8]}")
                    print("\n----------------------------------------")
                else:
                    print("\nOpcion no valida")
            except ValueError:
                print("\nDebes digitar un numero")
        else:
            print("\nTodavia no tienes registros calificados")

    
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
