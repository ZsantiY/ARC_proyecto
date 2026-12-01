import usuarios.usuario as modelo

class Acciones:
    def registro(self):
        print("\nBIEVENIDO!! Vamos a registrarte en el sistema ARC 🛍️...")

        nombre = input("¿Cual es tu nombre?: ")
        apellido = input("¿Cual es tu apellido?: ")
        email = input("Digita tu email: ")
        password = input("Digita tu contraseña: ")
        numero_identificacion = input("Digita tu numero de identificacion: ")
        usuario = modelo.Usuario(nombre, apellido, email, password, None, None, numero_identificacion, None)

        # Consultar centros existentes
        centros = usuario.consultar_centros()

        if centros:
            print("\nEstos son los centros disponibles:")
            for centro in centros:
                print(f"{centro[0]}. {centro[1]}")
            id_centro = input("\nSelecciona el ID del centro: ")

            if any(str(c[0]) == id_centro for c in centros):
                usuario.id_centro = int(id_centro)

                # Consultar roles existentes
                roles = usuario.consultar_roles()
                if roles:
                    print("\nEstos son los roles disponibles:")

                    for rol in roles:
                        print(f"{rol[0]}. {rol[1]}")
                    id_rol = input("\nSelecciona el ID del rol: ")

                    if any(str(r[0]) == id_rol for r in roles):
                        usuario.rol = int(id_rol)

                        # Consultar cargos relacionados con el rol
                        if usuario.rol == 1:
                            usuario.cargo = None

                            registro = usuario.registrar()
                            if registro[0] >= 1:
                                print(f"\nPerfecto {registro[1].nombre}, te has registrado con el email {registro[1].email}")
                            else:
                                print("\nNo te has podido registrar correctamente")
                        else:
                            cargos = usuario.consultar_cargos()
                            if cargos:
                                print("\nEstos son los cargos disponibles:")
                            
                                for cargo in cargos:
                                    print(f"{cargo[0]}. {cargo[1]}")
                                id_cargo = input("\nSelecciona el ID del cargo: ")

                                if any(str(c[0]) == id_cargo for c in cargos):
                                    usuario.cargo = int(id_cargo)

                                    # Registrar usuario
                                    registro = usuario.registrar()
                                    if registro[0] >= 1:
                                        print(f"\nPerfecto {registro[1].nombre}, te has registrado con el email {registro[1].email}")
                                    else:
                                        print("\nNo te has registrado correctamente")
                                else:
                                    print("\nEl cargo seleccionado no pertenece al rol indicado")
                            else:
                                print("\nNo existen cargos asociados a este rol")
                    else:
                        print("\nEl rol seleccionado no existe")
                else:
                    print("\nNo existen roles registrados")
            else:
                print("\nEl centro seleccionado no existe")
        else:
            print("\nNo existen centros registrados")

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
            print(f"Login incorrecto! Intentalo mas tarde :)")

    def proximasAcciones(self, usuario):
        if usuario[8] == 1:
            print("""
            Acciones de Aseguramiento:
            - Agregar un registro calificado (agregar)
            - Consultar un registro calificado (mostrar)
            - Eliminar programa (eliminar)
            - Salir (salir)
            """)

            accion = input("Que deseas realizar: ")
            if accion == "agregar":
                print("Creando programa...")
                self.proximasAcciones(usuario)
            elif accion == "mostrar":
                print("Mostrando evaluaciones...")
                self.proximasAcciones(usuario)
            elif accion == "eliminar":
                print("Eliminando programa...")
                self.proximasAcciones(usuario)
            elif accion == "salir":
                print(f"Ok {usuario[1]}, hasta pronto...")
                exit()
            else:
                print("Opción no válida")
                self.proximasAcciones(usuario)
        elif usuario[8] == 3:
            print("""
            Acciones de Evaluador:
            - Consultar programas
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