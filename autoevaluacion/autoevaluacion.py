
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

    def listar_autoevaluaciones(self, id_regional):
        sql = """
            SELECT
                MAX(a.id_autoevaluacion),
                p.codigo,
                p.nombre_programa,
                rc.codigo_registro
            FROM autoevaluaciones a
            INNER JOIN registros_calificados rc
                ON a.id_registro_calificado = rc.id_registro_calificado
            INNER JOIN programas p
                ON rc.id_programa = p.id_programa
            INNER JOIN centro c
                ON rc.id_centro = c.id_centro
            WHERE c.id_regional = %s
            GROUP BY
                rc.id_programa,
                rc.codigo_registro,
                p.codigo,
                p.nombre_programa
            ORDER BY p.codigo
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

    def listar_evidencias_condicion(self, id_condicion):
        sql = """
            SELECT id_evidencia, nombre_evidenciua
            FROM evidencias
            WHERE id_condicion = %s
            ORDER BY id_evidencia
        """
        cursor.execute(sql, (id_condicion,))
        resultado = cursor.fetchall()
        return resultado

    def obtener_programa(self, id_autoevaluacion):
        sql = """
            SELECT rc.id_programa
            FROM autoevaluaciones a
            INNER JOIN registros_calificados rc
                ON a.id_registro_calificado = rc.id_registro_calificado
            WHERE a.id_autoevaluacion = %s
        """
        cursor.execute(sql, (id_autoevaluacion,))
        resultado = cursor.fetchone()
        return resultado

    def listar_evidencia_documental(self, id_programa, id_condicion, id_evidencia):
        sql = """
            SELECT id_evidencia_documental, nombre_evidencia_documental
            FROM evidencias_documentales
            WHERE id_programa = %s
            AND id_condicion = %s
            AND id_evidencias = %s
        """

        cursor.execute(sql, (id_programa, id_condicion, id_evidencia))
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

    def listar_roles_evidencia(self, codigo_programa, codigo_evidencia):
        sql = """
            SELECT DISTINCT nombre_rol_permitido
            FROM catalogo_evidencias_roles
            WHERE codigo_programa = %s
            AND codigo_evidencia = %s
            ORDER BY nombre_rol_permitido
        """
        cursor.execute(sql, (codigo_programa, codigo_evidencia))
        resultado = cursor.fetchall()
        return resultado

    def listar_usuarios_por_rol(self, nombre_rol, id_regional):
        sql = """
            SELECT u.id_usuario, u.nombre, u.apellido
            FROM usuarios u
            INNER JOIN rol r ON u.id_rol = r.id_rol
            WHERE r.nombre_rol = %s
            AND u.id_regional = %s
            AND u.activo = 1
        """
        cursor.execute(sql, (nombre_rol, id_regional))
        resultado = cursor.fetchall()
        return resultado
