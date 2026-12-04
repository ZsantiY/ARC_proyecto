
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]


class Autoevaluacion:

    def listar_programas(self, id_regional):
        sql = """
            SELECT r.id_registro_calificado, p.nombre_programa, p.codigo
            FROM registros_calificados r
            INNER JOIN programas p ON r.id_programa = p.id_programa
            INNER JOIN centro c ON r.id_centro = c.id_centro
            WHERE c.id_regional = %s
        """

        cursor.execute(sql, (id_regional,))
        resultado = cursor.fetchall()
        return resultado

    def guardar(self, id_usuario, id_registro_calificado):
        sql_rol = """
            SELECT id_rol
            FROM usuarios
            WHERE id_usuario = %s
        """

        cursor.execute(sql_rol, (id_usuario,))
        usuario = cursor.fetchone()

        if usuario and usuario[0] in (1, 2, 8, 9):
            sql_validar = """
                SELECT id_autoevaluacion
                FROM autoevaluaciones
                WHERE id_usuario = %s
                AND id_registro_calificado != %s
            """

            cursor.execute(sql_validar, (id_usuario, id_registro_calificado))
            registro = cursor.fetchone()

            if registro:
                print("\nEste usuario ya pertenece a otro registro calificado.")
                return None
        sql = """
            INSERT INTO autoevaluaciones
            (id_usuario, id_registro_calificado)
            VALUES (%s, %s)
        """

        try:
            cursor.execute(sql, (id_usuario, id_registro_calificado))
            database.commit()
            return cursor.lastrowid

        except Exception as e:
            database.rollback()
            print("Error al crear la autoevaluación:", e)
            return None
        
    def listar_condiciones(self):
        sql = """
            SELECT id_condicion, nombre_condicion
            FROM condiciones
        """

        cursor.execute(sql)
        resultado = cursor.fetchall()
        return resultado

    def condiciones_pendientes(self, id_autoevaluacion):
        sql = """
            SELECT c.id_condicion, c.nombre_condicion
            FROM condiciones c
            LEFT JOIN evidencias_documentales e
                ON c.id_condicion = e.id_condicion
                AND e.id_autoevaluacion = %s
            WHERE e.id_evidencia_documental IS NULL
        """

        cursor.execute(sql, (id_autoevaluacion,))
        resultado = cursor.fetchall()
        return resultado

    def listar_evaluadores(self, id_regional):
        sql = """
            SELECT id_usuario, nombre, apellido
            FROM usuarios
            WHERE id_rol = 3
            AND activo = 1
            AND id_regional = %s
        """

        cursor.execute(sql, (id_regional,))
        resultado = cursor.fetchall()
        return resultado

    def listar_asignados(self, id_autoevaluacion, id_condicion):
        sql = """
            SELECT u.id_usuario, u.nombre, u.apellido
            FROM asignacion_evaluadores_condicion a
            INNER JOIN usuarios u
                ON a.id_evaluador = u.id_usuario
            WHERE a.id_autoevaluacion = %s
            AND a.id_condicion = %s
        """

        cursor.execute(sql, (id_autoevaluacion, id_condicion))
        resultado = cursor.fetchall()
        return resultado

    def asignar_evaluador(self, id_autoevaluacion, id_condicion, id_evaluador):
        sql = """
            INSERT INTO asignacion_evaluadores_condicion
            (id_autoevaluacion, id_condicion, id_evaluador)
            VALUES (%s, %s, %s)
        """
        try:
            cursor.execute(sql, (id_autoevaluacion, id_condicion, id_evaluador))
            database.commit()
            return True
        except Exception as e:
            database.rollback()
            print("Error al asignar evaluador:", e)
            return False