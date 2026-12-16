# tc-sql-shoppy

Team Challenge de SQL del bootcamp de Data Science. Tiene tres partes:

- **Parte I:** resolver el SQL Murder Mystery con consultas en SQLite.
- **Parte II:** diseñar la base de datos de Shoppy, crearla y llenarla con datos inventados.
- **Parte III:** pasar esos datos a BigQuery y responder a las preguntas de negocio.

## Cómo ejecutarlo

Hace falta tener instalado [uv](https://docs.astral.sh/uv/).

1. Clonar el repositorio e instalar las librerías:

```bash
git clone https://github.com/adrianaleoncorzo-cloud/tc-sql-shoppy.git
cd tc-sql-shoppy
uv sync
```

2. Crear la base de datos `data/shoppy.db`. Salen siempre los mismos datos:

```bash
uv run python generar_datos.py
```

3. Abrir los notebooks en VS Code, elegir el Python de la carpeta `.venv` y ejecutarlos en orden:
   - `01_Murder_Mystery.ipynb`
   - `02_Modelo_Shoppy.ipynb`
   - `03_Shoppy_BigQuery.ipynb`

Para el tercero hace falta permiso de edición en nuestro proyecto de BigQuery. Si no lo tienes, cambia `PROYECTO` por el ID de uno tuyo. La primera vez se abre el navegador para entrar con la cuenta de Google.

## Qué hay en cada sitio

| Fichero | Qué es |
|---|---|
| `generar_datos.py` | Crea la base de datos de Shoppy con Faker |
| `sql/01_esquema.sql` | Las tablas en SQLite |
| `sql/02_tests_calidad.sql` | Los tests de calidad en SQLite |
| `sql/bigquery/` | Las tablas, vistas, consultas y tests de BigQuery |
| `docs/modelo_shoppy.png` | El diagrama del modelo |
| `AI_LOG.md` | Dónde hemos usado IA |

## Diagrama
![Modelo de datos de Shoppy](docs/modelo_shoppy.png)

## Proyecto de BigQuery
ID del proyecto: `shoppy-tc-aaaacgrupo1`
