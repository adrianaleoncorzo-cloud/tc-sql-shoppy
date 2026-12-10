import sqlite3
import random
import os
from faker import Faker
from datetime import datetime, timedelta

random.seed(42) #para que los datos aleatorios se puedadn repetir 
Faker.seed(42) #para que los datos aleatorios se puedadn repetir
fake = Faker("es_ES")

RUTA_SQL = "sql/01esquema.sql" #se crean los archivos 
RUTA_DB = "data/shoppy.db"
os.makedirs("data", exist_ok=True)

archivo = open(RUTA_SQL, "r", encoding="utf-8") #para leer el esquema  sql
esquema = archivo.read()
archivo.close()

conexion.close() #ejecuta el esquema 
print("Base de datos y tablas creadas correctamente.")

Categorias= [
    "Microcontroladores",
    "Sensores",
    "Cables",
    "Pantallas",
    "Conectores",
    "Resistencias"
]

for i in range(len(Categorias)):
    conexion.execute(
        "INSERT INTO categorias (CodigoCategoria, Nombre) VALUES (?, ?)",
        (i + 1, Categorias[i])
    )
conexion.commit()

print("Categorias creadas correctamente.")

for i in range(30):        #creaccion de los 30 prveedores
    nombre = fake.company()
    direccion = fake.street_address()
    ciudad = fake.city()
    provincia = fake.province()

    conexion.execute(
        """INSERT INTO proveedores
        (CodigoProveedor, nombre, direccion, ciudad, provincia) VALUES (?, ?, ?, ?, ?)""",
        (i + 1, nombre, direccion, ciudad, provincia)
    )
conexion.commit()
print("Proveedores creados correctamente.")

for i in range(100):  #creae 100 piezas
    nombre = "Pieza" + str(i + 1)
    color = random.choice(colores)
    precio = round(random.uniform(1,200),2)
    categoria = random.randint (1, 6)

conexion.execute(
    """INSERT INTO piezas
    (CodigoPieza, Nombre, Color, Precio, CodigoCategoria)
     VALUES (?, ?, ?, ?, ?)""",
    (i + 1, nombre, color, precio, categoria)

)

conexion.commit()
print("100 piezas creadas")

fecha_inicio. = date(2024,1 ,1)
fecha_fin = date.today()

Suministros_creados = 0

While Suministros_creados < 3000:

     proveedor = random.randint ( 1,30)     #crear los 3000 suministros
     pieza = random.randint(1,100)

     dias = (fecha_final - fecha_inicio).days
     fecha = fecha_inicio + timedelta (days=random.randint(0,dias))

     cantidad = random.randint(1,500)
     resultado = conexion.execute(
         """INSERT OR IGNORE INTO proveedor_pieza
         (CodigoProveedor, CodigoPieza, Fecha, Cantidad) VALUES (?, ?, ?, ?)""",
         (proveedor, pieza, fecha, cantidad)
     )

    if resultado.rowcount== 1:
        Suministros_creados += 1

conexion.commit()
print("3000 suministros creados correctamente.")

conexion.close()
