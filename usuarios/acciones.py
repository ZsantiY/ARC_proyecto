import usuarios.usuario as modelo
import programas.acciones
import programas.programas
import evidencias.acciones


class Acciones:

    def registro(self):
        print("\nBIENVENIDO!! Vamos a registrarte en el sistema ARC 🛍️...")

        nombre = input("¿Cuál es tu nombre?: ")
        apellido = input("¿Cuál es tu apellido?: ")
        email = input("Digita tu email: ")
        password = input("Digita tu contraseña: ")
        numero_identificacion = input("Digita tu número de identificación: ")

        usuario = modelo.Usuario(nombre, apellido, email, password,None, None, numero_identificacion, None)

        # Consultar regionales
        regionales = usuario.consultar_regionales()
        if regionales:
            print("\nEstas son las regionales disponibles:")

            for regional in regionales:
                print(f"{regional[0]}. {regional[1]}")

            id_regional = input("\nSelecciona la regional: ")

            if any(str(r[0]) == id_regional for r in regionales):
                usuario.id_regional = int(id_regional)

                # Consultar centros de la regional
                centros = usuario.consultar_centros()
                if centros:
                    print("\nEstos son los centros disponibles:")

                    for centro in centros:
                        print(f"{centro[0]}. {centro[1]}")

                    id_centro = input("\nSelecciona el centro: ")

                    if any(str(c[0]) == id_centro for c in centros):
                        usuario.id_centro = int(id_centro)

                        # Consultar roles
                        roles = usuario.consultar_roles()
                        if roles:
                            print("\nEstos son los roles disponibles:")

                            for rol in roles:
                                print(f"{rol[0]}. {rol[1]}")

                            id_rol = input("\nSelecciona el rol: ")

                            if any(str(r[0]) == id_rol for r in roles):
                                usuario.rol = int(id_rol)

                                # Registrar usuario
                                registro = usuario.registrar()
                                if registro[0] >= 1:
                                    print(f"\nPerfecto {registro[1].nombre}, te has registrado correctamente.")
                                else:
                                    print("\nNo te has podido registrar correctamente.")
                            else:
                                print("\nEl rol seleccionado no existe.")
                        else:
                            print("\nNo existen roles registrados.")
                    else:
                        print("\nEl centro seleccionado no existe.")
                else:
                    print("\nNo existen centros registrados en esta regional.")
            else:
                print("\nLa regional seleccionada no existe.")
        else:
            print("\nNo existen regionales registradas.")

    def login(self):
        print("\nVale!! Identificate en el sistema")
        try:
            email = input("Digita tu email: ")
            password = input("Digita tu contraseña: ")
            usuario = modelo.Usuario('', '', email, password, None, None, None, None)
            login = usuario.identificar()
            if login:
                print(f"Bienvenid@ {login[1]}, has ingresado correctamente en el sistema el {login[7]}")
                self.proximasAcciones(login)
            else:
                print("\nLogin incorrecto! Intentalo mas tarde :)")
        except Exception as e:
            print("\nError al iniciar sesión: ", str(e))

    def proximasAcciones(self, usuario):
        
        if usuario[8] == 20:
            print("""
            Acciones de Administrador:, elige una opcion
            1 - Anadir programa de formacion
            2 - Ver programas de formacion 
            3 - Salir
            """)
            
            hazEl = programas.acciones.Acciones()
            hasel = programas.programas.Programas()
            haEl = evidencias.acciones.Acciones()

            accion = input("Que deseas realizar: ")
            if accion == "1":
                print("---------Anadiendo programa---------")
                hazEl.agregar(usuario)
                self.proximasAcciones(usuario)
            elif accion == "2":
                print("---------Visualizando programas de formacion---------")
                hazEl.consultar(usuario)
                self.proximasAcciones(usuario)
            elif accion == "3":
                print("---------Saliendo---------")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)


        elif usuario[8] == 7:
            print("""
            Acciones de Aseguramiento:, elige una opcion
            1 - Agregar un registro calificado 
            2 - Consultar un registro calificado
            3 - Asignar evaluador a RC
            4 - Ver programas de formacion 
            5 - Crear autoevaluacion 
            6 - Subir evidencias
            7 - Eliminar programa
            8 - Salir
            """)
            
            hazEl = programas.acciones.Acciones()
            hasel = programas.programas.Programas()
            haEl = evidencias.acciones.Acciones()

            accion = input("Que deseas realizar: ")
            if accion == "1":
                print("Creando registro...")
                hazEl.agregar(usuario)
                self.proximasAcciones(usuario)
            elif accion == "2":
                print("Visualizando registros calificados...")
                hazEl.consultar(usuario)
                self.proximasAcciones(usuario)
            elif accion == "3":
                print("Viendo usuarios...")
                self.proximasAcciones(usuario)
            elif accion == "4":
                print("Ver programas...")
                hasel.ver_programas(usuario)
                self.proximasAcciones(usuario)
            elif accion == "5":
                print("Proceso de creacion autoevaluacon en proceso...")
                self.proximasAcciones(usuario)
            elif accion == "6":
                print("Subiendo evidencias...")
                haEl.subir(usuario)
            elif accion == "7":
                print("Eliminando programa...")
                hasel.borrar()
                self.proximasAcciones(usuario)
            elif accion == "8":
                print(f"Ok {usuario[1]}, hasta pronto...")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)

        elif usuario[8] == 3:
            print("""
            Acciones de Evaluador:
            - Visualizar evidencias calificadas
            - Realizar evaluaciones
            - Salir
            """)

            accion = input("Que deseas realizar: ")
            if accion == "consultar":
                print("Consultando programas...")
                self.proximasAcciones(usuario)
            elif accion == "evaluar":
                print("Realizando evaluación...")
                self.proximasAcciones(usuario)
            elif accion == "salir":
                print(f"Ok {usuario[1]}, hasta pronto...")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)
        else:
            print("No tienes un rol asignado.")

    def cancelar(self):
        print("Cancelando el proceso...Gracias!!!")
        exit()