--Un fichero `sql/02_tests_calidad.sql` con consultas que tienen que devolver 0 filas si los datos están bien. Como mínimo:

-- Claves primarias duplicadas.
SELECT cod_suministro AS codigo, COUNT(*) AS cod_repetido
FROM suministros
GROUP BY cod_suministro
HAVING COUNT(*) > 1

UNION ALL

SELECT cod_pieza AS codigo, COUNT(*) AS cod_repetido
FROM piezas
GROUP BY cod_pieza
HAVING COUNT(*) > 1

UNION ALL

SELECT cod_proveedor AS codigo, COUNT(*) AS cod_repetido
FROM proveedores
GROUP BY cod_proveedor
HAVING COUNT(*) > 1

UNION ALL

SELECT cod_ciudad AS codigo, COUNT(*) AS cod_repetido
FROM ciudades
GROUP BY cod_ciudad
HAVING COUNT(*) > 1

UNION ALL

SELECT cod_categoria AS codigo, COUNT(*) AS cod_repetido
FROM categorias
GROUP BY cod_categorias
HAVING COUNT(*) > 1

-- Campos que no pueden estar vacíos.


-- Claves foráneas huérfanas: suministros de un proveedor o de una pieza que no existe.


-- Valores imposibles: cantidades no positivas, precios negativos, fechas futuras.
