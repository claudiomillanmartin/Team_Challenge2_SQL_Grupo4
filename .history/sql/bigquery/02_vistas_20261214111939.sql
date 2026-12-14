-- Tests de calidad en BigQuery: las consultas de claves, vacíos, huérfanas e imposibles deben devolver 0 filas.

-- Claves primarias duplicadas.
SELECT id_suministro AS codigo, COUNT(*) AS cod_repetido
FROM shoppy.suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_pieza AS codigo, COUNT(*) AS cod_repetido
FROM shoppy.piezas
GROUP BY codigo_pieza
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_proveedor AS codigo, COUNT(*) AS cod_repetido
FROM shoppy.proveedores
GROUP BY codigo_proveedor
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_ciudad AS codigo, COUNT(*) AS cod_repetido
FROM shoppy.ciudades
GROUP BY codigo_ciudad
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_categoria AS codigo, COUNT(*) AS cod_repetido
FROM shoppy.categorias
GROUP BY codigo_categoria
HAVING COUNT(*) > 1;

-- Campos que no pueden estar vacíos.
SELECT 'categorias' AS tabla, codigo_categoria AS id, 'nombre vacío' AS error
FROM shoppy.categorias
WHERE nombre IS NULL OR TRIM(nombre) = ''

UNION ALL

SELECT 'ciudades' AS tabla, codigo_ciudad AS id, 'nombre o provincia vacía' AS error
FROM shoppy.ciudades
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR provincia IS NULL OR TRIM(provincia) = ''

UNION ALL

SELECT 'proveedores' AS tabla, codigo_proveedor AS id, 'nombre, direccion o codigo_ciudad vacío' AS error
FROM shoppy.proveedores
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR direccion IS NULL OR TRIM(direccion) = ''
   OR codigo_ciudad IS NULL OR TRIM(codigo_ciudad) = ''

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, 'nombre, color, precio o codigo_categoria vacío' AS error
FROM shoppy.piezas
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR color IS NULL OR TRIM(color) = ''
   OR precio IS NULL
   OR codigo_categoria IS NULL OR TRIM(codigo_categoria) = ''

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, 'codigo_proveedor, codigo_pieza, cantidad o fecha vacía' AS error
FROM shoppy.suministros
WHERE codigo_proveedor IS NULL OR TRIM(codigo_proveedor) = ''
   OR codigo_pieza IS NULL OR TRIM(codigo_pieza) = ''
   OR cantidad IS NULL
   OR fecha IS NULL;

-- Claves foráneas huérfanas.
SELECT 'suministros' AS tabla, id_suministro AS id, codigo_proveedor AS fk_huerfana
FROM shoppy.suministros
WHERE codigo_proveedor NOT IN (SELECT codigo_proveedor FROM shoppy.proveedores)

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, codigo_pieza AS fk_huerfana
FROM shoppy.suministros
WHERE codigo_pieza NOT IN (SELECT codigo_pieza FROM shoppy.piezas)

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, codigo_categoria AS fk_huerfana
FROM shoppy.piezas
WHERE codigo_categoria NOT IN (SELECT codigo_categoria FROM shoppy.categorias)

UNION ALL

SELECT 'proveedores' AS tabla, codigo_proveedor AS id, codigo_ciudad AS fk_huerfana
FROM shoppy.proveedores
WHERE codigo_ciudad NOT IN (SELECT codigo_ciudad FROM shoppy.ciudades);

-- Valores imposibles: cantidades no positivas, precios negativos, fechas futuras, ciudades en varias provincias.
SELECT 'suministros' AS tabla, id_suministro AS id, 'cantidad no positiva' AS error
FROM shoppy.suministros
WHERE cantidad <= 0

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, 'precio negativo o cero' AS error
FROM shoppy.piezas
WHERE precio <= 0

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, 'fecha futura' AS error
FROM shoppy.suministros
WHERE fecha > CURRENT_DATE()

UNION ALL

SELECT 'ciudades' AS tabla, nombre AS id, 'ciudad en más de una provincia' AS error
FROM shoppy.ciudades
GROUP BY nombre
HAVING COUNT(DISTINCT provincia) > 1;

-- Cuadre de filas: BigQuery frente a las filas de SQLite. Aquí no se espera 0 filas, sino ver que cuadran.
SELECT tabla, filas_sqlite, filas_bigquery, filas_sqlite = filas_bigquery AS cuadra
FROM (
  SELECT 'categorias' AS tabla, 6 AS filas_sqlite, (SELECT COUNT(*) FROM shoppy.categorias) AS filas_bigquery
  UNION ALL
  SELECT 'ciudades', 100, (SELECT COUNT(*) FROM shoppy.ciudades)
  UNION ALL
  SELECT 'proveedores', 30, (SELECT COUNT(*) FROM shoppy.proveedores)
  UNION ALL
  SELECT 'piezas', 100, (SELECT COUNT(*) FROM shoppy.piezas)
  UNION ALL
  SELECT 'suministros', 3000, (SELECT COUNT(*) FROM shoppy.suministros)
);