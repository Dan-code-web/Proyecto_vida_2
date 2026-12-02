USE dulce_panaderia;

INSERT INTO productos (id_producto, nombre, precio, existencias)
VALUES 
(1, 'concha', 12.50, 30),
(2, 'Dona', 15.00, 20),
(3, 'Oreja', 12.50, 15);

INSERT INTO categorias (id_categoria, nombre)
VALUES
(1, 'Pan dulce'),
(2, 'Pan salado'),
(3, 'Pasteles');

UPDATE productos SET id_categoria = 1 WHERE id_producto = 1;
UPDATE productos SET id_categoria = 1 WHERE id_producto = 2;