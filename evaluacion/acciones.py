import evaluacion.evaluacion as modelo

class Acciones:

    def autoevaluacion(self, usuario):
        evaluacion = modelo.Evaluacion()

        evidencias = evaluacion.listar_evidencias_pendientes(usuario(0))
        if evidencias:
                print("\n--------------------------------")
                print("       EVALUACIONES PENDIENTES")
                print("--------------------------------")

                contador = 1

                for evidencia in evidencias:
                    print(f"\n{contador} - {evidencia(1)}")
                    print(f"    CONDICION:  {evidencia(2)}")
                    print(f"    EVIDENCIA:  {evidencia(3)}")
                    contador += 1

                print("\n-------------------------------")

                opcion = input("Elige la evidencia que deseas calificar: ")
                try:
                    opcion = int(opcion)
                    if opcion >= 1 and opcion <= len(evidencias):
                          evidencia_seleccionada = evidencias[opcion - 1]
                          self.calificar(evidencia_seleccionada[0], usuario)

                    else:
                         print("Opcion no valida")
                except ValueError:
                     print("Debes digitar un numero")
        else:
            print("No tienes evidencias por calificar en este momento, Te avisaremos...")
    
    def calificar(self, id_evidencia_documental, usuario):
         evaluacion = modelo.Evaluacion()

         evidencia = evaluacion.consultar_calificacion(id_evidencia_documental, usuario[0])
         if evidencia:
              print("\n--------------------------------")
              print("       CALIFICAR EVIDENCIA")
              print("--------------------------------")

              print(f"\nPROGRAMA: {evidencia[1]}")
              print(f"\nCONDICION: {evidencia[2]}")
              print(f"\nEVIDENCIA: {evidencia[3]}")
              print(f"\nEVIDENCIA DOCUMENTAL: {evidencia[4]}")
              print(f"\nID EVIDENCIA DOCUMENTAL: {evidencia[0]}")            
              print("\n--------------------------------")

              while True:
                   try:
                        calificacion = float(input("\nDigita la califacuib de la evidencia(0 - 5)"))
                        if calificacion >= 0 and calificacion <= 5:
                             break
                        else:
                             print("La califiacion debe estar entre 0 a 5")
                   except ValueError:
                        print("Debes digitar una calificacion numerica")

                   print("Desear guardar la calificacion actual: ")
                   print("""
                        1 - Guardar
                        2 - Volver a calificar
                        """)
                   opcion = input("Eliga una opcion: ")
                   if opcion == "1":
                        evaluacion.guardar_calificacion(evidencia[5] ,evidencia[0], usuario[0], calificacion)
                        print("Calificacion Guardada correctamente...")
                   elif opcion == "2":
                        self.calificar(id_evidencia_documental, usuario)
                   else:
                        print("Opcion NO valida")
         else:
            print("NO se encontro la evidencia, ERROR....")
                

