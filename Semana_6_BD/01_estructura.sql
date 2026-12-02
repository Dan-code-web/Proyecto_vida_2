CREATE DATABASE dulce_panaderia;

USE dulce_panaderia;

CREATE TABLE productos (
id_producto INT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
precio DECIMAL (6,2) NOT NULL,
existencias INT NOT NULL
);

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY,
nombre VARCHAR(50) NOT NULL
);

ALTER TABLE productos 
ADD COLUMN id_categoria INT;

ALTER TABLE productos
ADD FOREIGN KEY (id_categoria)
REFERENCES categorias (id_categoria);