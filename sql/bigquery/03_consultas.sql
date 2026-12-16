-- 1. Los 5 proveedores con más importe en 2025
SELECT proveedor, SUM(importe) AS importe_2025
FROM shoppy.vw_resumen_mensual_proveedor
WHERE EXTRACT(YEAR FROM mes) = 2025
GROUP BY id_proveedor, proveedor
ORDER BY importe_2025 DESC
LIMIT 5;

-- 2. Unidades por categoría y año
SELECT categoria, EXTRACT(YEAR FROM fecha) AS anio, SUM(cantidad) AS unidades
FROM shoppy.vw_suministros_detalle
GROUP BY categoria, anio
ORDER BY categoria, anio;

-- 3. Las 10 piezas de riesgo con más unidades
SELECT pieza, categoria, unico_proveedor, unidades_totales
FROM shoppy.vw_riesgo_proveedor_unico
ORDER BY unidades_totales DESC
LIMIT 10;

-- 4. Las 10 piezas con más días sin suministro a 30-11-2026
SELECT
  pieza,
  MAX(fecha) AS ultimo_suministro,
  DATE_DIFF(DATE '2026-11-30', MAX(fecha), DAY) AS dias_sin_suministro
FROM shoppy.vw_suministros_detalle
WHERE fecha <= DATE '2026-11-30'
GROUP BY id_pieza, pieza
ORDER BY dias_sin_suministro DESC
LIMIT 10;

-- 5. El proveedor con más importe de cada categoría
SELECT categoria, proveedor, SUM(importe) AS importe_total
FROM shoppy.vw_suministros_detalle
GROUP BY categoria, id_proveedor, proveedor
QUALIFY ROW_NUMBER() OVER (PARTITION BY categoria ORDER BY SUM(importe) DESC) = 1
ORDER BY importe_total DESC;
