import sqlite3
import random
import os
from faker import Faker
from datetime import date, timedelta

random.seed(42)  # para que los datos aleatorios se puedan repetir
Faker.seed(42)  # para que los datos aleatorios se puedan repetir
fake = Faker("es_ES")

RUTA_SQL = "sql/01_esquema.sql"
RUTA_DB = "data/shoppy.db"
os.makedirs("data", exist_ok=True)

with open(RUTA_SQL, "r", encoding="utf-8") as archivo:
    esquema = archivo.read()

conexion = sqlite3.connect(RUTA_DB)
conexion.executescript(esquema)
print("Base de datos y tablas creadas correctamente.")

Categorias = [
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

ubicaciones = [
    ("Madrid", "Madrid"),
    ("Barcelona", "Barcelona"),
    ("Valencia", "Valencia"),
    ("Sevilla", "Sevilla"),
    ("Zaragoza", "Zaragoza"),
    ("Málaga", "Málaga"),
    ("Bilbao", "Vizcaya"),
    ("A Coruña", "A Coruña"),
    ("Valladolid", "Valladolid"),
    ("Murcia", "Murcia")
]

for i in range(30):  # creación de los 30 proveedores
    nombre = fake.company()
    direccion = fake.street_address()

    ciudad,provincia = random.choice(ubicaciones)

    conexion.execute(
        """INSERT INTO proveedores
        (CodigoProveedor, nombre, direccion, ciudad, provincia) VALUES (?, ?, ?, ?, ?)""",
        (i + 1, nombre, direccion, ciudad, provincia)
    )
conexion.commit()
print("Proveedores creados correctamente.")

colores = ["Rojo", "Azul", "Verde", "Negro", "Blanco", "Amarillo"]

for i in range(100):  # crea 100 piezas
    nombre = "Pieza" + str(i + 1)
    color = random.choice(colores)
    precio = round(random.uniform(1, 200), 2)
    categoria = random.randint(1, 6)

    conexion.execute(
        """INSERT INTO piezas
        (CodigoPieza, Nombre, Color, Precio, CodigoCategoria)
        VALUES (?, ?, ?, ?, ?)""",
        (i + 1, nombre, color, precio, categoria)
    )

conexion.commit()
print("100 piezas creadas")

fecha_inicio = date(2024, 1, 1)
fecha_fin = date(2026, 11, 30)  # fecha fija para que los datos no cambien

suministros_creados = 0

while suministros_creados < 3000:
    proveedor = random.randint(1, 30)  # crear los 3000 suministros
    pieza = random.randint(1, 100)
    # las piezas 86 a 100 solo tienen un proveedor
    if pieza > 85:
        proveedor = pieza - 85

    dias = (fecha_fin - fecha_inicio).days
    fecha = fecha_inicio + timedelta(days=random.randint(0, dias))

    cantidad = random.randint(1, 500)
    resultado = conexion.execute(
        """INSERT OR IGNORE INTO proveedor_pieza
        (CodigoProveedor, CodigoPieza, Fecha, Cantidad) VALUES (?, ?, ?, ?)""",
        (proveedor, pieza, fecha.isoformat(), cantidad)
    )

    if resultado.rowcount == 1:
        suministros_creados += 1

conexion.commit()
print("3000 suministros creados correctamente.")

conexion.close()
print("Proceso terminado correctamente.")
