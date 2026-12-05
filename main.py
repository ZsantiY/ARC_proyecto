"""
Proyecto Python y MySql por consola
- Abrir un asistente
- Login o registro
- Si elegimos registro, crear un usuario en BBDDD
- Si elegimos login, identifica al usuario y nos pregunta
- Crear nota, mostrar ntas, borrarlas.
"""
from usuarios import acciones

print("""
Acciones disponibles
    1 - registrarse
    2 - login
    3 - cancelar
""")

hazel = acciones.Acciones()

accion = input("¿Que deseas realizar?: ")

if accion == "1":
    hazel.registro()
elif accion == "2":
    hazel.login()
elif accion == "3":
    hazel.cancelar()
else:
    print("Opción no válida")