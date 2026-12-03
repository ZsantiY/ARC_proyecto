import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class evidencias:
    def __init__(self, id_usuario, id_programa, id_centro, nombre_evidencia, fecha_subida):
        self.id_usuario = id_usuario
        self.id_programa = id_programa
        self.id_centro = id_centro
        self.nombre_evidencia = nombre_evidencia
        self.fecha_subida = fecha_subida
    def guardar(self):
        sql = """INSERT INTO evidencias VALUES (%s, %s, %s, %s, %s)"""

        datos = (self.id_usuario, self.id_programa, self.id_centro, self.nombre_evidencia, self.fecha_subida)
        
        try:
            cursor.execute(sql, datos)
            database.commit()
            return [cursor.rowcount, self]
        except Exception as e:
            database.rollback()
            print(e)
            return [0, self]
