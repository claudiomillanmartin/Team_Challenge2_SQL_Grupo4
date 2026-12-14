--Un fichero `sql/02_tests_calidad.sql` con consultas que tienen que devolver 0 filas si los datos están bien. Como mínimo:
-- Tests de calidad en SQLite: todas las consultas deben devolver 0 filas si los datos están bien.

-- Claves primarias duplicadas.
SELECT id_suministro AS codigo, COUNT(*) AS cod_repetido
FROM suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_pieza AS codigo, COUNT(*) AS cod_repetido
FROM piezas
GROUP BY codigo_pieza
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_proveedor AS codigo, COUNT(*) AS cod_repetido
FROM proveedores
GROUP BY codigo_proveedor
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_ciudad AS codigo, COUNT(*) AS cod_repetido
FROM ciudades
GROUP BY codigo_ciudad
HAVING COUNT(*) > 1

UNION ALL

SELECT codigo_categoria AS codigo, COUNT(*) AS cod_repetido
FROM categorias
GROUP BY codigo_categoria
HAVING COUNT(*) > 1;

-- Campos que no pueden estar vacíos.
SELECT 'categorias' AS tabla, codigo_categoria AS id, 'nombre vacío' AS error
FROM categorias
WHERE nombre IS NULL OR TRIM(nombre) = ''

UNION ALL

SELECT 'ciudades' AS tabla, codigo_ciudad AS id, 'nombre o provincia vacía' AS error
FROM ciudades
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR provincia IS NULL OR TRIM(provincia) = ''

UNION ALL

SELECT 'proveedores' AS tabla, codigo_proveedor AS id, 'nombre, direccion o codigo_ciudad vacío' AS error
FROM proveedores
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR direccion IS NULL OR TRIM(direccion) = ''
   OR codigo_ciudad IS NULL OR TRIM(codigo_ciudad) = ''

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, 'nombre, color, precio o codigo_categoria vacío' AS error
FROM piezas
WHERE nombre IS NULL OR TRIM(nombre) = ''
   OR color IS NULL OR TRIM(color) = ''
   OR precio IS NULL
   OR codigo_categoria IS NULL OR TRIM(codigo_categoria) = ''

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, 'codigo_proveedor, codigo_pieza, cantidad o fecha vacía' AS error
FROM suministros
WHERE codigo_proveedor IS NULL OR TRIM(codigo_proveedor) = ''
   OR codigo_pieza IS NULL OR TRIM(codigo_pieza) = ''
   OR cantidad IS NULL
   OR fecha IS NULL OR TRIM(fecha) = '';

-- Claves foráneas huérfanas.
SELECT 'suministros' AS tabla, id_suministro AS id, codigo_proveedor AS fk_huerfana
FROM suministros
WHERE codigo_proveedor NOT IN (SELECT codigo_proveedor FROM proveedores)

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, codigo_pieza AS fk_huerfana
FROM suministros
WHERE codigo_pieza NOT IN (SELECT codigo_pieza FROM piezas)

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, codigo_categoria AS fk_huerfana
FROM piezas
WHERE codigo_categoria NOT IN (SELECT codigo_categoria FROM categorias)

UNION ALL

SELECT 'proveedores' AS tabla, codigo_proveedor AS id, codigo_ciudad AS fk_huerfana
FROM proveedores
WHERE codigo_ciudad NOT IN (SELECT codigo_ciudad FROM ciudades);

-- Valores imposibles: cantidades no positivas, precios negativos, fechas futuras, ciudades en varias provincias.
SELECT 'suministros' AS tabla, id_suministro AS id, 'cantidad no positiva' AS error
FROM suministros
WHERE cantidad <= 0

UNION ALL

SELECT 'piezas' AS tabla, codigo_pieza AS id, 'precio negativo o cero' AS error
FROM piezas
WHERE precio <= 0

UNION ALL

SELECT 'suministros' AS tabla, id_suministro AS id, 'fecha futura' AS error
FROM suministros
WHERE DATE(fecha) > DATE('now')

UNION ALL

SELECT 'ciudades' AS tabla, nombre AS id, 'ciudad en más de una provincia' AS error
FROM ciudades
GROUP BY nombre
HAVING COUNT(DISTINCT provincia) > 1;