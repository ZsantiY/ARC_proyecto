import mysql.connector
def connector():
    database = mysql.connector.connect(
    host="localhost",
    user="root",
    passwd="",
    database="arc_db_v6",
    port=3306
    )

    cursor = database.cursor(buffered=True)
    return[database, cursor]