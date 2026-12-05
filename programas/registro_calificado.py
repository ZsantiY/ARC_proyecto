
import datetime
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]


class RegistroCalificado:
    def __init__(self, id_usuario, id_programa, codigo_registro, id_centro, fecha_inicio, fecha_fin, fecha_renovacion, fecha_1erAutoEva, fecha_2doAutoEva):
        self.id_usuario = id_usuario
        self.id_programa = id_programa
        self.id_centro = id_centro
        self.codigo_registro = codigo_registro
        self.fecha_inicio = fecha_inicio
        self.fecha_fin = fecha_fin
        self.fecha_renovacion = fecha_renovacion
        self.fecha_1erAutoEva = fecha_1erAutoEva
        self.fecha_2doAutoEva = fecha_2doAutoEva

    def guardar(self):
        sql = """INSERT INTO registros_calificados VALUES (%s, %s, %s, %s, %s, %s,%s,%s,%s)"""

        datos = (
            self.id_programa,
            self.id_centro,
            self.id_usuario,
            self.codigo_registro,
            self.fecha_inicio,
            self.fecha_fin,
            self.fecha_renovacion, 
            self.fecha_1erAutoEva, 
            self.fecha_2doAutoEva
        )

        try:
            cursor.execute(sql, datos)
            database.commit()
            return [cursor.rowcount, self]

        except Exception as e:
            database.rollback()
            print(e)
            return [0, self]

    def listar_programas(self):
        sql = "SELECT id_programa, nombre_programa FROM programas"
        cursor.execute(sql)
        return cursor.fetchall()

    def consultar(self):
        sql = """SELECT r.id_registro_calificado, p.nombre_programa,
        p.codigo, r.codigo_registro, r.fecha_inicio, r.fecha_fin,
        r.fecha_renovacion, r.fecha_1erAutoEva, r.fecha_2doAutoEva
        FROM registros_calificados r
        INNER JOIN programas p ON r.id_programa = p.id_programa
        WHERE r.id_usuario = %s"""

        cursor.execute(sql, (self.id_usuario,))
        return cursor.fetchall()

    def eliminar(self, id_registro):
        sql = """DELETE FROM registros_calificados
        WHERE id_registro_calificado = %s AND id_usuario = %s"""

        cursor.execute(sql, (id_registro, self.id_usuario))
        database.commit()
        return cursor.rowcount
