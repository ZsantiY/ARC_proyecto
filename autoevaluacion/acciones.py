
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

            if opcion.isdigit() and 1 <= int(opcion) <= len(programas):
                programa = programas[int(opcion) - 1]

                id_autoevaluacion = autoevaluacion.guardar(usuario[0], programa[0])

                if id_autoevaluacion:
                    print("\nAutoevaluación creada correctamente.")
                    self.gestionar_condiciones(
                        autoevaluacion,
                        id_autoevaluacion,
                        usuario,
                        programa[2]
                    )
                else:
                    print("\nNo se pudo crear la autoevaluación.")
            else:
                print("\nOpción incorrecta.")
        else:
            print("\nNo hay programas disponibles en tu regional.")

    def asignar_evaluadores_existente(self, usuario):
        autoevaluacion = modelo.Autoevaluacion()

        print("\n------- AUTOEVALUACIONES DISPONIBLES -------")

        autoevaluaciones = autoevaluacion.listar_autoevaluaciones(usuario[10])

        if autoevaluaciones:
            for i, auto in enumerate(autoevaluaciones, 1):
                print(f"{i}. {auto[2]} - Código: {auto[1]} - Registro: {auto[3]}")

            print("0. Regresar")

            opcion = input("\nSelecciona una autoevaluación: ")

            if opcion == "0":
                return

            if opcion.isdigit() and 1 <= int(opcion) <= len(autoevaluaciones):
                auto = autoevaluaciones[int(opcion) - 1]

                id_autoevaluacion = auto[0]
                codigo_programa = auto[1]

                self.asignar_por_evidencia(
                    autoevaluacion,
                    id_autoevaluacion,
                    codigo_programa,
                    usuario
                )
            else:
                print("\nOpción incorrecta.")
        else:
            print("\nNo hay autoevaluaciones disponibles.")

    def gestionar_condiciones(self, autoevaluacion, id_autoevaluacion, usuario, codigo_programa):
        condiciones = autoevaluacion.listar_condiciones()

        while True:
            print("\n------- CONDICIONES -------")

            for i, condicion in enumerate(condiciones, 1):
                print(f"{i}. {condicion[1]}")

            print("0. Terminar")

            opcion = input("\nSelecciona una condición: ")

            if opcion == "0":
                break

            if opcion.isdigit() and 1 <= int(opcion) <= len(condiciones):
                condicion = condiciones[int(opcion) - 1]

                evidencias.Acciones().subir(
                    id_autoevaluacion,
                    condicion,
                    usuario
                )
            else:
                print("\nOpción incorrecta.")

        print("\nContinuando con la asignación de evaluadores...")

        self.asignar_por_evidencia(
            autoevaluacion,
            id_autoevaluacion,
            codigo_programa,
            usuario
        )

    def asignar_por_evidencia(self, autoevaluacion, id_autoevaluacion, codigo_programa, usuario):
        condiciones = autoevaluacion.listar_condiciones()

        programa = autoevaluacion.obtener_programa(id_autoevaluacion)

        if not programa:
            print("\nNo se encontró el programa de esta autoevaluación.")
            return

        id_programa = programa[0]

        while True:
            print("\n------- CONDICIONES -------")

            for i, condicion in enumerate(condiciones, 1):
                print(f"{i}. {condicion[1]}")

            print("0. Terminar")

            opcion = input("\nElige la condición: ")

            if opcion == "0":
                break

            if opcion.isdigit() and 1 <= int(opcion) <= len(condiciones):
                condicion = condiciones[int(opcion) - 1]

                evidencias_condicion = autoevaluacion.listar_evidencias_condicion(
                    condicion[0]
                )

                if evidencias_condicion:
                    print(f"\n------- EVIDENCIAS: {condicion[1]} -------")

                    for i, evidencia in enumerate(evidencias_condicion, 1):
                        print(f"\n{i}. {evidencia[1]}")

                        documentos = autoevaluacion.listar_evidencia_documental(
                            id_programa,
                            condicion[0],
                            evidencia[0]
                            )

                        print("\n------- EVIDENCIAS DOCUMENTALES -------")

                        if documentos:
                            for documento in documentos:
                                print(f"- {documento[1]}")
                        else:
                            print("No hay archivos subidos para esta evidencia.")

                        asignados = autoevaluacion.listar_asignados(
                            id_autoevaluacion,
                            condicion[0]
                        )

                        if asignados:
                            print("\n------- EVALUADORES ASIGNADOS A LA CONDICIÓN -------")

                            for asignado in asignados:
                                print(f"- {asignado[1]} {asignado[2]}")

                        codigo_evidencia = evidencia[1].split(" ")[0]

                        roles = autoevaluacion.listar_roles_evidencia(
                            codigo_programa,
                            codigo_evidencia
                        )

                        if roles:
                            while True:
                                print("\n------- ROLES PERMITIDOS -------")

                                for j, rol in enumerate(roles, 1):
                                    print(f"{j}. {rol[0]}")

                                print("0. Terminar asignación de esta evidencia")

                                opcion_rol = input("\nSelecciona un rol: ")

                                if opcion_rol == "0":
                                    break

                                if opcion_rol.isdigit() and 1 <= int(opcion_rol) <= len(roles):
                                    rol = roles[int(opcion_rol) - 1]

                                    usuarios = autoevaluacion.listar_usuarios_por_rol(
                                        rol[0],
                                        usuario[10]
                                    )

                                    asignados = autoevaluacion.listar_asignados(
                                        id_autoevaluacion,
                                        condicion[0]
                                    )

                                    disponibles = []

                                    for persona in usuarios:
                                        existe = False

                                        for asignado in asignados:
                                            if persona[0] == asignado[0]:
                                                existe = True

                                        if existe == False:
                                            disponibles.append(persona)

                                    if disponibles:
                                        print("\n------- USUARIOS DISPONIBLES -------")

                                        for j, persona in enumerate(disponibles, 1):
                                            print(f"{j}. {persona[1]} {persona[2]}")

                                        opcion_usuario = input("\nSelecciona un evaluador: ")

                                        if opcion_usuario.isdigit() and 1 <= int(opcion_usuario) <= len(disponibles):
                                            persona = disponibles[int(opcion_usuario) - 1]

                                            if len(asignados) < 4:
                                                resultado = autoevaluacion.asignar_evaluador(
                                                    id_autoevaluacion,
                                                    condicion[0],
                                                    persona[0]
                                                )

                                                if resultado:
                                                    print("\nEvaluador asignado correctamente.")
                                                else:
                                                    print("\nNo se pudo asignar el evaluador.")
                                            else:
                                                print("\nEsta condición ya tiene sus 4 evaluadores.")
                                        else:
                                            print("\nOpción incorrecta.")
                                    else:
                                        print("\nNo hay usuarios disponibles para este rol.")
                                else:
                                    print("\nOpción incorrecta.")
                        else:
                            print("\nNo hay roles permitidos para esta evidencia.")
                else:
                    print("\nNo hay evidencias registradas para esta condición.")
            else:
                print("\nOpción incorrecta.")

        print("\nProceso de asignación terminado.")
