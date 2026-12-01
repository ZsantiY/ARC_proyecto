
import datetime
import hashlib
import usuarios.conexion as conexion


connect = conexion.conectar()
database = connect[0]
cursor = connect[1]


class Usuario:
    def __init__(self, nombre, email, password, rol, cargo, numero_identificacion, id_centro):
        self.nombre = nombre
        self.email = email
        self.password = password
        self.rol = rol
        self.cargo = cargo
        self.numero_identificacion = numero_identificacion
        self.id_centro = id_centro
    
    def registrar(self):
        fecha = datetime.datetime.now()

        #Cifrar contraseña
        cifrado = hashlib.sha256()
        cifrado.update(self.password.encode('utf8'))

        sql = "INSERT INTO usuarios VALUES(null, %s, %s, null, %s, %s, %s, %s, %s, 1, %s)"
        usuario = (self.nombre, self.numero_identificacion, self.email, cifrado.hexdigest(), fecha, self.rol, self.cargo, self.id_centro)

        try:
            cursor.execute(sql, usuario)
            database.commit()
            result = [cursor.rowcount, self]
        except Exception as e:
            database.rollback()
            print(e)
            result = [0, self]

        return result


    def consultar_roles(self):
        #Consultar los roles existentes
        sql = "SELECT id_rol, nombre_rol FROM rol"

        cursor.execute(sql)
        result = cursor.fetchall()

        return result

    def consultar_cargos(self):
        #Consultar cargos relacionados con el rol
        sql = "SELECT id_cargo, nombre_cargo FROM cargo WHERE id_rol = %s"

        cursor.execute(sql, (self.rol,))
        result = cursor.fetchall()

        return result

    def consultar_centros(self):
        #Consultar centros existentes
        sql = "SELECT id_centro, nombre FROM centro"

        cursor.execute(sql)
        result = cursor.fetchall()

        return result

    def identificar(self):
        #Consultar si el usuario existe
        sql = "SELECT * FROM usuarios WHERE email = %s AND password = %s"
        
        #Cifrar contraseña
        cifrado = hashlib.sha256()
        cifrado.update(self.password.encode('utf8'))

        #Datos para la consulta
        usuario = (self.email, cifrado.hexdigest())

        cursor.execute(sql, usuario)
        result = cursor.fetchone()

        return result
