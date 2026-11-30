
import usuarios.usuario as modelo

class Acciones:

    def registro(self):
        print("\nOk!! Vamos a registrarte en el sistema...")
        nombre = input("¿Cual es tu nombre?: ")
        apellido = input("¿Cual es tu apellido?: ")
        email = input("Digita tu email: ")
        password = input("Digita tu contraseña: ")

        usuario = modelo.Usuario(nombre,apellido,email,password)
        registro = usuario.registrar()

        if registro[0] >= 1:
            print(f"\nPerfecto {registro[1].nombre} te has registrado con el email {registro[1].email}")
        else:
            print("\nNo te has registrado correctamente")

    def login(self):
        print("\nVale!! Identificate en el sistema")
        try:
            email = input("Digita tu email: ")
            password = input("Digita tu contraseña: ")

            usuario = modelo.Usuario('', '', email, password)
            login = usuario.identificar()

            if email == login[3]:
                print(f"Bienvenid@ {login[1]}, ha ingresado correctamente en el sistema el {login[5]}")
                # self.proximasAcciones(login)
        except Exception as e:
            #print(type(e))
            #print(type(e).__name__)
            print(f"Login incorrecto!  Intentalo mas tarde :)")

    def cancelar(self):
        print("Cancelando el proceso...Gracias!!!")
        exit()
