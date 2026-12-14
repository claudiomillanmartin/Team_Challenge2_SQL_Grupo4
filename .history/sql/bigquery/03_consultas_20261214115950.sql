-- 1. Los cinco proveedores con más importe suministrado en 2025
SELECT id_proveedor, ANY_VALUE(proveedor) AS proveedor, SUM(importe) AS importe_2025
FROM shoppy.vw_resumen_mensual_proveedor
WHERE mes >= DATE '2025-01-01' AND mes < DATE '2026-01-01'
GROUP BY id_proveedor
ORDER BY importe_2025 DESC
LIMIT 5;

-- 2. Unidades suministradas por categoría y año
SELECT categoria, EXTRACT(YEAR FROM fecha) AS anio, SUM(cantidad) AS unidades
FROM shoppy.vw_suministros_detalle
GROUP BY categoria, anio
ORDER BY anio, categoria;

-- 3. Las diez piezas de riesgo con más unidades
SELECT id_pieza, pieza, categoria, unico_proveedor, unidades_totales
FROM shoppy.vw_riesgo_proveedor_unico
ORDER BY unidades_totales DESC
LIMIT 10;

-- 4. Las diez piezas con más días sin recibir suministro, a 30 de noviembre de 2026
SELECT id_pieza, ANY_VALUE(pieza) AS pieza, MAX(fecha) AS ultimo_suministro,
       DATE_DIFF(DATE '2026-11-30', MAX(fecha), DAY) AS dias_sin_suministro
FROM shoppy.vw_suministros_detalle
WHERE fecha <= DATE '2026-11-30'
GROUP BY id_pieza
ORDER BY dias_sin_suministro DESC
LIMIT 10;

-- 5. Proveedor principal (más importe) de cada categoría
-- 5. Proveedor principal (más importe) de cada categoría
SELECT categoria, id_proveedor, proveedor, importe
FROM (
  SELECT categoria, id_proveedor, ANY_VALUE(proveedor) AS proveedor, SUM(importe) AS importe
  FROM shoppy.vw_suministros_detalle
  GROUP BY categoria, id_proveedor
)
WHERE TRUE
QUALIFY ROW_NUMBER() OVER (PARTITION BY categoria ORDER BY importe DESC) = 1
ORDER BY categoria;