
import usuarios.usuario as modelo

class Acciones:

    def registro(self):
        print("\nOk!! Vamos a registrarte en el sistema...")
        nombre = input("¿Cual es tu nombre?: ")
        email = input("Digita tu email: ")
        password = input("Digita tu contraseña: ")
        numero_identificacion = input("Digita tu numero de identificacion: ")

        usuario = modelo.Usuario(nombre, email, password, None, None, numero_identificacion, None)

        #Consultar centros existentes
        centros = usuario.consultar_centros()

        if centros:
            print("\nEstos son los centros disponibles:")

            for centro in centros:
                print(f"{centro[0]}. {centro[1]}")

            id_centro = input("\nSelecciona el ID del centro: ")

            #Verificar que el centro exista
            if any(str(c[0]) == id_centro for c in centros):

                usuario.id_centro = int(id_centro)

                #Consultar roles existentes
                roles = usuario.consultar_roles()

                if roles:
                    print("\nEstos son los roles disponibles:")

                    for rol in roles:
                        print(f"{rol[0]}. {rol[1]}")

                    rol = input("\nSelecciona el ID del rol: ")

                    #Verificar que el rol exista
                    if any(str(r[0]) == rol for r in roles):

                        usuario.rol = int(rol)

                        #Consultar cargos relacionados con el rol
                        cargos = usuario.consultar_cargos()

                        if cargos:
                            print("\nEstos son los cargos disponibles:")

                            for cargo in cargos:
                                print(f"{cargo[0]}. {cargo[1]}")

                            cargo = input("\nSelecciona el ID del cargo: ")

                            #Verificar que el cargo pertenezca al rol
                            if any(str(c[0]) == cargo for c in cargos):

                                usuario.cargo = int(cargo)

                                registro = usuario.registrar()

                                if registro[0] >= 1:
                                    print(f"\nPerfecto {registro[1].nombre} te has registrado con el email {registro[1].email}")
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
                if email == login[5]:
                    print(f"Bienvenid@ {login[1]}, ha ingresado correctamente en el sistema el {login[7]}")
                    self.proximasAcciones(login)
            else:
                print("\nLogin incorrecto! Intentalo mas tarde :)")

        except Exception as e:
            print(f"Login incorrecto! Intentalo mas tarde :)")


    def cancelar(self):
        print("Cancelando el proceso...Gracias!!!")
        exit()
