USE dulce_panaderia;

-- 	DML: Actualización y eliminación de registros
/*
UPDATE productos SET precio = 13.50 WHERE id_producto = 1 ;
DELETE FROM productos WHERE id_producto = 3;
SELECT * FROM productos;
*/

-- AMPLIACIÓN DE CATALOGO
INSERT INTO productos (id_producto, nombre, precio, existencias, id_categoria)
VALUES
(3, 'Oreja', 12.50, 15, 1),
(4, 'Bolillo', 5.00, 40, 2),
(5, 'Telera', 6.00, 25, 2);

-- PRACTICA INTEGRADORA
INSERT INTO productos (id_producto, nombre, precio, existencias, id_categoria)
VALUES
	(6, 'Pastel de chocolate', 250.00, 8, 3),
    (7, 'Croissant', 22.50,18 ,1),
    (8, 'Baguette', 35.00, 12, 2);
UPDATE productos SET precio = 16.50 WHERE id_producto = 2;
UPDATE productos SET existencias = 50 WHERE id_producto = 4;
DELETE FROM productos WHERE id_producto = 5;
SELECT * FROM productos;
