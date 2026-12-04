import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class Evaluacion:
    def listar_autoevaluaciones(self, id_evaluador):
        sql = """
        SELECT DISTINCT
            a.id_autoevaluacion,
            p.codigo,
            p.nombre_programa
        FROM asignacion_evaluadores_condicion AS ac
        INNER JOIN autoevaluaciones AS a
            ON a.id_autoevaluacion = ac.id_autoevaluacion
        INNER JOIN registros_calificados AS rc
            ON rc.id_registro_calificado = a.id_registro_calificado
        INNER JOIN programas AS p
            ON p.id_programa = rc.id_programa
        INNER JOIN evidencias_documentales AS ed
            ON ed.id_autoevaluacion = a.id_autoevaluacion
            AND ed.id_condicion = ac.id_condicion
        LEFT JOIN evaluaciones AS ev
            ON ev.id_autoevaluacion = a.id_autoevaluacion
            AND ev.id_evidencia_documental = ed.id_evidencia_documental
            AND ev.id_evaluador = ac.id_evaluador
        WHERE ac.id_evaluador = %s
            AND ev.id_evaluacion IS NULL
        """

        cursor.execute(sql, (id_evaluador))
        resultado = cursor.fetchall()

        return resultado

    def consultar_calificacion(self, id_autoevaluacion, id_evidencia_documental, id_evaluador):
        sql = """
        SELECT calificacion
        FROM evaluaciones
        WHERE id_autoevaluacion = %s
            AND id_evidencia_documental = %s
            AND id_evaluador = %s
        """

        cursor.execute(sql, (id_autoevaluacion, id_evidencia_documental, id_evaluador))
        resultado = cursor.fetchall()

        return resultado

    def guardar_calificacion(self, id_autoevaluacion, id_evidencia_documental ,id_evaluador, calificacion):
        sql = """
        INSERT INTO evaluaciones (
            id_autoevaluacion,
            id_evidencia_documental,
            id_evaluador,
            calificacion
        )
        VALUES (%s, %s, %s, %s)
        ON DUPLICATE KEY UPDATE
            calificacion = VALUES(calificacion),
            fecha_evaluacion = CURRENT_TIMESTAMP()
        """
        
        cursor.execute(sql, (id_autoevaluacion, id_evidencia_documental ,id_evaluador, calificacion))

        database.commit()
        return True