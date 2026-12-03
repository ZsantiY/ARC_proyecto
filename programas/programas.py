import usuarios.conexion as conexion
connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class Programas:

    def listar(self):
        sql = "SELECT id_programa, codigo, nombre_programa FROM programas"
        cursor.execute(sql)
        return cursor.fetchall()
    
    def ver_programas(self, usuario):
        print("\n--- PROGRAMAS DE FORMACIÓN ---")
        programas = self.listar()

        if programas:
            for p in programas:
                print(f"\nID: {p[0]}")
                print(f"Código: {p[1]}")
                print(f"Nombre del programa: {p[2]}")
                print("\n----------------------------------------")
            id_programa = input("\nIntroduce el ID del programa para ver detalles: ")
            detalles = self.ver_detalles(id_programa)

            if detalles:
                print("\n--- INFORMACION DETALLADA DEL PROGRAMA DE FORMACIÓN ---")
                print(f"\nID: {detalles[0]}")
                print(f"Código: {detalles[1]}")
                print(f"Nombre del programa: {detalles[2]}")
                print(f"Código del registro calificado: {detalles[3]}")
                print(f"Fecha de inicio: {detalles[4]}")
                print(f"Fecha de fin: {detalles[5]}")
                print(f"Fecha de renovación: {detalles[6]}")
                print(f"Fecha de primera autoevaluación: {detalles[7]}")
                print(f"Fecha de segunda autoevaluación: {detalles[8]}")
                print("\n----------------------------------------")
            else:
                print("\nPrograma no encontrado.")
        else:
            print("\nNo hay programas registrados")

    def ver_detalles(self, id_programa):
        sql = "SELECT programas.id_programa, programas.codigo, programas.nombre_programa, registros_calificados.codigo_registro, registros_calificados.fecha_inicio, registros_calificados.fecha_fin FROM programas LEFT JOIN registros_calificados ON programas.id_programa=registros_calificados.id_programa WHERE programas.id_programa = %s"
        cursor.execute(sql, (id_programa,))
        return cursor.fetchone()

    def borrar(self):
        print("\n--- ELIMINAR UN PROGRAMA ---")
        sql = "DELETE FROM programas WHERE id_programa = %s"
        id_programa = input("Introduce el ID del programa a eliminar: ")

        cursor.execute(sql, (id_programa,))
        database.commit()
        print("Programa eliminado correctamente.")