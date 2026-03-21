
CREATE DATABASE TiendaDB;
USE TiendaDB;


CREATE TABLE Productos (
    ProductoID INT IDENTITY PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL
);


INSERT INTO Productos (Nombre, Precio) VALUES
('Galletas con Chocolate', 3.20),
('Pan Integral', 2.50),
('Jugo de Naranja', 3.00),
('Leche Entera', 4.00),
('Chocolate Blanco', 6.00),
('Queso Mozzarella', 8.90),
('Pastel de Chocolate', 12.50),
('Crema de Chocolate', 7.00),
('Bebida de Chocolate', 4.80),
('Arroz Premium', 2.80),
('Huevos x12', 5.00),
('Barra de Chocolate', 5.50),
('Caja de Bombones de Chocolate', 18.00),
('Torta de Chocolate Grande', 35.00),
('Helado de Chocolate', 9.50);

SELECT * FROM Productos;
SELECT Nombre,Precio FROM Productos;
SELECT * FROM Productos WHERE Precio <50;
SELECT * FROM Productos WHERE Nombre LIKE '%Chocolate%';
SELECT * FROM Productos ORDER BY Precio ASC;
SELECT * FROM Productos WHERE Precio >50;