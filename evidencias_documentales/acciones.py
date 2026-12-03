import evidencias_documentales.evidencias as modelo
import os

class Acciones:

    def subir(self, id_autoevaluacion, condicion, usuario):
        evidencia = modelo.EvidenciasDocumentales()
        evidencias = evidencia.listar_evidencias(condicion[0])

        print(f"\n------- EVIDENCIAS: {condicion[1]} -------")

        if evidencias:
            for i, e in enumerate(evidencias, 1):
                print(f"{i}. {e[1]}")
            opcion = input("\nSelecciona una evidencia: ")

            if opcion.isdigit() and int(opcion) >= 1 and int(opcion) <= len(evidencias):
                evidencia_seleccionada = evidencias[int(opcion) - 1]
                archivo = input("\nRuta del archivo documental: ").strip().strip('"').strip("'")

                if os.path.isfile(archivo):
                    resultado = evidencia.guardar(id_autoevaluacion, evidencia_seleccionada[0], condicion[0], usuario[0], archivo)

                    if resultado:
                        print("\nEvidencia documental agregada correctamente.")
                    else:
                        print("\nNo se pudo guardar la evidencia.")
                else:
                    print("\nEl archivo no existe. Verifica la ruta.")
            else:
                print("\nOpción incorrecta.")
        else:
            print("\nNo hay evidencias registradas para esta condición.")