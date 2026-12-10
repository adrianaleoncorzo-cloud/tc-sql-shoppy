-- 1. comprobar proveedores duplicados
SELECT CodigoProveedor, COUNT(*)
FROM proveedores
GROUP BY CodigoProveedor
HAVING COUNT(*) > 1;
-- 2. Comprobar categorías duplicadas
SELECT CodigoCategoria, COUNT(*)
FROM categorias
GROUP BY CodigoCategoria
HAVING COUNT(*) > 1;

-- 3. Comprobar piezas duplicadas
SELECT CodigoPieza, COUNT(*)
FROM piezas
GROUP BY CodigoPieza
HAVING COUNT(*) > 1;

-- 4. Comprobar nombres vacíos o nulos
SELECT *
FROM proveedores
WHERE Nombre IS NULL OR TRIM(Nombre) = '';

-- 5. Comprobar piezas con precios negativos
SELECT *
FROM piezas
WHERE Precio < 0;

-- 6. Comprobar cantidades incorrectas
SELECT *
FROM proveedor_pieza
WHERE Cantidad <= 0;

-- 7. Comprobar piezas sin categoría válida
SELECT p.*
FROM piezas p
LEFT JOIN categorias c
ON p.CodigoCategoria = c.CodigoCategoria
WHERE c.CodigoCategoria IS NULL;

-- 8. Comprobar suministros sin proveedor
SELECT pp.*
FROM proveedor_pieza pp
LEFT JOIN proveedores p
ON pp.CodigoProveedor = p.CodigoProveedor
WHERE p.CodigoProveedor IS NULL;

-- 9. Comprobar suministros sin pieza
SELECT pp.*
FROM proveedor_pieza pp
LEFT JOIN piezas p
ON pp.CodigoPieza = p.CodigoPieza
WHERE p.CodigoPieza IS NULL;

-- 10. Comprobar fechas futuras
SELECT *
FROM proveedor_pieza
WHERE date(Fecha) > date('now');

-- 11. Comprobar fechas no válidas
SELECT *
FROM proveedor_pieza
WHERE date(Fecha) IS NULL;