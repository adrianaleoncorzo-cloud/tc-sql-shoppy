--comprobar proveedores duplicados
SELECT CodigoProveedor, COUNT(*)
FROM proveedores
GROUP BY CodigoProveedor
HAVING COUNT(*) > 1;
--Comprobar categorías duplicadas
SELECT CodigoCategoria, COUNT(*)
FROM categorias
GROUP BY CodigoCategoria
HAVING COUNT(*) > 1;

--Comprobar piezas duplicadas
SELECT CodigoPieza, COUNT(*)
FROM piezas
GROUP BY CodigoPieza
HAVING COUNT(*) > 1;

--Comprobar nombres vacíos o nulos
SELECT *
FROM proveedores
WHERE Nombre IS NULL OR TRIM(Nombre) = '';

--Comprobar piezas con precios negativos
SELECT *
FROM piezas
WHERE Precio < 0;

--Comprobar cantidades incorrectas
SELECT *
FROM proveedor_pieza
WHERE Cantidad <= 0;

--Comprobar piezas sin categoría válida
SELECT p.*
FROM piezas p
LEFT JOIN categorias c
ON p.CodigoCategoria = c.CodigoCategoria
WHERE c.CodigoCategoria IS NULL;

--Comprobar suministros sin proveedor
SELECT pp.*
FROM proveedor_pieza pp
LEFT JOIN proveedores p
ON pp.CodigoProveedor = p.CodigoProveedor
WHERE p.CodigoProveedor IS NULL;

-- Comprobar suministros sin pieza
SELECT pp.*
FROM proveedor_pieza pp
LEFT JOIN piezas p
ON pp.CodigoPieza = p.CodigoPieza
WHERE p.CodigoPieza IS NULL;

-- Comprobar fechas futuras
SELECT *
FROM proveedor_pieza
WHERE date(Fecha) > date('now');

--Comprobar fechas no válidas
SELECT *
FROM proveedor_pieza
WHERE date(Fecha) IS NULL;

-- Comprobar sin nombre 
SELECT *
FROM categorias
WHERE Nombre IS NULL OR TRIM(Nombre) = '';

--PIEZA CON CAMPOS OBLIGATORIOS VACIOS
SELECT *
FROM piezas
WHERE Nombre IS NULL 
OR TRIM(Nombre) = '' 
OR Precio IS NULL 
OR CodigoCategoria IS NULL;

-- SIMINISTROS CON CAMPOS OBLIGATORIOS VACIOS
SELECT *
FROM proveedor_pieza
WHERE CodigoProveedor IS NULL
OR CodigoPieza IS NULL
OR Fecha IS NULL
OR Cantidad IS NULL;