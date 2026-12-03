import os
import autoevaluacion.autoevaluacion as modelo

class Acciones:

    def crear(self, usuario):
        autoevaluacion = modelo.Autoevaluacion()
        print("\n------- CREAR AUTOEVALUACIÓN -------")
        programas = autoevaluacion.listar_programas(usuario[10])

        if programas:
            print("\nEstos son los programas disponibles:")
            for programa in programas:
                print(f"{programa[0]}. {programa[1]} - Código: {programa[2]}")
            id_programa = input("\nSelecciona un programa: ")

            if any(str(p[0]) == id_programa for p in programas):
                programa = next(p for p in programas if str(p[0]) == id_programa)
                id_autoevaluacion = autoevaluacion.guardar(usuario[0], programa[0])
                print("\nAutoevaluación creada correctamente.")
                self.gestionar_condiciones(autoevaluacion, id_autoevaluacion, usuario)
            else:
                print("\nEl programa seleccionado no existe.")
        else:
            print("\nNo hay programas disponibles en tu regional.")

    def gestionar_condiciones(self, autoevaluacion, id_autoevaluacion, usuario):
        condiciones = autoevaluacion.listar_condiciones()

        while True:
            print("\n------- CONDICIONES -------")
            for condicion in condiciones:
                print(f"{condicion[0]}. {condicion[1]}")

            print("0. Terminar")
            id_condicion = input("\nSelecciona una condición: ")
            if id_condicion == "0":
                break
            if any(str(c[0]) == id_condicion for c in condiciones):
                condicion = next(c for c in condiciones if str(c[0]) == id_condicion)
                self.gestionar_evidencias(autoevaluacion, id_autoevaluacion, condicion, usuario)
            else:
                print("\nLa condición seleccionada no existe.")

        pendientes = autoevaluacion.condiciones_pendientes(id_autoevaluacion)

        if pendientes:
            print("\nFaltan evidencias en estas condiciones:")
            for condicion in pendientes:
                print(f"- {condicion[1]}")
            print("\nNo se pueden asignar evaluadores todavía.")
        else:
            print("\nTodas las condiciones tienen evidencias.")
            self.asignar_evaluadores(autoevaluacion, id_autoevaluacion, condiciones, usuario
            )

    def gestionar_evidencias(self, autoevaluacion, id_autoevaluacion, condicion, usuario):
        evidencias = autoevaluacion.listar_evidencias(condicion[0])

        print(f"\n------- EVIDENCIAS DE {condicion[1]} -------")
        if evidencias:
            for evidencia in evidencias:
                print(f"{evidencia[0]}. {evidencia[1]}")
            id_evidencia = input("\nSelecciona una evidencia: ")

            if any(str(e[0]) == id_evidencia for e in evidencias):
                evidencia = next(e for e in evidencias if str(e[0]) == id_evidencia)
                archivo = input("\nRuta del archivo documental: ").strip().strip('"').strip("'")

                if os.path.isfile(archivo):
                    resultado = autoevaluacion.guardar_evidencia(id_autoevaluacion, evidencia[0], condicion[0], usuario[0], archivo)

                    if resultado:
                        print("\nEvidencia documental agregada correctamente.")
                    else:
                        print("\nNo se pudo guardar la evidencia documental.")
                else:
                    print("\nEl archivo no existe. Verifica la ruta.")
            else:
                print("\nLa evidencia seleccionada no existe.")
        else:
            print("\nNo hay evidencias disponibles para esta condición.")

    def asignar_evaluadores(self, autoevaluacion, id_autoevaluacion, condiciones, usuario):
        evaluadores = autoevaluacion.listar_evaluadores(usuario[10])

        if evaluadores:
            for condicion in condiciones:
                asignados = autoevaluacion.listar_asignados(id_autoevaluacion,condicion[0])

                print(f"\n------- EVALUADORES: {condicion[1]} -------")
                for evaluador in asignados:
                    print(f"- {evaluador[1]} {evaluador[2]}")

                while len(asignados) < 4:
                    disponibles = []
                    for evaluador in evaluadores:
                        if evaluador[0] not in [a[0] for a in asignados]:
                            disponibles.append(evaluador)

                    if disponibles:
                        print("\nEvaluadores disponibles:")
                        for evaluador in disponibles:
                            print(f"{evaluador[0]}. {evaluador[1]} {evaluador[2]}")
                        id_evaluador = input("\nSelecciona un evaluador (0 para terminar): ")

                        if id_evaluador == "0":
                            break

                        if any(str(e[0]) == id_evaluador for e in disponibles):
                            evaluador = next(e for e in disponibles if str(e[0]) == id_evaluador)
                            resultado = autoevaluacion.asignar_evaluador(id_autoevaluacion, condicion[0], evaluador[0])

                            if resultado:
                                asignados.append(evaluador)
                                print("\nEvaluador asignado correctamente.")
                            else:
                                print("\nNo se pudo asignar el evaluador.")
                        else:
                            print("\nEl evaluador seleccionado no existe.")
                    else:
                        print("\nNo hay más evaluadores disponibles.")
                        break
                if len(asignados) == 4:
                    print("\nEsta condición ya tiene sus 4 evaluadores.")
            print("\nProceso de asignación terminado.")
        else:
            print("\nNo hay evaluadores disponibles en tu regional.")