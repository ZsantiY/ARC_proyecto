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
        else:
            print("\nNo hay programas registrados")
