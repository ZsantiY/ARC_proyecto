import os
import shutil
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
        programas = cursor.fetchall()
        return programas

    def guardar(self, id_usuario, id_registro_calificado):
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
        condiciones = cursor.fetchall()
        return condiciones

    def listar_evidencias(self, id_condicion):
        sql = """
        SELECT id_evidencia, nombre_evidenciua
        FROM evidencias
        WHERE id_condicion = %s
        """

        cursor.execute(sql, (id_condicion,))
        evidencias = cursor.fetchall()
        return evidencias

    def guardar_evidencia(self, id_autoevaluacion, id_evidencia, id_condicion, id_usuario, archivo):
        try:
            carpeta = "documentos_evidencias"
            if not os.path.exists(carpeta):
                os.makedirs(carpeta)

            nombre = os.path.basename(archivo)
            ruta = os.path.abspath(os.path.join(carpeta, nombre))
            shutil.copy2(archivo, ruta)

            sql = """
            INSERT INTO evidencias_documentales
            (id_autoevaluacion, id_evidencias, id_condicion, id_usuario,
            nombre_evidencia_documental)
            VALUES (%s, %s, %s, %s, %s)
            """

            evidencia = (id_autoevaluacion, id_evidencia, id_condicion, id_usuario, ruta)
            cursor.execute(sql, evidencia)
            database.commit()
            return True
        except Exception as e:
            database.rollback()
            print("Error al guardar la evidencia:", e)
            return False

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
        pendientes = cursor.fetchall()
        return pendientes

    def listar_evaluadores(self, id_regional):
        sql = """
        SELECT id_usuario, nombre, apellido
        FROM usuarios
        WHERE id_rol = 3
        AND activo = 1
        AND id_regional = %s
        """

        cursor.execute(sql, (id_regional,))
        evaluadores = cursor.fetchall()
        return evaluadores

    def listar_asignados(self, id_autoevaluacion, id_condicion):
        sql = """
        SELECT u.id_usuario, u.nombre, u.apellido
        FROM asignacion_evaluadores_condicion a
        INNER JOIN usuarios u ON a.id_evaluador = u.id_usuario
        WHERE a.id_autoevaluacion = %s
        AND a.id_condicion = %s
        """

        cursor.execute(sql, (id_autoevaluacion, id_condicion))
        asignados = cursor.fetchall()
        return asignados

    def asignar_evaluador(self, id_autoevaluacion, id_condicion, id_evaluador):
        try:
            sql = """
            INSERT INTO asignacion_evaluadores_condicion
            (id_autoevaluacion, id_condicion, id_evaluador)
            VALUES (%s, %s, %s)
            """

            cursor.execute(sql, (id_autoevaluacion, id_condicion, id_evaluador))
            database.commit()
            return True

        except Exception as e:
            database.rollback()
            print("Error al asignar evaluador:", e)
            return False