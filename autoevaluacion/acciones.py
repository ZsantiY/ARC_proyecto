import autoevaluacion.autoevaluacion as modelo
import evidencias_documentales.acciones as evidencias


class Acciones:

    def crear(self, usuario):
        autoevaluacion = modelo.Autoevaluacion()
        print("\n------- CREAR AUTOEVALUACIÓN -------")
        programas = autoevaluacion.listar_programas(usuario[10])

        if programas:
            print("\nProgramas disponibles:")

            for i, programa in enumerate(programas, 1):
                print(f"{i}. {programa[1]} - Código: {programa[2]}")
            opcion = input("\nSelecciona un programa: ")

            if opcion.isdigit() and int(opcion) >= 1 and int(opcion) <= len(programas):
                programa = programas[int(opcion) - 1]
                id_autoevaluacion = autoevaluacion.guardar(usuario[0], programa[0])

                if id_autoevaluacion:
                    print("\nAutoevaluación creada correctamente.")
                    self.gestionar_condiciones(autoevaluacion, id_autoevaluacion, usuario)
                else:
                    print("\nNo se pudo crear la autoevaluación.")
            else:
                print("\nOpción incorrecta.")
        else:
            print("\nNo hay programas disponibles en tu regional.")

    def gestionar_condiciones(self, autoevaluacion, id_autoevaluacion, usuario):
        condiciones = autoevaluacion.listar_condiciones()

        while True:
            print("\n------- CONDICIONES -------")

            for i, condicion in enumerate(condiciones, 1):
                print(f"{i}. {condicion[1]}")
            print("0. Terminar")

            opcion = input("\nSelecciona una condición: ")
            if opcion == "0":
                break

            if opcion.isdigit() and int(opcion) >= 1 and int(opcion) <= len(condiciones):
                condicion = condiciones[int(opcion) - 1]
                evidencias.Acciones().subir(id_autoevaluacion, condicion, usuario)
            else:
                print("\nOpción incorrecta.")

        pendientes = autoevaluacion.condiciones_pendientes(id_autoevaluacion)
        if pendientes:
            print("\nFaltan evidencias en estas condiciones:")

            for condicion in pendientes:
                print(f"- {condicion[1]}")
            print("\nNo se pueden asignar evaluadores todavía.")
            return
        print("\nTodas las condiciones tienen evidencias.")

        self.asignar_evaluadores(autoevaluacion, id_autoevaluacion, condiciones,usuario)

    def asignar_evaluadores(self, autoevaluacion, id_autoevaluacion, condiciones, usuario):
        evaluadores = autoevaluacion.listar_evaluadores(usuario[10])
        if not evaluadores:
            print("\nNo hay evaluadores disponibles en tu regional.")
            return

        for condicion in condiciones:
            asignados = autoevaluacion.listar_asignados(id_autoevaluacion, condicion[0])

            print(f"\n------- EVALUADORES: {condicion[1]} -------")

            for evaluador in asignados:
                print(f"- {evaluador[1]} {evaluador[2]}")

            while len(asignados) < 4:
                disponibles = []

                for evaluador in evaluadores:
                    existe = False

                    for asignado in asignados:
                        if evaluador[0] == asignado[0]:
                            existe = True
                    if existe == False:
                        disponibles.append(evaluador)

                if not disponibles:
                    print("\nNo hay más evaluadores disponibles.")
                    break

                print("\nEVALUADORES DISPONIBLES:")

                for i, evaluador in enumerate(disponibles, 1):
                    print(f"{i}. {evaluador[1]} {evaluador[2]}")
                print("0. Terminar asignación")

                opcion = input("\nSelecciona un evaluador: ")
                if opcion == "0":
                    break
                if opcion.isdigit() and int(opcion) >= 1 and int(opcion) <= len(disponibles):
                    evaluador = disponibles[int(opcion) - 1]
                    resultado = autoevaluacion.asignar_evaluador(id_autoevaluacion, condicion[0], evaluador[0])

                    if resultado:
                        asignados.append(evaluador)
                        print("\nEvaluador asignado correctamente.")
                    else:
                        print("\nNo se pudo asignar el evaluador.")
                else:
                    print("\nOpción incorrecta.")

            if len(asignados) == 4:
                print("\nEsta condición ya tiene sus 4 evaluadores.")
        print("\nProceso de asignación terminado.")