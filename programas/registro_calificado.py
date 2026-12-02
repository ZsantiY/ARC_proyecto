
import datetime
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]


class RegistroCalificado:
    def __init__(self, usuario_id, programa_id, numero_registro, fecha_inicio, fecha_fin):
        self.usuario_id = usuario_id
        self.programa_id = programa_id
        self.numero_registro = numero_registro
        self.fecha_inicio = fecha_inicio
        self.fecha_fin = fecha_fin

    def guardar(self):
        sql = """INSERT INTO registros_calificados VALUES (%s, %s, %s, %s, %s)"""

        datos = ( self.usuario_id, self.programa_id, self.numero_registro, self.fecha_inicio, self.fecha_fin)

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
        r.numero_registro, r.fecha_inicio, r.fecha_fin
        FROM registros_calificados r
        INNER JOIN programas p ON r.programa_id = p.id_programa
        WHERE r.id_usuario = %s"""

        cursor.execute(sql, (self.usuario_id,))
        return cursor.fetchall()

    def eliminar(self, id_registro):
        sql = """DELETE FROM registros_calificados
        WHERE id_registro_calificado = %s AND id_usuario = %s"""

        cursor.execute(sql, (id_registro, self.usuario_id))
        database.commit()
        return cursor.rowcount
