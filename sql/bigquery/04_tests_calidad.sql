-- Tests de calidad en BigQuery. Todos tienen que devolver 0 filas.

-- 1. CLAVES PRIMARIAS DUPLICADAS
-- Agrupa por la clave y se queda con las que aparecen más de una vez

SELECT 'pk_categorias' AS test, id_categoria, COUNT(*) AS veces
FROM shoppy.categorias
GROUP BY id_categoria
HAVING COUNT(*) > 1;

SELECT 'pk_proveedores' AS test, id_proveedor, COUNT(*) AS veces
FROM shoppy.proveedores
GROUP BY id_proveedor
HAVING COUNT(*) > 1;

SELECT 'pk_piezas' AS test, id_pieza, COUNT(*) AS veces
FROM shoppy.piezas
GROUP BY id_pieza
HAVING COUNT(*) > 1;

SELECT 'pk_suministros' AS test, id_suministro, COUNT(*) AS veces
FROM shoppy.suministros
GROUP BY id_suministro
HAVING COUNT(*) > 1;


-- 2. CLAVES FORÁNEAS HUÉRFANAS
-- Une con la otra tabla y se queda con las filas que no encuentran pareja

SELECT 'fk_piezas_categoria' AS test, p.id_pieza, p.id_categoria
FROM shoppy.piezas AS p
LEFT JOIN shoppy.categorias AS c ON p.id_categoria = c.id_categoria
WHERE c.id_categoria IS NULL;

SELECT 'fk_suministros_proveedor' AS test, s.id_suministro, s.id_proveedor
FROM shoppy.suministros AS s
LEFT JOIN shoppy.proveedores AS pr ON s.id_proveedor = pr.id_proveedor
WHERE pr.id_proveedor IS NULL;

SELECT 'fk_suministros_pieza' AS test, s.id_suministro, s.id_pieza
FROM shoppy.suministros AS s
LEFT JOIN shoppy.piezas AS p ON s.id_pieza = p.id_pieza
WHERE p.id_pieza IS NULL;


-- 3. CUADRE CON SQLITE
-- Compara las filas de cada tabla con las que hay en data/shoppy.db

SELECT 'cuadre_filas' AS test, tabla, filas, esperadas
FROM (
  SELECT 'categorias' AS tabla, COUNT(*) AS filas, 6 AS esperadas FROM shoppy.categorias
  UNION ALL
  SELECT 'proveedores', COUNT(*), 30 FROM shoppy.proveedores
  UNION ALL
  SELECT 'piezas', COUNT(*), 100 FROM shoppy.piezas
  UNION ALL
  SELECT 'suministros', COUNT(*), 3000 FROM shoppy.suministros
)
WHERE filas <> esperadas;
