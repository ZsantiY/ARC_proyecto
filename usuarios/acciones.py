import usuarios.usuario as modelo
import programas.acciones
import programas.programas
import autoevaluacion.acciones
import evaluacion.acciones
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
        print("\nVale!! Identificate en el sistema para seguir")
        try:
            email = input("Digita tu email: ")
            password = input("Digita tu contraseña: ")
            usuario = modelo.Usuario('', '', email, password, None, None, None, None)
            login = usuario.identificar()
            if login:
                print(f"\nBienvenid@ {login[1]}, has ingresado correctamente en el sistema el {login[7]}")
                self.proximasAcciones(login)
            else:
                print("\nLogin incorrecto! Intentalo mas tarde :)")
        except Exception as e:
            print("\nError al iniciar sesión: ", str(e))

    def proximasAcciones(self, usuario):
        
        if usuario[8] == 20:
            print("""
            Acciones de ACDG:, elige una opcion
            1 - Anadir programa de formacion
            2 - Ver programas de formacion 
            3 - Salir
            """)
            
            hazEl = programas.acciones.Acciones()
            hasel = programas.programas.Programas()

            accion = input("Que deseas realizar: ")
            if accion == "1":
                print("---------Anadiendo programa---------")
                hazEl.agregar(usuario)
                self.proximasAcciones(usuario)
            elif accion == "2":
                print("---------Visualizando programas de formacion---------")
                hasel.ver_programas(usuario)
                self.proximasAcciones(usuario)
            elif accion == "3":
                print("\n---------Saliendo---------")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)


        elif usuario[8] == 7:
            print("""
            Acciones de AC:, elige una opcion
            1 - Agregar un registro calificado 
            2 - Consultar un registro calificado
            3 - Crear autoevaluacion
            4 - Asignar evaluadores
            5 - Renovacion de registro calificado
            6 - Salir
            """)
            
            hazEl = programas.acciones.Acciones()
            hasel = programas.programas.Programas()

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
                print("Creando autoevaluación...")
                autoevaluacion.acciones.Acciones().crear(usuario)
                self.proximasAcciones(usuario)
            elif accion == "4":
                print("Asignando evaluadores...")
                autoevaluacion.acciones.Acciones().asignar_evaluadores_existente(usuario)
                self.proximasAcciones(usuario)
            elif accion == "5":
                print("Ver programas...")
                hasel.ver_programas(usuario)
                self.proximasAcciones(usuario)
            elif accion == "6":
                print("\n---------Saliendo---------")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)

        elif usuario[8] == 1 or usuario[8] == 2 or usuario[8] == 3 or usuario[8] == 4 or usuario[8] == 5 or usuario[8] == 6 or usuario[8] == 8 or usuario[8] == 9:
            print("""
            Acciones de Evaluador:
            1 - Ver autoevaluaciones pendientes
            2 - Salir
            """)

            accion = input("Que deseas realizar: ")
            if accion == "1":
                print("Consultando autoevaluaciones...")
                evaluacion.acciones.Acciones().autoevaluacion(usuario)
                self.proximasAcciones(usuario)
            elif accion == "2":
                print("\n---------Saliendo---------")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)
        else:
            print("No tienes un rol asignado.")

    def cancelar(self):
        print("Cancelando el proceso...Gracias!!!")
        exit()