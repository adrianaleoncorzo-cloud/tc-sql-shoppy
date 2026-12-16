# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

Este registro no cuenta para la nota. Sirve para ver dónde vais solos y dónde os apoyáis. Si no habéis usado IA en una parte, dejad el nivel en 0: también es un dato útil.

**Grupo:** 

**Herramientas usadas:** (ChatGPT, Claude, Gemini, Copilot, el asistente de BigQuery... o ninguna)

> El repositorio es público: no pongáis datos personales, IDs de proyecto ni contraseñas en los prompts que copiéis aquí.

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podríais repetir sin IA? (sí / en parte / no) |
|---|---|---|---|---|
| I · Murder Mystery | Adriana | 2 | 8 | En parte |
| II · Diseño del modelo |Alejandro |  1| 1| sí |
| II · Esquema SQL | Alejandro | 1 | 2 | sí |
| II · Datos sintéticos y tests | Carolina | 1 | 4 | sí |
| III · BigQuery | Álvaro | 2 | 5 importantes | En parte |

## Registro de prompts

Copiad este bloque por cada prompt que haya influido en vuestro trabajo.

### Parte X · Prompt 1

- **Objetivo:** qué queríais resolver.
- **Prompt:** copiadlo tal cual.
- **Respuesta relevante:** la parte que usasteis, resumida.
- **Cambios:** qué modificasteis y por qué.
- **Comprobación:** cómo verificasteis que funcionaba (un test de calidad, un cálculo a mano, el coste en BigQuery…).
- **Decisión propia:** qué decidisteis vosotros.


### Parte I · Murder Mystery

#### Prompt 1. Identificar a los dos testigos

- **Prompt:** Necesito localizar a los dos testigos del asesinato. El primero vive en la última casa de Northwestern Dr y la segunda se llama Annabel y vive en Franklin Ave. Dame las consultas SQL para encontrar a los dos utilizando la tabla person y explícame cada instrucción.
- **Respuesta relevante:** Se proporcionaron consultas para localizar a Morty Schapiro y Annabel Miller.
- **Cambios:** Utilicé las condiciones correspondientes a cada dirección y nombre.
- **Comprobación:** Ejecuté ambas consultas y comprobé que devolvían los testigos buscados.
- **Decisión propia:** Decidí buscar a los dos testigos por separado para entender mejor los filtros utilizados.

#### Prompt 2. Resumir técnicamente el paso 2

- **Prompt:** Hazme un resumen técnico de todo lo que hemos realizado hasta ahora en el paso 2 del ejercicio. Quiero que expliques las consultas utilizadas, las tablas consultadas, los resultados obtenidos y los comandos SQL que hemos aprendido.
- **Respuesta relevante:** Se resumieron las operaciones SQL utilizadas: WHERE, ORDER BY, LIMIT, LIKE y AND.
- **Cambios:** Organicé la información en el apartado de documentación del notebook.
- **Comprobación:** Revisé que el resumen coincidiera con las consultas ejecutadas.
- **Decisión propia:** Decidí documentar el proceso para poder explicar qué hacía cada consulta.

#### Prompt 3. Entender ORDER BY DESC

- **Prompt:** ¿Por qué hemos utilizado ORDER BY address_number DESC para encontrar al primer testigo de Northwestern Dr? Explícame qué significa DESC, qué diferencia hay con ASC y por qué necesitamos LIMIT 1.
- **Respuesta relevante:** Se explicó que DESC ordena los valores de mayor a menor, ASC de menor a mayor y LIMIT 1 devuelve únicamente el primer resultado.
- **Cambios:** No fue necesario modificar la consulta.
- **Comprobación:** Comprobé el resultado de la consulta ejecutada.
- **Decisión propia:** Decidí utilizar DESC porque necesitaba localizar el número de vivienda más alto.

#### Prompt 4. Consultar las declaraciones de los testigos

- **Prompt:** Ya he encontrado a Morty Schapiro y Annabel Miller y tengo sus identificadores. ¿Qué consultas SQL tengo que hacer para obtener sus declaraciones en la tabla interview? Explícame cómo utilizamos sus identificadores para encontrar la información.
- **Respuesta relevante:** Se explicó cómo consultar la tabla interview utilizando los identificadores de los testigos.
- **Cambios:** Introduje los identificadores obtenidos en las consultas.
- **Comprobación:** Ejecuté las consultas y revisé las declaraciones.
- **Decisión propia:** Decidí utilizar los identificadores para relacionar las personas con sus entrevistas.

#### Prompt 5. Investigar a los posibles sospechosos

- **Prompt:** He leído las declaraciones de Morty y Annabel. Morty dice que el sospechoso llevaba una bolsa del gimnasio Get Fit Now, tenía un número de socio que empezaba por 48Z y era miembro Gold. También recuerda que la matrícula del coche contenía H42W. ¿Qué consulta SQL debo realizar para encontrar a los posibles sospechosos?
- **Respuesta relevante:** Se explicó cómo buscar miembros Gold cuyo identificador comenzara por 48Z.
- **Cambios:** Adapté los filtros a la tabla get_fit_now_member.
- **Comprobación:** La consulta devolvió dos candidatos: Joe Germuska y Jeremy Bowers.
- **Decisión propia:** Decidí mantener a los dos candidatos hasta comprobar las demás pistas.


#### Prompt 6. Consultar la declaración de Jeremy Bowers

- **Prompt:** He identificado a Jeremy Bowers como sospechoso porque su matrícula coincide con la pista de Morty. Su identificador de persona es 67318. ¿Qué consulta SQL tengo que realizar para obtener su declaración en la tabla interview?
- **Respuesta relevante:** Se proporcionó una consulta para obtener la entrevista mediante person_id.
- **Cambios:** Introduje el identificador 67318 en el filtro WHERE.
- **Comprobación:** Ejecuté la consulta y obtuve la declaración de Jeremy.
- **Decisión propia:** Decidí leer su declaración antes de dar por terminada la investigación, porque podía contener nuevas pistas.

#### Prompt 7. Construir la consulta para encontrar al segundo culpable

- **Prompt:** Necesito una consulta SQL que relacione las tablas person, drivers_license y facebook_event_checkin para encontrar a la mujer que contrató a Jeremy Bowers. Quiero filtrar por sexo femenino, altura entre 65 y 67 pulgadas, pelo rojo, vehículo Tesla Model S y tres asistencias al evento SQL Symphony Concert durante diciembre de 2017. Utiliza JOIN, WHERE, BETWEEN, GROUP BY, COUNT y HAVING. Explícame cada parte de la consulta y la diferencia entre WHERE y HAVING para entender lo que estoy haciendo.
- **Respuesta relevante:** Se construyó una consulta que combinaba las tres tablas y agrupaba las asistencias por persona.
- **Cambios:** Adapté la consulta al modelo de datos y a las características indicadas en la entrevista.
- **Comprobación:** Ejecuté la consulta y obtuve un único resultado: Miranda Priestly.
- **Decisión propia:** Decidí utilizar GROUP BY y HAVING para comprobar que la persona había asistido exactamente tres veces al evento.

#### Prompt 8. Validar a los dos culpables

- **Prompt:** Ya he obtenido como resultado a Miranda Priestly y he identificado a Jeremy Bowers como el asesino. ¿Cómo utilizo la función comprobar() que aparece al principio del notebook para verificar los dos nombres? Explícame dónde debo escribirlos y qué resultado debería obtener si son correctos.
- **Respuesta relevante:** Se explicó cómo utilizar comprobar() para validar los nombres mediante la función proporcionada en el notebook.
- **Cambios:** Introduje los nombres de los dos sospechosos en llamadas independientes.
- **Comprobación:** La función debía devolver los mensajes de confirmación correspondientes a cada culpable.
- **Decisión propia:** Decidí utilizar la función de validación del ejercicio en lugar de dar por correcta la investigación únicamente por los resultados de las consultas.


### Parte II · Esquema SQL
### Restricciones del esquema SQL · Prompt 1

- **Objetivo:** Añadir restricciones a las columnas de las tablas del esquema SQL.
- **Prompt:** “¿Cómo es la fórmula para crear restricciones en una columna en SQL?”
- **Respuesta relevante:** Me respondió que la fórmula es con la palabra reservada `CHECK(condición)`.
- **Cambios:** Apliqué la sintaxis a las columnas de las tablas. Ejemplo: `"Cantidad" INTEGER NOT NULL CHECK(Cantidad > 0)`.
- **Comprobación:** Inserté un valor inválido y comprobé que la base de datos lo rechazaba.
- **Decisión propia:** Puse las restricciones que pedía el enunciado. Ejemplos: el precio no puede ser negativo, la cantidad tiene que ser mayor que 0, el nombre no puede quedar vacío, etc.

### Creación de la relación entre proveedores y piezas · Prompt 1

- **Objetivo:** Entender la relación entre proveedores y piezas para crearla yo mismo en el esquema.
- **Prompt:** “Explícame la relación que tiene entre proveedores y piezas.”
- **Respuesta relevante:** Me explicó que un proveedor puede suministrar muchas piezas y una pieza puede ser suministrada por varios proveedores, es decir, una relación de muchos a muchos que se resuelve con una tabla intermedia.
- **Cambios:** Con la explicación creé yo la relación en el esquema: una tabla intermedia con las claves foráneas de Proveedores y Piezas y una clave primaria compuesta.
- **Comprobación:** Ejecuté el script sin errores.
- **Decisión propia:** Decidí qué columnas llevaba la tabla intermedia y cuál era su clave primaria.

### Parte II · Datos sintéticos y tests

#### Generación de datos sintéticos con Faker · Prompt 1

- **Objetivo:** Conseguir que el archivo `generar_datos.py` crease la base de datos y generase los datos necesarios para el proyecto.
- **Prompt:** «¿Cómo puedo crear un script con Faker para generar datos e introducirlos en una base de datos SQLite?»
- **Respuesta relevante:** Me ayudó con la estructura del script y con la generación e inserción de datos mediante Faker y SQLite.
- **Cambios:** Utilicé el código como punto de partida y trabajé con él hasta conseguir que se ejecutase correctamente.
- **Comprobación:** Ejecuté el archivo y comprobé que se creaban las categorías, los proveedores, las 100 piezas y los 3.000 suministros.
- **Decisión propia:** Seguí las cantidades y condiciones establecidas en el enunciado y comprobé que los datos se generaban correctamente.

#### Solución de errores en el script · Prompt 2

- **Objetivo:** Resolver los problemas que aparecieron al ejecutar el script de generación de datos.
- **Prompt:** «¿Por qué me aparece este error al ejecutar el archivo y cómo puedo solucionarlo?»
- **Respuesta relevante:** Me ayudó a identificar errores relacionados con las rutas de los archivos, Faker y las variables utilizadas.
- **Cambios:** Fui aplicando las correcciones necesarias para conseguir que el script funcionase.
- **Comprobación:** Conseguí ejecutar el proceso completo y obtener el mensaje de finalización correcta.
- **Decisión propia:** Fui comprobando los errores y verificando que las modificaciones solucionaban los problemas.

#### Tests de calidad · Prompt 3

- **Objetivo:** Comprobar que los datos generados no contenían errores.
- **Prompt:** «¿Cómo puedo ejecutar los tests de calidad desde el notebook y comprobar sus resultados?»
- **Respuesta relevante:** Me orientó sobre cómo ejecutar las consultas SQL y mostrar el número de filas devueltas.
- **Cambios:** Ejecuté los tests del archivo `02_tests_calidad.sql` desde el notebook.
- **Comprobación:** Los 14 tests devolvieron 0 filas, por lo que no se encontraron errores.
- **Decisión propia:** Comprobé los resultados de todos los tests para verificar la calidad de los datos.

#### Consultas de análisis SQL · Prompt 4

- **Objetivo:** Realizar consultas que demostrasen que el modelo de datos funcionaba correctamente.
- **Prompt:** «¿Cómo puedo hacer consultas SQL para analizar los datos de las diferentes tablas?»
- **Respuesta relevante:** Me ayudó a comprender cómo utilizar consultas con `JOIN`, `GROUP BY`, `ORDER BY` y `LIMIT`.
- **Cambios:** Realicé consultas para analizar las unidades suministradas por categoría, los proveedores con más entregas y las últimas entregas registradas.
- **Comprobación:** Ejecuté las consultas y revisé que devolvieran resultados.
- **Decisión propia:** Elegí qué información quería mostrar y qué consultas utilizar para demostrar el funcionamiento del modelo.

### Parte III · Prompt 1

- **Objetivo:** cargar los datos en BigQuery. En la Parte II usamos otros nombres (`proveedor_pieza`, `CodigoPieza`) y la celda del notebook no funcionaba tal cual.
- **Prompt:** «y el profe no dira nada? es raro no?» (sobre cambiar la celda de carga)
- **Respuesta relevante:** dos opciones, traducir los nombres al cargar o rehacer la base de datos de la Parte II.
- **Cambios:** el código se quedó igual, pero pedimos comentarios más cortos.
- **Comprobación:** las filas coinciden con SQLite y los 8 tests de calidad dan 0 filas.
- **Decisión propia:** traducir al cargar, para no rehacer la Parte II.
