import os
import autoevaluacion.autoevaluacion as modelo


class Acciones:

    def crear(self, usuario):
        autoevaluacion = modelo.Autoevaluacion()

        print("\n------- CREAR AUTOEVALUACIÓN -------")
        programas = autoevaluacion.listar_programas(usuario[10])
        if not programas:
            print("No hay programas disponibles en tu regional.")
            return

        for i, programa in enumerate(programas, 1):
            print(f"{i}. {programa[1]} - Código: {programa[2]}")
        opcion = input("\nSelecciona un programa: ")

        if not opcion.isdigit() or int(opcion) < 1 or int(opcion) > len(programas):
            print("Opción incorrecta.")
            return
        programa = programas[int(opcion) - 1]
        id_autoevaluacion = autoevaluacion.guardar(usuario[0], programa[0])

        print("\nAutoevaluación creada correctamente.")
        self.gestionar_condiciones(autoevaluacion, id_autoevaluacion, usuario)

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
            if not opcion.isdigit() or int(opcion) < 1 or int(opcion) > len(condiciones):
                print("Opción incorrecta.")
                continue

            condicion = condiciones[int(opcion) - 1]
            self.gestionar_evidencias(
                autoevaluacion,
                id_autoevaluacion,
                condicion,
                usuario
            )

        pendientes = autoevaluacion.condiciones_pendientes(id_autoevaluacion)

        if pendientes:
            print("\nFaltan evidencias en estas condiciones:")

            for condicion in pendientes:
                print(f"- {condicion[1]}")

            print("\nNo se pueden asignar evaluadores todavía.")
            return

        print("\nTodas las condiciones tienen evidencias.")

        self.asignar_evaluadores(
            autoevaluacion,
            id_autoevaluacion,
            condiciones,
            usuario
        )

    def gestionar_evidencias(self, autoevaluacion, id_autoevaluacion, condicion, usuario):
        evidencias = autoevaluacion.listar_evidencias(condicion[0])

        print(f"\n------- {condicion[1]} -------")

        if not evidencias:
            print("No hay evidencias disponibles.")
            return

        for i, evidencia in enumerate(evidencias, 1):
            print(f"{i}. {evidencia[1]}")

        opcion = input("\nSelecciona una evidencia: ")

        if not opcion.isdigit() or int(opcion) < 1 or int(opcion) > len(evidencias):
            print("Opción incorrecta.")
            return

        evidencia = evidencias[int(opcion) - 1]

        archivo = input("\nRuta del archivo documental: ").strip().strip('"')

        if not os.path.isfile(archivo):
            print("El archivo no existe.")
            return

        autoevaluacion.guardar_evidencia(
            id_autoevaluacion,
            evidencia[0],
            condicion[0],
            usuario[0],
            archivo
        )

        print("\nEvidencia documental agregada correctamente.")

    def asignar_evaluadores(self, autoevaluacion, id_autoevaluacion, condiciones, usuario):
        evaluadores = autoevaluacion.listar_evaluadores(usuario[10])

        if not evaluadores:
            print("No hay evaluadores disponibles en tu regional.")
            return

        for condicion in condiciones:
            asignados = autoevaluacion.listar_asignados(
                id_autoevaluacion,
                condicion[0]
            )

            print(f"\n------- EVALUADORES: {condicion[1]} -------")

            for evaluador in asignados:
                print(f"- {evaluador[1]} {evaluador[2]}")

            while len(asignados) < 4:
                disponibles = []

                for evaluador in evaluadores:
                    if evaluador[0] not in [a[0] for a in asignados]:
                        disponibles.append(evaluador)

                if not disponibles:
                    print("No hay más evaluadores disponibles.")
                    break

                print("\nEVALUADORES DISPONIBLES:")

                for i, evaluador in enumerate(disponibles, 1):
                    print(f"{i}. {evaluador[1]} {evaluador[2]}")

                print("0. Terminar asignación")

                opcion = input("Selecciona un evaluador: ")

                if opcion == "0":
                    break

                if not opcion.isdigit() or int(opcion) < 1 or int(opcion) > len(disponibles):
                    print("Opción incorrecta.")
                    continue

                evaluador = disponibles[int(opcion) - 1]

                autoevaluacion.asignar_evaluador(
                    id_autoevaluacion,
                    condicion[0],
                    evaluador[0]
                )
                asignados.append(evaluador)

                print("Evaluador asignado correctamente.")
            if len(asignados) == 4:
                print("Esta condición ya tiene sus 4 evaluadores.")

        print("\nProceso de asignación terminado.")