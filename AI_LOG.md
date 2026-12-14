# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

Este registro no cuenta para la nota. Sirve para ver dónde vais solos y dónde os apoyáis. Si no habéis usado IA en una parte, dejad el nivel en 0: también es un dato útil.

**Grupo:** Luz María Chaves, Adrián Sánchez, Claudio Millán Martín, Rocío de Moya García

**Herramientas usadas:** ChatGPT, Claude, Gemini

> El repositorio es público: no pongáis datos personales, IDs de proyecto ni contraseñas en los prompts que copiéis aquí.

## Resumen por parte

Niveles: **0** sin IA · **1** consulta puntual, el trabajo es nuestro · **2** la IA escribe partes y las adaptamos · **3** casi todo lo escribe la IA

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podríais repetir sin IA? (sí / en parte / no) |
|---|---|---|---|---|
| I · Murder Mystery | Luz María Chaves | 0 | 0 | sí |
| II · Diseño del modelo | Adrián Sánchez | 1 | 4 | sí |
| II · Esquema SQL | Adrián Sánchez | 0 | 0 | sí |
| II · Datos sintéticos y tests | Rocío de Moya García/Claudio Millán Martín | 2 | 6 | en parte |
| III · BigQuery | Claudio Millán Martín | 1 | 2 | en parte |

## Registro de prompts

### Parte X · Prompt 1

### Diseño del modelo · Prompt 1

- **Objetivo:** conocer la sintaxis que utiliza dbdiagram.io para representar visualmente una base de datos.
- **Prompt:** «Dame la estructura que pide dbdiagram.io para crear mi diagrama de BBDD».
- **Respuesta relevante:** explicación de DBML: creación de tablas (`Table`), definición de columnas y tipos de datos, claves primarias (`primary key`), restricciones (`not null`, `unique`, `increment`, `default`) y relaciones entre tablas (`Ref`).
- **Cambios:** adaptamos los ejemplos a las tablas, columnas y relaciones reales del proyecto.
- **Comprobación:** revisamos que las relaciones y las claves primarias y foráneas del diagrama coincidieran con el esquema SQL.
- **Decisión propia:** definir las tablas y relaciones según los requisitos del proyecto; los ejemplos de sintaxis sirvieron como guía, no como diseño definitivo.

### Diseño del modelo · Prompt 2

- **Objetivo:** entender cómo organizar HTML y CSS para dar formato a contenido Markdown en Jupyter Notebook.
- **Prompt:** «Haciendo un Markdown con HTML, ¿el CSS se introduce dentro del div y luego dentro de cada etiqueta específica, por ejemplo p?»
- **Respuesta relevante:** tres formas de aplicar estilos: una etiqueta `style` con selectores CSS, el atributo `style` en cada etiqueta y clases reutilizables con `class`.
- **Cambios:** elegimos la opción que mantiene los estilos organizados y evita repetirlos en cada elemento.
- **Comprobación:** visualizamos el resultado en una celda Markdown de Jupyter Notebook y comprobamos que los estilos se aplicaban a los elementos previstos.
- **Decisión propia:** usar `style` y clases cuando se reutilizan estilos; reservar el estilo inline para ajustes puntuales.

### Diseño del modelo · Prompt 3

- **Objetivo:** saber cómo destacar palabras o fragmentos cortos dentro del texto.
- **Prompt:** «¿Cómo se remarcaba una palabra para que aparezca en un cuadrito?»
- **Respuesta relevante:** en Markdown se usan comillas invertidas (backticks) antes y después de la palabra; en HTML también se puede usar `<code>` o un `<span>` con CSS.
- **Cambios:** aplicamos el formato de código a nombres de campos, tablas, funciones o fragmentos técnicos para distinguirlos del texto normal.
- **Comprobación:** revisamos el resultado en la vista renderizada de Markdown.
- **Decisión propia:** backticks para elementos técnicos y HTML/CSS solo para etiquetas visuales personalizadas.

### Diseño del modelo · Prompt 4

- **Objetivo:** evitar que un bloque de contenido Markdown ocupe todo el ancho disponible y mejorar su presentación.
- **Prompt:** «El Markdown me coge todo el ancho a la derecha, ¿se puede cambiar en Jupyter Notebooks?»
- **Respuesta relevante:** envolver el contenido en un `div` y limitarlo con `max-width`, usar `margin: 0 auto` para centrarlo y `padding` para el espacio interior.
- **Cambios:** ajustamos el ancho máximo y los márgenes según el contenido y el aspecto deseado.
- **Comprobación:** revisamos en Jupyter Notebook que el bloque quedara centrado, que el texto no se desbordara y que siguiera siendo legible.
- **Decisión propia:** elegir el ancho y el espaciado finales según la legibilidad del notebook.

### Datos sintéticos y tests · Prompt 1

- **Objetivo:** identificar los métodos de `Faker` más adecuados para rellenar cada tabla del diagrama relacional (provincias, ciudades, proveedores, piezas, suministros).
- **Prompt:** le pasamos el esquema de la base de datos y le pedimos los métodos `fake` disponibles para rellenar las tablas.
- **Respuesta relevante:** listado de métodos agrupados por tipo de dato: ubicación (`fake.state()`, `fake.city()`, `fake.street_address()`, `fake.postcode()`), empresas y textos (`fake.company()`, `fake.word()`, `fake.sentence()`), fechas (`fake.date_between(start_date="-1y", end_date="today").isoformat()`), números (`fake.random_int()`, `fake.pyfloat()`) y el modificador `fake.unique()` para evitar duplicados.
- **Cambios:** cambiamos el rango de fechas de `"-1y"` a `"-2y"` para cumplir el requisito de dos años de histórico del enunciado, y descartamos los métodos genéricos de texto y ubicación donde hacía falta coherencia semántica o geográfica.
- **Comprobación:** ejecutamos el script verificando que los tipos de datos (enteros, decimales, fechas en formato ISO `YYYY-MM-DD`) y la unicidad de nombres de empresa funcionaban sin errores.
- **Decisión propia:** usar `Faker("es_ES")` con semillas fijas (`Faker.seed(88)` y `random.seed(88)`) para garantizar reproducibilidad y contexto español, manteniendo `Faker` solo para proveedores, cantidades, precios y fechas.

### Datos sintéticos y tests · Prompt 2

- **Objetivo:** obtener un método en Python para formatear los códigos de clave primaria con ceros a la izquierda siguiendo el patrón `AAA####` (ej. `CAT0001`).
- **Prompt:** preguntamos por un método en Python para rellenar un número con ceros a la izquierda hasta completar una longitud fija.
- **Respuesta relevante:** el método de cadenas `.zfill(4)` aplicado sobre el número convertido a `str`.
- **Cambios:** ninguno en el método; lo encapsulamos en una función propia `crear_codigo(tabla, num, prefijo=None)`.
- **Comprobación:** probamos la función generando los códigos iniciales de cada tabla y comprobando que mantenían exactamente 7 caracteres.
- **Decisión propia:** diseñar `crear_codigo()` para generar secuencialmente las claves primarias, tomando por defecto las tres primeras letras de cada tabla en mayúsculas, de modo que nunca haya claves duplicadas.

### Datos sintéticos y tests · Prompt 3

- **Objetivo:** conseguir listas realistas de categorías y piezas de componentes electrónicos, ya que los textos aleatorios de `Faker` (`fake.word()`, `fake.sentence()`) no son coherentes para este dominio.
- **Prompt:** «Dame una lista de 6 categorías de componentes electrónicos, y otra lista de 100 piezas de componentes electrónicos».
- **Respuesta relevante:** dos listas separadas: 6 categorías temáticas (inspiradas en *Regreso al Futuro*, como «1,21 gigavatios» o «Circuitos del tiempo») y 100 nombres técnicos de componentes electrónicos reales.
- **Cambios:** pedimos después que estructurara ambos datos en un único diccionario (`catalogo`), con cada categoría como clave y su lista de piezas como valor.
- **Comprobación:** contamos los elementos del diccionario (17 × 4 + 16 × 2 = 100 piezas exactas) y lo cruzamos con `mapa_categorias` para verificar que todas las claves coincidían.
- **Decisión propia:** agrupar las piezas por categoría en un diccionario en lugar de dos listas sueltas, para garantizar coherencia entre cada pieza y su categoría, y añadir una paleta propia de 10 colores y un rango de precios de `0.50` a `35.00`.

### Datos sintéticos y tests · Prompt 4

- **Objetivo:** garantizar la coherencia geográfica exigida en el enunciado (que cada ciudad pertenezca siempre a su provincia real) en lugar de combinar `fake.city()` y `fake.state()` al azar.
- **Prompt:** le enseñamos la lista de las 50 provincias españolas y le pedimos: «Asigna cada ciudad a su provincia correspondiente generando un diccionario con la correspondencia entre esas ciudades y su provincia».
- **Respuesta relevante:** un diccionario `ciudades_base` con las 50 provincias como claves y listas de sus municipios reales como valores (más de 100 ciudades).
- **Cambios:** ninguno sobre el diccionario; lo recorremos con bucles anidados para asignar códigos secuenciales.
- **Comprobación:** revisión manual de las correspondencias provincia-ciudad y validación en `sql/02_tests_calidad.sql`, comprobando que ninguna ciudad aparece asociada a más de una provincia (`COUNT(DISTINCT provincia) > 1`).
- **Decisión propia:** sustituir la generación aleatoria de ubicaciones de `Faker` por este diccionario controlado y limitar el bucle a `num_ciudades = 100` para cumplir el mínimo exacto con datos 100 % reales.

### Datos sintéticos y tests · Prompt 5

- **Objetivo:** crear la base de datos SQLite desde `generar_datos.py` y comprobar que el script la genera correctamente.
- **Prompt:** «Prompt para crear base de datos desde el archivo generar_datos.py, revisa e indica si va a crear la base.»
- **Respuesta relevante:** la IA recomendó añadir al final del script un bloque que crea la base desde cero: crea la carpeta `data`, borra `data/shoppy.db` si existe, ejecuta `sql/01_esquema.sql` con `executescript` e inserta los datos de cada tabla con `executemany`.
- **Cambios:** modificamos `generar_datos.py` incorporando el bloque recomendado.
- **Comprobación:** ejecutamos el archivo desde VS Code y la base de datos se creó correctamente.

### Datos sintéticos y tests · Prompt 6

- **Objetivo:** corregir el error que daba el test de calidad.
- **Prompt:** «Al ejecutar el test de calidad me da el siguiente error.»
- **Respuesta relevante:** faltaba el `;` al final del primer bloque (claves duplicadas), lo que provocaba el error `Expected end of input but got keyword SELECT`; además, los nombres de columnas del test no coincidían con los de las tablas (`cod_suministro`, `cod_pieza`, `cod_proveedor`, `cod_ciudad` y `cod_categoria` pasan a `id_suministro`, `codigo_pieza`, `codigo_proveedor`, `codigo_ciudad` y `codigo_categoria`; en los demás bloques, `codigo_suministro` pasa a `id_suministro`).
- **Cambios:** aplicamos las correcciones de `;` y de nombres de columnas en `sql/02_tests_calidad.sql`.
- **Comprobación:** el error dejó de aparecer al volver a ejecutar el test de calidad.

### BigQuery · Prompt 1

- **Objetivo:** resolver el error al ejecutar la celda de carga de datos en BigQuery.
- **Prompt:** «Al ejecutar la celda de carga de datos me da este error» (con captura del error).
- **Respuesta relevante:** el error era *Rescaling Decimal value would cause data loss*. La carga de `categorias`, `ciudades` y `proveedores` iba bien y fallaba en `piezas`: los precios tenían demasiados decimales. `NUMERIC` de BigQuery admite como máximo 9, y `pyfloat` de Faker, con `min_value` y `max_value`, puede generar números como 12.34567891234 sin redondear. La solución es arreglarlo en el origen: (1) redondear el precio en `generar_datos.py`, (2) volver a generar la base de datos, (3) vaciar las tablas de BigQuery y (4) volver a ejecutar la celda de carga.
- **Cambios:** aplicamos los cuatro pasos recomendados.
- **Comprobación:** los datos se cargaron sin el error anterior.

### BigQuery · Prompt 2

- **Objetivo:** revisar `02_vistas.sql` y `03_consultas.sql` para comprobar si cumplen los requisitos del enunciado.
- **Prompt:** «Revisión de los archivos 02_vistas y 03_consultas.sql para comprobar si cumplen con los requisitos del enunciado.»
- **Respuesta relevante:** (1) cómo crear las vistas con `CREATE OR REPLACE VIEW`, con un ejemplo; (2) para las fechas en las vistas, usar `DATE_TRUNC(fecha, MONTH)`; (3) en las consultas, BigQuery no permite `SUM(importe)` dentro del `ORDER BY` de una función de ventana, así que se calcula primero la suma en una subconsulta y se ordena después por esa columna.
- **Cambios:** aplicamos las tres recomendaciones en los archivos de vistas y consultas.
- **Comprobación:** ejecutamos ambos archivos con los cambios y comprobamos que funcionaban.
