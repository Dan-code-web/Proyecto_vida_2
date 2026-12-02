USE dulce_panaderia;

SELECT * FROM productos;

-- INNER JOIN
SELECT
	productos.nombre AS producto,
    productos.precio,
    categorias.nombre AS categoria
FROM productos
INNER JOIN categorias
	ON productos.id_categoria = categorias.id_categoria;

-- LEFT JOIN
SELECT
	productos.nombre AS producto,
    productos.precio,
    categorias.nombre as categoria
FROM categorias
LEFT JOIN productos
	ON productos.id_categoria = categorias.id_categoria;

-- RIGHT JOIN
SELECT
	productos.nombre AS producto,
    productos.precio,
    categorias.nombre as categoria
FROM productos
RIGHT JOIN categorias
	ON productos.id_categoria = categorias.id_categoria;

-- FUNCIONES DE AGREGACIÓN
SELECT
	COUNT(productos.nombre) AS Registros_totales,
    SUM(productos.existencias) AS Existencias_totales,
    AVG(productos.precio) AS Media_de_precio,
    MAX(productos.precio) AS Precio_mas_alto,
    MIN(productos.precio) AS Precio_mas_bajo
FROM productos;

-- GROUP BY
SELECT 
	id_categoria AS ID,
    COUNT(productos.nombre) AS Productos,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_medio
FROM productos
GROUP BY id_categoria;

-- GROUP BY + LEFT JOIN
SELECT 
	categorias.nombre AS Categoria,
    COUNT(productos.nombre) AS Productos,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_medio
FROM categorias
LEFT JOIN productos
	ON productos.id_categoria = categorias.id_categoria
GROUP BY categorias.nombre;

-- HAVING
SELECT 
	categorias.nombre AS Categoria,
    COUNT(productos.nombre) AS Productos,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_medio
FROM categorias
LEFT JOIN productos
	ON productos.id_categoria = categorias.id_categoria
GROUP BY categorias.nombre
HAVING COUNT(productos.nombre) > 2;

-- PRACTICA INTEGRADORA
SELECT 
	productos.nombre AS Nombre,
	productos.precio AS Precio,
	productos.existencias AS Existencias
FROM productos
WHERE precio > 10 AND existencias > 14
ORDER BY precio DESC; 

SELECT 
	productos.nombre AS Nombre,
	productos.precio AS Precio,
	productos.existencias AS Existencias,
    categorias.nombre AS Categoria
FROM productos
INNER JOIN categorias
	ON productos.id_categoria = categorias.id_categoria
ORDER BY productos.nombre ASC;

SELECT
	categorias.nombre AS Categoria,
	productos.nombre AS Producto
FROM productos
RIGHT JOIN categorias
	ON productos.id_categoria = categorias.id_categoria;

SELECT
	COUNT(productos.nombre) AS Producto,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_promedio,
    MAX(productos.precio) AS Precio_máximo,
    MIN(productos.precio) AS Precio_mínimo
FROM productos;

SELECT
	categorias.nombre AS Categoria,
    COUNT(productos.nombre) AS Productos,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_promedio
FROM productos
RIGHT JOIN categorias
	ON productos.id_categoria = categorias.id_categoria
GROUP BY categorias.nombre
ORDER BY COUNT(productos.nombre) DESC;

SELECT
	categorias.nombre AS Categoria,
    COUNT(productos.nombre) AS Productos,
    SUM(productos.existencias) AS Existencias,
    AVG(productos.precio) AS Precio_promedio
FROM productos
INNER JOIN categorias
	ON productos.id_categoria = categorias.id_categoria
GROUP BY categorias.nombre
HAVING COUNT(productos.nombre) > 1
ORDER BY AVG(productos.precio) DESC;
