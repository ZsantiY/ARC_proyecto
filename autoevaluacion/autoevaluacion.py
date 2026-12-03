import os
import shutil
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]


class Autoevaluacion:

    def listar_programas(self, id_regional):
        cursor.execute("""
            SELECT r.id_registro_calificado, p.nombre_programa, p.codigo
            FROM registros_calificados r
            INNER JOIN programas p ON r.id_programa = p.id_programa
            INNER JOIN centro c ON r.id_centro = c.id_centro
            WHERE c.id_regional = %s
        """, (id_regional,))

        return cursor.fetchall()

    def guardar(self, id_usuario, id_registro_calificado):
        cursor.execute("""
            INSERT INTO autoevaluaciones
            (id_usuario, id_registro_calificado)
            VALUES (%s, %s)
        """, (id_usuario, id_registro_calificado))

        database.commit()

        return cursor.lastrowid

    def listar_condiciones(self):
        cursor.execute("""
            SELECT id_condicion, nombre_condicion
            FROM condiciones
        """)

        return cursor.fetchall()

    def listar_evidencias(self, id_condicion):
        cursor.execute("""
            SELECT id_evidencia, nombre_evidenciua
            FROM evidencias
            WHERE id_condicion = %s
        """, (id_condicion,))

        return cursor.fetchall()

    def guardar_evidencia(self, id_autoevaluacion, id_evidencia, id_condicion, id_usuario, archivo):
        carpeta = "documentos_evidencias"

        os.makedirs(carpeta, exist_ok=True)

        nombre = os.path.basename(archivo)
        ruta = os.path.join(carpeta, nombre)

        shutil.copy2(archivo, ruta)

        cursor.execute("""
            INSERT INTO evidencias_documentales
            (id_autoevaluacion, id_evidencias, id_condicion, id_usuario,
             nombre_evidencia_documental)
            VALUES (%s, %s, %s, %s, %s)
        """, (
            id_autoevaluacion,
            id_evidencia,
            id_condicion,
            id_usuario,
            ruta
        ))

        database.commit()

    def condiciones_pendientes(self, id_autoevaluacion):
        cursor.execute("""
            SELECT c.id_condicion, c.nombre_condicion
            FROM condiciones c
            LEFT JOIN evidencias_documentales e
                ON c.id_condicion = e.id_condicion
                AND e.id_autoevaluacion = %s
            WHERE e.id_evidencia_documental IS NULL
        """, (id_autoevaluacion,))

        return cursor.fetchall()

    def listar_evaluadores(self, id_regional):
        cursor.execute("""
            SELECT id_usuario, nombre, apellido
            FROM usuarios
            WHERE id_rol = 3
            AND activo = 1
            AND id_regional = %s
        """, (id_regional,))

        return cursor.fetchall()

    def listar_asignados(self, id_autoevaluacion, id_condicion):
        cursor.execute("""
            SELECT u.id_usuario, u.nombre, u.apellido
            FROM asignacion_evaluadores_condicion a
            INNER JOIN usuarios u
                ON a.id_evaluador = u.id_usuario
            WHERE a.id_autoevaluacion = %s
            AND a.id_condicion = %s
        """, (id_autoevaluacion, id_condicion))

        return cursor.fetchall()

    def asignar_evaluador(self, id_autoevaluacion, id_condicion, id_evaluador):
        cursor.execute("""
            INSERT INTO asignacion_evaluadores_condicion
            (id_autoevaluacion, id_condicion, id_evaluador)
            VALUES (%s, %s, %s)
        """, (
            id_autoevaluacion,
            id_condicion,
            id_evaluador
        ))

        database.commit()