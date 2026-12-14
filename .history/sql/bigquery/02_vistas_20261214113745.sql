-- Vista 1: una fila por lote, con todo el contexto
CREATE OR REPLACE VIEW shoppy.vw_suministros_detalle AS
SELECT
  s.id_suministro,
  s.fecha,
  DATE_TRUNC(s.fecha, MONTH) AS mes,
  pr.codigo_proveedor AS id_proveedor,
  pr.nombre AS proveedor,
  c.nombre AS ciudad,
  c.provincia,
  p.codigo_pieza AS id_pieza,
  p.nombre AS pieza,
  p.color,
  cat.nombre AS categoria,
  s.cantidad,
  p.precio,
  s.cantidad * p.precio AS importe
FROM shoppy.suministros AS s
JOIN shoppy.proveedores AS pr ON s.codigo_proveedor = pr.codigo_proveedor
JOIN shoppy.ciudades AS c ON pr.codigo_ciudad = c.codigo_ciudad
JOIN shoppy.piezas AS p ON s.codigo_pieza = p.codigo_pieza
JOIN shoppy.categorias AS cat ON p.codigo_categoria = cat.codigo_categoria;

-- Vista 2: una fila por proveedor y mes (construida sobre la vista 1)
CREATE OR REPLACE VIEW shoppy.vw_resumen_mensual_proveedor AS
SELECT
  mes,
  id_proveedor,
  ANY_VALUE(proveedor) AS proveedor,
  COUNT(*) AS lotes,
  SUM(cantidad) AS unidades,
  SUM(importe) AS importe
FROM shoppy.vw_suministros_detalle
GROUP BY mes, id_proveedor;

-- Vista 3: piezas que solo nos sirve un proveedor (construida sobre la vista 1)
CREATE OR REPLACE VIEW shoppy.vw_riesgo_proveedor_unico AS
SELECT
  id_pieza,
  ANY_VALUE(pieza) AS pieza,
  ANY_VALUE(categoria) AS categoria,
  ANY_VALUE(proveedor) AS unico_proveedor,
  SUM(cantidad) AS unidades_totales,
  MAX(fecha) AS ultimo_suministro
FROM shoppy.vw_suministros_detalle
GROUP BY id_pieza
HAVING COUNT(DISTINCT id_proveedor) = 1;