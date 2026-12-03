import evidencias.evidencias as evidencias

class Acciones:
    def subir(self, usuario):
        id_usuario = usuario[0]
        id_programa = input("Ingrese el ID del programa: ")
        id_centro = input("Ingrese el ID del centro: ")
        nombre_evidencia = input("Ingrese el nombre de la evidencia: ")
        fecha_subida = input("Ingrese la fecha de subida (YYYY-MM-DD): ")

        if nombre_evidencia == "":
            print("El nombre de la evidencia no puede estar vacío")
            return

        evidencia = evidencias.evidencias(id_usuario, id_programa, id_centro, nombre_evidencia, fecha_subida)
        resultado = evidencia.guardar()

        if resultado[0] >= 1:
            print("\nEvidencia subida correctamente")
        else:
            print("\nNo se pudo subir la evidencia")