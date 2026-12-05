import os
import shutil
import usuarios.conexion as conexion

connect = conexion.conectar()
database = connect[0]
cursor = connect[1]

class EvidenciasDocumentales:

    def listar_evidencias(self, id_condicion):
        sql = """
            SELECT id_evidencia, nombre_evidenciua
            FROM evidencias
            WHERE id_condicion = %s
        """

        cursor.execute(sql, (id_condicion,))
        resultado = cursor.fetchall()
        return resultado

    def guardar(self, id_autoevaluacion, id_evidencia, id_condicion, id_usuario, archivo):
        carpeta = "evidencias_documentales"

        if not os.path.exists(carpeta):
            os.makedirs(carpeta)

        nombre = os.path.basename(archivo)
        ruta = os.path.abspath(os.path.join(carpeta, nombre))

        try:
            shutil.copy2(archivo, ruta)

            sql = """
                INSERT INTO evidencias_documentales
                (
                    id_autoevaluacion,
                    id_programa,
                    id_evidencias,
                    id_condicion,
                    id_usuario,
                    nombre_evidencia_documental
                )
                SELECT
                    a.id_autoevaluacion,
                    rc.id_programa,
                    %s,
                    %s,
                    %s,
                    %s
                FROM autoevaluaciones a
                INNER JOIN registros_calificados rc
                    ON a.id_registro_calificado = rc.id_registro_calificado
                WHERE a.id_autoevaluacion = %s
            """

            datos = (id_evidencia, id_condicion, id_usuario, ruta, id_autoevaluacion)

            cursor.execute(sql, datos)
            database.commit()
            return True

        except Exception as e:
            database.rollback()
            print("Error al guardar la evidencia documental:", e)
            return False
